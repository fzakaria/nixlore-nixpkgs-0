From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect Authorization in GitLab
Date: Thu, 28 May 2026 17:48:44 +0000
Message-ID: <525267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525267
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-6713](https://nvd.nist.gov/vuln/detail/CVE-2026-6713)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1738)

## Description

GitLab has remediated an issue in GitLab CE/EE affecting all versions from 18.2 before 18.10.7, 18.11 before 18.11.4, and 19.0 before 19.0.1 that under certain conditions could have allowed an unauthorized user to enumerate private projects due to incorrect authorization checks.

## References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/597490
- [HackerOne Bug Bounty Report #3644605](https://hackerone.com/reports/3644605) (`permissions-required`, `technical-description`, `exploit`)
- https://about.gitlab.com/releases/2026/05/27/patch-release-gitlab-19-0-1-released/

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

Affected packages
- `gitlab` (18.11.3@nixos-25.11, 18.11.3@nixos-unstable)
- `gitlab-ee` (18.11.3@nixos-25.11, 18.11.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525267
