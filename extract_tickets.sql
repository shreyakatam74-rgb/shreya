-- Case Study 1: Extract ticket timelines, timestamps, and agent activity logs
SELECT
  t.ticket_id,
  t.created_at,
  a.agent_id,
  r.region,
  t.first_response_at,
  TIMESTAMPDIFF(HOUR, t.created_at, t.first_response_at) AS first_response_hours,
  CASE WHEN TIMESTAMPDIFF(HOUR, t.created_at, t.first_response_at) > 4 THEN 1 ELSE 0 END AS sla_breach
FROM tickets t
LEFT JOIN agents a ON t.agent_id = a.agent_id
LEFT JOIN regions r ON t.region_id = r.region_id
WHERE t.created_at >= DATE_SUB(CURDATE(), INTERVAL 120 DAY);