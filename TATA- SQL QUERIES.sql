CREATE DATABASE customer_behavior;
use customer_behavior;


-- Revenue by Region (CEO Question)-- 
SELECT 
    Country,
    round(SUM(Quantity * UnitPrice)) AS Revenue
FROM customer
GROUP BY Country
ORDER BY Revenue DESC;

-- 🔵 2. Monthly Revenue Trend
SELECT 
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS Month,
    ROUND(SUM(Quantity * UnitPrice),2) AS Revenue
FROM customer
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY Month;

-- 🔵 3. Peak Months (Seasonality)
SELECT 
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS Month,
    SUM(Quantity * UnitPrice) AS Revenue
FROM customer
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY Revenue DESC;

-- 🔵 4. Top Customers
SELECT 
    CustomerID,
    SUM(Quantity * UnitPrice) AS Revenue
FROM customer
GROUP BY CustomerID
ORDER BY Revenue DESC
LIMIT 10;

-- 🔵 5. Repeat Customers
SELECT 
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Orders
FROM customer
GROUP BY CustomerID
HAVING Orders > 1;

-- 🔵 6. Repeat Customer %
SELECT 
    COUNT(*) AS repeat_customers
FROM (
    SELECT CustomerID
    FROM customer
    GROUP BY CustomerID
    HAVING COUNT(DISTINCT InvoiceNo) > 1
) AS t;

-- 🔵 7. Revenue from Repeat Customers
SELECT 
    SUM(Quantity * UnitPrice) AS RepeatRevenue
FROM customer
WHERE CustomerID IN (
    SELECT CustomerID
    FROM customer
    GROUP BY CustomerID
    HAVING COUNT(DISTINCT InvoiceNo) > 1
);