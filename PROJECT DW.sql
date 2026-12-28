-- 1. المبيعات والأرباح حسب خط الإنتاج
SELECT p.product_line, SUM(f.quantity) AS total_qty, SUM(f.total_sales) AS revenue, SUM(f.profit) AS total_profit
FROM dw.fact_sales f JOIN dw.dim_product p ON f.product_key = p.product_key
GROUP BY p.product_line ORDER BY revenue DESC;

-- 2. أعلى 5 منتجات مبيعاً
SELECT p.product_name, SUM(f.total_sales) AS revenue
FROM dw.fact_sales f JOIN dw.dim_product p ON f.product_key = p.product_key
GROUP BY p.product_name ORDER BY revenue DESC LIMIT 5;

-- 3. تطور المبيعات والأرباح حسب السنة والشهر
SELECT d.year, d.month, SUM(f.total_sales) AS monthly_sales, SUM(f.profit) AS monthly_profit
FROM dw.fact_sales f JOIN dw.dim_date d ON f.date_key = d.date_key
GROUP BY d.year, d.month ORDER BY d.year, d.month;

-- 4. المبيعات حسب الجنس والحالة الاجتماعية
SELECT c.gender, c.marital_status, COUNT(DISTINCT f.order_number) AS total_orders, SUM(f.total_sales) AS revenue
FROM dw.fact_sales f JOIN dw.dim_customer c ON f.customer_key = c.customer_key
GROUP BY c.gender, c.marital_status;

-- 5. أعلى 5 عملاء شراءً
SELECT c.full_name, SUM(f.total_sales) AS total_spent
FROM dw.fact_sales f JOIN dw.dim_customer c ON f.customer_key = c.customer_key
GROUP BY c.full_name ORDER BY total_spent DESC LIMIT 5;
