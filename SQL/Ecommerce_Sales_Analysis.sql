-- =====================================================
-- E-Commerce Sales Analysis using MySQL
-- Dataset: Sample Superstore
-- =====================================================

USE ecommerce_sales;

-- =====================================================
-- Dataset Validation
-- =====================================================

SELECT COUNT(*) AS total_records
FROM superstore;

-- =====================================================
-- Missing Values
-- =====================================================

SELECT
    SUM(order_id IS NULL) AS order_id_missing,
    SUM(customer_id IS NULL) AS customer_id_missing,
    SUM(sales IS NULL) AS sales_missing,
    SUM(profit IS NULL) AS profit_missing
FROM superstore;

-- =====================================================
-- Date Range
-- =====================================================

SELECT
    MIN(order_date),
    MAX(order_date)
FROM superstore;

-- =====================================================
-- KPI Analysis
-- =====================================================

-- Total Sales
SELECT ROUND(SUM(sales),2) AS Total_Sales
FROM superstore;

-- Total Profit
SELECT ROUND(SUM(profit),2) AS Total_Profit
FROM superstore;

-- Total Quantity
SELECT SUM(quantity) AS Total_Quantity
FROM superstore;

-- Average Sales
SELECT ROUND(AVG(sales),2) AS Average_Sales
FROM superstore;

-- Total Customers
SELECT COUNT(DISTINCT customer_id) AS Total_Customers
FROM superstore;

-- Total Products
SELECT COUNT(DISTINCT product_id) AS Total_Products
FROM superstore;

-- =====================================================
-- Region Analysis
-- =====================================================

SELECT
    region,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

-- =====================================================
-- Segment Analysis
-- =====================================================

SELECT
    segment,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY segment
ORDER BY total_sales DESC;

-- =====================================================
-- Category Analysis
-- =====================================================

SELECT
    category,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;

-- =====================================================
-- Discount Analysis
-- =====================================================

SELECT
    discount,
    COUNT(*) AS total_orders,
    ROUND(AVG(profit),2) AS avg_profit,
    ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY discount
ORDER BY discount;

-- =====================================================
-- Top 10 Most Profitable Products
-- =====================================================

SELECT
    product_name,
    ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- =====================================================
-- Top 10 Loss Making Products
-- =====================================================

SELECT
    product_name,
    ROUND(SUM(profit),2) AS total_loss
FROM superstore
GROUP BY product_name
ORDER BY total_loss ASC
LIMIT 10;

-- =====================================================
-- Top 10 Products by Sales
-- =====================================================

SELECT
    product_name,
    ROUND(SUM(sales),2) AS total_sales
FROM superstore
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- =====================================================
-- Top 10 States by Sales
-- =====================================================

SELECT
    state,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;

-- =====================================================
-- States with Lowest Profit
-- =====================================================

SELECT
    state,
    ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY state
ORDER BY total_profit
LIMIT 10;

-- =====================================================
-- Common Table Expression (CTE)
-- =====================================================

WITH category_profit AS (
    SELECT
        category,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY category
)
SELECT *
FROM category_profit
ORDER BY total_profit DESC;

-- =====================================================
-- SQL View
-- =====================================================

CREATE VIEW regional_summary AS
SELECT
    region,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY region;

-- View Result
SELECT *
FROM regional_summary;

-- =====================================================
-- Window Function
-- =====================================================

SELECT
    state,
    ROUND(SUM(sales),2) AS total_sales,
    RANK() OVER (ORDER BY SUM(sales) DESC) AS sales_rank
FROM superstore
GROUP BY state;

-- =====================================================
-- Products Making a Loss
-- =====================================================

SELECT
    product_name,
    profit
FROM superstore
WHERE profit < 0
ORDER BY profit;

-- =====================================================
-- High Value Sales
-- =====================================================

SELECT *
FROM superstore
WHERE sales > 1000;