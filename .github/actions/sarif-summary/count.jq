# One Markdown table row for a SARIF file: findings grouped by CVSS score
# (security-severity) as the Security tab does. Critical is 9 and up, high
# 7 to 8.9, lower anything below
.runs[0] as $run
| ($run.tool.driver.rules // []
    | map({
        key: .id,
        value: (.properties["security-severity"] // "0" | tonumber)
      })
    | from_entries) as $score
| [($run.results // [])[] | $score[.ruleId] // 0] as $s
| [
    ($s | map(select(. >= 9)) | length),
    ($s | map(select(. >= 7 and . < 9)) | length),
    ($s | map(select(. < 7)) | length)
  ]
| "| \($label) | \(join(" | ")) |"
