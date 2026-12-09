-- shaperid:d0uttrsce5i0lik6gg9rux8r

CREATE TEMP TABLE timestamp_data AS (
  SELECT
    d,
    round(random() * 100) AS n
  FROM generate_series(DATE '2024-07-01', DATE '2026-05-30', INTERVAL '3' MONTH) dates(d)
);

CREATE TEMP VIEW category_data AS (
  VALUES
  ('AAA', 1, 10),
  ('BBB', 1, 15),
  ('CCC', 1, 13),
  ('AAA', 2, 25),
  ('BBB', 2, 10),
  ('CCC', 2, 15),
  ('AAA', 3, 30),
  ('BBB', 3, 20),
  ('CCC', 3, 36),
);



SELECT 'https://taleshape.com/images/logo-h36.webp'::HEADER_IMAGE;


SELECT
  'Shaper Feature Demo Board'::SECTION,
  'Interactive showcase of visualizations, tables, metrics, and interactive controls'::SUBTITLE,
  'Welcome to the Shaper demo board! Hover or click icons for more information. Check the [documentation](https://taleshape.com/shaper/docs) for details.'::TOOLTIP;


SELECT ('myboard-' || today())::DOWNLOAD_PDF AS "PDF";

SELECT ('mydata-' || today())::DOWNLOAD_CSV AS "CSV";
SELECT * FROM timestamp_data;

SELECT ('mydata-' || today())::DOWNLOAD_XLSX AS "Excel";
SELECT * FROM timestamp_data;

SELECT ('mydata-' || today())::DOWNLOAD_JSON AS "JSON";
SELECT * FROM timestamp_data;


SELECT 'Welcome!' AS 'The SQL is here on [GitHub](https://github.com/taleshape-com/demo-project){target="_blank"}';


SELECT 'Single Value'::SECTION, 'KPI metric cards and formatted summary values'::SUBTITLE;

SELECT
  'NUMBER'::LABEL,
  'Raw numeric single value card'::SUBTITLE,
  'Displays a prominent KPI metric. Learn more in the [Single Value docs](https://docs.taleshape.com/docs/dashboard-sql-reference#single-value).'::TOOLTIP;
SELECT 123 AS Number;

SELECT 'PERCENT'::LABEL, 'Formatted percentage ratio'::SUBTITLE;
SELECT 0.42::PERCENT;

SELECT 'COMPARE'::LABEL, 'Metric card with secondary comparison indicator'::SUBTITLE;
SELECT
  100,
  75::COMPARE AS Previous;

SELECT 'https://github.com/taleshape-com/shaper'::LINK_NEWTAB;
SELECT 'This card is clickable';

SELECT 'This is a longer description text.

It spans over multiple lines.
The format adapts to display longer text.

This might be useful to add some description below or next to a graphic.';


SELECT 'Tables'::SECTION;

SELECT 'Table Title'::LABEL, 'Tabular layout with interval and percentage type casting'::SUBTITLE;
SELECT
  col0 AS Name,
  col1::PERCENT AS Percent,
  col2::INTERVAL AS Duration
FROM (
  VALUES
  ('One', 0.1, '1h'),
  ('Two', 0.2, '20min'),
  ('Three', 0.3, '20min 10s'),
  ('Four', 0.4, '4days 3hours'),
);

SELECT 'Table with Trend'::LABEL, 'Calculates row-over-row percentage change using window functions'::SUBTITLE;
SELECT
  d AS Date,
  n AS Number,
  (n / lag(n) OVER (ORDER BY d))::TREND AS Trend
FROM timestamp_data
ORDER BY Date;

SELECT 'Single Row Table'::LABEL, 'Single row layout with multiple columns'::SUBTITLE;
SELECT col0 AS Date, col1 AS Type, col2 AS Priority, col3 AS Amount
FROM (VALUES ('2024-01-01'::DATE, 'Buy',  'Medium', 100))
ORDER BY ALL;


SELECT 'Pie and Donut Charts'::SECTION;

SELECT 'DONUTCHART'::LABEL, 'Category breakdown with aggregate center total'::SUBTITLE;
SELECT col1::DONUTCHART AS "My Number", col0::CATEGORY
FROM (
  VALUES
    ('One', 5728),
    ('Two', 2854),
    ('Three', 2152),
    ('Four', 2044),
    ('Five', 702),
);

SELECT 'PIECHART'::LABEL, 'Slice distribution with optional additional data column'::SUBTITLE;
SELECT col1::PIECHART AS "My Number", col0::CATEGORY, col2 AS "Extra Data"
FROM (
  VALUES
    ('One', 5728, 'Some extra data'),
    ('Two', 2854, 'More data'),
    ('Three', 2152, NULL),
    ('Four', 2044, NULL),
    ('Five', 702, NULL),
);

SELECT 'DONUTCHART_PERCENT'::LABEL;
SELECT col1::DONUTCHART_PERCENT AS "Percentage", col0::CATEGORY
FROM (
  VALUES
    ('One', 0.4),
    ('Two', 0.2),
    ('Three', 0.1),
);

SELECT 'PIECHART with COLOR'::LABEL;
SELECT col1::PIECHART AS "My Number", col0::CATEGORY, col2::COLOR
FROM (
  VALUES
    ('Bad', 5728, '#ee5674'),
    ('Okay', 2854, '#ffd26a'),
    ('Good', 2152, '#6cbc87'),
);


SELECT 'Gauges'::SECTION;

SELECT 'GAUGE'::LABEL, 'Metric progress within a specified numeric range'::SUBTITLE;
SELECT 8::GAUGE, [0, 10]::RANGE;

SELECT 'GAUGE_PERCENT'::LABEL;
SELECT 0.36::GAUGE_PERCENT;

SELECT 'GAUGE with RANGE, LABELS and COLORS'::LABEL;
SELECT
    75::GAUGE,
    [0,     33,        66,       100]::RANGE,
    ['Bad',        'Okay',    'Good']::LABELS,
    ['#ee5674', '#ffd26a', '#6cbc87']::COLORS;


SELECT 'Line Charts'::SECTION;

SELECT 'LINECHART with XLINE'::LABEL, 'Time series with vertical event marker line'::SUBTITLE;
SELECT '2025-11-28'::DATE::XLINE, 'Black Friday'::LABEL;
SELECT
  d::XAXIS,
  n::LINECHART,
  monthname(d) AS "Month"
FROM timestamp_data;

SELECT 'LINECHART with YLINE'::LABEL, 'Multi-category line chart with horizontal goal line'::SUBTITLE;
SELECT 23::YLINE, 'Goal'::LABEL;
SELECT
  col0::CATEGORY,
  col1::XAXIS,
  col2::LINECHART,
FROM category_data;


SELECT 'LINECHART_PERCENT'::LABEL;
SELECT 65::YLINE, 'Goal'::LABEL;
SELECT
  col0::XAXIS,
  col1::LINECHART_PERCENT,
FROM (
  VALUES
  ('One', 0.17),
  ('Two', 0.43),
  ('Three', 0.82),
);

SELECT 'BAND_UPPER, BAND_LOWER'::LABEL;
SELECT
  col0::TIMESTAMP::XAXIS,
  col1::LINECHART,
  col2::CATEGORY,
  col3::BAND_LOWER AS "-1 SD",
  col4::BAND_UPPER AS "+1 SD",
FROM (
  VALUES
    ('2026-05-24 00:00:00', 10.0, 'Target', 8.5, 11.5),
    ('2026-05-25 00:00:00', 12.5, 'Target', 11.0, 14.0),
    ('2026-05-26 00:00:00', 11.0, 'Target', 9.0, 13.0),
    ('2026-05-27 00:00:00', 15.0, 'Target', 13.5, 16.5),
    ('2026-05-28 00:00:00', 14.2, 'Target', 12.0, 16.4),
    ('2026-05-24 00:00:00', 12.0, 'Actual', NULL, NULL),
    ('2026-05-25 00:00:00', 12.0, 'Actual', NULL, NULL),
    ('2026-05-26 00:00:00', 12.0, 'Actual', NULL, NULL),
    ('2026-05-27 00:00:00', 12.0, 'Actual', NULL, NULL),
    ('2026-05-28 00:00:00', 12.0, 'Actual', NULL, NULL)
);


SELECT 'Bar Charts'::SECTION;

SELECT 'BARCHART_STACKED'::LABEL, 'Category segments stacked along the x-axis'::SUBTITLE;
SELECT
  col0::CATEGORY,
  col1::XAXIS,
  col2::BARCHART_STACKED,
FROM category_data;

SELECT 'BARCHART with YAXIS'::LABEL, 'Horizontal bars oriented along the y-axis'::SUBTITLE;
SELECT
  col0::YAXIS,
  col1::BARCHART,
FROM (
  VALUES
  ('One', 10),
  ('Two', 20),
  ('Three', 30),
);

SELECT 'BARCHART with COLOR'::LABEL;
SELECT
  col0::CATEGORY,
  col1::XAXIS,
  col2::BARCHART,
  (CASE col0 WHEN 'BBB' THEN '#ee5674' ELSE '#6cbc87' END)::COLOR,
FROM category_data;

SELECT 'BARCHART_PERCENT'::LABEL;
SELECT
  col0::XAXIS,
  col1::BARCHART_PERCENT,
FROM (
  VALUES
  ('One', 0.55),
  ('Two', 0.22),
  ('Three', 0.88),
);


SELECT 'Scatterplots'::SECTION;

SELECT 'SCATTERPLOT'::LABEL, 'Distribution of numeric data points across timestamps'::SUBTITLE;
SELECT
ts::XAXIS,
val::SCATTERPLOT
FROM (
  VALUES
  ('2026-07-09 10:00:00'::TIMESTAMP, 10.5),
  ('2026-07-09 11:00:00'::TIMESTAMP, 15.2),
  ('2026-07-09 12:00:00'::TIMESTAMP, 12.0),
  ('2026-07-09 13:00:00'::TIMESTAMP, 18.9),
  ('2026-07-09 14:00:00'::TIMESTAMP, 14.3)
) AS t(ts, val);

SELECT 'SCATTERPLOT with CATEGORY'::LABEL;
SELECT
ts::XAXIS,
val::SCATTERPLOT,
cat::CATEGORY
FROM (
  VALUES
  ('2026-07-09 10:00:00'::TIMESTAMP, 10.5, 'Group A'),
  ('2026-07-09 10:15:00'::TIMESTAMP, 15.2, 'Group B'),
  ('2026-07-09 11:00:00'::TIMESTAMP, 12.0, 'Group A'),
  ('2026-07-09 11:30:00'::TIMESTAMP, 18.9, 'Group B'),
  ('2026-07-09 12:00:00'::TIMESTAMP, 14.3, 'Group A'),
  ('2026-07-09 12:45:00'::TIMESTAMP, 22.1, 'Group B')
) AS t(ts, val, cat);


SELECT 'Boxplots'::SECTION;

SELECT 'BOXPLOT with COLOR'::LABEL, 'Statistical distribution summary with custom color styling'::SUBTITLE;
SELECT col0::XAXIS, BOXPLOT(col1), col2::COLOR
FROM (
  VALUES
  ('One', 10, '#ee5674'),
  ('One', 20, '#ee5674'),
  ('One', 30, '#ee5674'),
  ('One', 40, '#ee5674'),
  ('One', 50, '#ee5674'),
  ('Two', 15, '#6cbc87'),
  ('Two', 25, '#6cbc87'),
  ('Two', 40, '#6cbc87'),
  ('Two', 45, '#6cbc87'),
  ('Two', 65, '#6cbc87'),
)
GROUP BY col0, col2 ORDER BY col0;

SELECT 'BOXPLOT with Outliers'::LABEL;
SELECT col0::XAXIS, BOXPLOT(col1, outlier_info := MAP {'Customer': col2})
FROM (
  VALUES
  ('One', 10, ''),
  ('One', 20, ''),
  ('One', 30, ''),
  ('One', 40, ''),
  ('One', 50, ''),
  ('One', 90, 'Unicorn Inc.'),
  ('Two', 15, ''),
  ('Two', 25, ''),
  ('Two', 40, ''),
  ('Two', 45, ''),
  ('Two', 65, ''),
)
GROUP BY col0, ORDER BY col0;


SELECT 'Tabs'::SECTION, 'Switch between views using TAB and TAB_END'::SUBTITLE;

SELECT 'Chart'::TAB AS demo_tab;
SELECT
  col0::CATEGORY,
  col1::XAXIS,
  col2::BARCHART,
FROM category_data;

SELECT 'Table'::TAB AS demo_tab;
SELECT
  col0 AS "Category",
  col1 AS "Period",
  col2 AS "Value",
FROM category_data
ORDER BY ALL;

SELECT ''::TAB_END;


SELECT 'Filters'::SECTION;

SELECT 'DROPDOWN_MULTI'::LABEL;
SELECT col0::DROPDOWN_MULTI AS categories
FROM category_data GROUP BY col0 ORDER BY col0;

SELECT 'DROPDOWN'::LABEL;
SELECT col0::DROPDOWN AS category
FROM category_data GROUP BY col0 ORDER BY col0;

SELECT 'DATEPICKER'::LABEL;
SELECT
  (today())::DATEPICKER AS date;

SELECT 'Date Range Picker'::LABEL;
SELECT
  (today() - INTERVAL '1 year')::DATE::DATEPICKER_FROM AS start_date,
  (today())::DATEPICKER_TO AS end_date;

SELECT 'INPUT'::LABEL;
SELECT 'Placeholder'::INPUT AS input;

SELECT 'DROPDOWN_MULTI'::LABEL;
SELECT getvariable('categories');
SELECT 'DROPDOWN'::LABEL;
SELECT getvariable('category');
SELECT 'DATEPICKER'::LABEL;
SELECT getvariable('date');
SELECT 'Date Range Picker'::LABEL;
SELECT getvariable('start_date');
SELECT getvariable('end_date');
SELECT 'INPUT'::LABEL;
SELECT getvariable('input');


SELECT 'taleshape.com'::FOOTER_LINK;

