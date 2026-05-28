From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Authorization Bypass Through User-Controlled Key in GitLab
Date: Thu, 28 May 2026 18:10:47 +0000
Message-ID: <525304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525304
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-4868](https://nvd.nist.gov/vuln/detail/CVE-2026-4868)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1768)

## Description

GitLab has remediated an issue in GitLab EE affecting all versions from 18.8 before 18.10.7, 18.11 before 18.11.4, and 19.0 before 19.0.1 that, under certain conditions, could have allowed an authenticated user to cause specific Duo AI workflows to run under another user's identity due to improper user identity resolution when triggering Duo AI workflow runners.

## References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/594809
- [HackerOne Bug Bounty Report #3619872](https://hackerone.com/reports/3619872) (`permissions-required`, `technical-description`, `exploit`)
- https://about.gitlab.com/releases/2026/05/27/patch-release-gitlab-19-0-1-released/

**8.2 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

Affected packages
- `gitlab` (18.11.3@nixos-25.11, 18.11.3@nixos-unstable)
- `gitlab-ee` (18.11.3@nixos-25.11, 18.11.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525304
