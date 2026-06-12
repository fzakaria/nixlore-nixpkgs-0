From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitLab: security issues < 18.11.5
Date: Fri, 12 Jun 2026 08:51:19 +0000
Message-ID: <530990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530990
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1910)

## [CVE-2026-10733](https://nvd.nist.gov/vuln/detail/CVE-2026-10733)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Improper Restriction of Rendered UI Layers or Frames in GitLab**
GitLab has remediated an issue in GitLab CE/EE affecting all versions from 17.0 before 18.10.8, 18.11 before 18.11.5, and 19.0 before 19.0.2 that could have allowed an authenticated user to cause denial of service on the CI/CD Catalog page due to improper sanitization.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/600446
- https://about.gitlab.com/releases/2026/06/10/patch-release-gitlab-19-0-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable

## [CVE-2026-6552](https://nvd.nist.gov/vuln/detail/CVE-2026-6552)

**8.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Authorization Bypass Through User-Controlled Key in GitLab**
GitLab has remediated an issue in GitLab EE affecting all versions from 15.5 before 18.10.8, 18.11 before 18.11.5, and 19.0 before 19.0.2 that under certain conditions could have allowed an authenticated user with group Owner role to take over another group member's GitLab account due to improper authorization in the Group SAML identity management functionality.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/597295
- [HackerOne Bug Bounty Report #3655189](https://hackerone.com/reports/3655189) (`permissions-required`, `exploit`, `technical-description`)
- https://about.gitlab.com/releases/2026/06/10/patch-release-gitlab-19-0-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable

## [CVE-2026-9204](https://nvd.nist.gov/vuln/detail/CVE-2026-9204)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Server-Side Request Forgery (SSRF) in GitLab**
GitLab has remediated an issue in GitLab CE/EE affecting all versions from 18.10 before 18.10.8, 18.11 before 18.11.5, and 19.0 before 19.0.2 that under certain conditions could have allowed an authenticated user to read arbitrary files from the Gitaly server and access internal network resources during repository import, due to insufficient validation of secondary URLs.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/592677
- https://about.gitlab.com/releases/2026/06/10/patch-release-gitlab-19-0-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable

## [CVE-2026-7250](https://nvd.nist.gov/vuln/detail/CVE-2026-7250)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Allocation of Resources Without Limits or Throttling in GitLab**
GitLab has remediated an issue in GitLab CE/EE affecting all versions from 12.10 before 18.10.8, 18.11 before 18.11.5, and 19.0 before 19.0.2 that under certain conditions could have allowed an unauthenticated user to cause denial of service due to improper input validation in the API request parsing middleware.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/598311
- [HackerOne Bug Bounty Report #3671995](https://hackerone.com/reports/3671995) (`permissions-required`, `exploit`, `technical-description`)
- https://about.gitlab.com/releases/2026/06/10/patch-release-gitlab-19-0-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable

## [CVE-2026-1500](https://nvd.nist.gov/vuln/detail/CVE-2026-1500)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Allocation of Resources Without Limits or Throttling in GitLab**
GitLab has remediated an issue in GitLab CE/EE affecting all versions from 17.10 before 18.10.8, 18.11 before 18.11.5, and 19.0 before 19.0.2 that under certain conditions could have allowed an authenticated user to cause denial of service due to uncontrolled resource consumption when processing a specially crafted file upload.

### References

- [HackerOne Bug Bounty Report #3517331](https://hackerone.com/reports/3517331) (`permissions-required`, `exploit`, `technical-description`)
- https://gitlab.com/gitlab-org/gitlab/-/work_items/587825
- https://about.gitlab.com/releases/2026/06/10/patch-release-gitlab-19-0-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable

## [CVE-2026-6976](https://nvd.nist.gov/vuln/detail/CVE-2026-6976)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:R/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Authorization Bypass Through User-Controlled Key in GitLab**
GitLab has remediated an issue in GitLab CE/EE affecting all versions from 15.9 before 18.10.8, 18.11 before 18.11.5, and 19.0 before 19.0.2 that under certain conditions could have allowed an authenticated user with developer-role permissions to hide changes from merge request diff views due to improper input handling of file names.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/598165
- [HackerOne Bug Bounty Report #3638136](https://hackerone.com/reports/3638136) (`permissions-required`, `exploit`, `technical-description`)
- https://about.gitlab.com/releases/2026/06/10/patch-release-gitlab-19-0-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable

## [CVE-2026-6269](https://nvd.nist.gov/vuln/detail/CVE-2026-6269)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Incorrect Authorization in GitLab**
GitLab has remediated an issue in GitLab CE/EE affecting all versions from 15.10 before 18.10.8, 18.11 before 18.11.5, and 19.0 before 19.0.2 that under certain conditions could have allowed an authenticated user with developer-role permissions to modify hidden merge requests due to incorrect authorization enforcements.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/596625
- [HackerOne Bug Bounty Report #3661880](https://hackerone.com/reports/3661880) (`permissions-required`, `exploit`, `technical-description`)
- https://about.gitlab.com/releases/2026/06/10/patch-release-gitlab-19-0-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable

## [CVE-2026-3553](https://nvd.nist.gov/vuln/detail/CVE-2026-3553)

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Incorrect Authorization in GitLab**
GitLab has remediated an issue in GitLab CE/EE affecting all versions from 12.0 before 18.10.8, 18.11 before 18.11.5, and 19.0 before 19.0.2 that under certain conditions could have allowed an authenticated user to access confidential issue details due to incorrect authorization checks.

### References

- [HackerOne Bug Bounty Report #3578216](https://hackerone.com/reports/3578216) (`permissions-required`, `exploit`, `technical-description`)
- https://gitlab.com/gitlab-org/gitlab/-/work_items/592295
- https://about.gitlab.com/releases/2026/06/10/patch-release-gitlab-19-0-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable

## [CVE-2026-6277](https://nvd.nist.gov/vuln/detail/CVE-2026-6277)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Incorrect Authorization in GitLab**
GitLab has remediated an issue in GitLab EE affecting all versions from 13.9 before 18.10.8, 18.11 before 18.11.5, and 19.0 before 19.0.2 that under certain conditions could have allowed an authenticated user with Security Manager-role permissions to manage project security configuration even when the relevant feature was in a disabled state, due to incorrect authorization enforcement.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/596656
- [HackerOne Bug Bounty Report #3662615](https://hackerone.com/reports/3662615) (`permissions-required`, `exploit`, `technical-description`)
- https://about.gitlab.com/releases/2026/06/10/patch-release-gitlab-19-0-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable

## [CVE-2026-8589](https://nvd.nist.gov/vuln/detail/CVE-2026-8589)

**7.3 HIGH** | CVSS:3.1/AV:N/AC:H/PR:H/UI:R/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Improper Neutralization of Input During Web Page Generation ('Cross-site Scripting') in GitLab**
GitLab has remediated an issue in GitLab EE affecting all versions from 13.1.4 before 18.10.8, 18.11 before 18.11.5, and 19.0 before 19.0.2 that under certain conditions could have allowed an authenticated user to add unauthorized email addresses to a targeted user's account due to improper sanitization of user-supplied input in certain group setting fields.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/600099
- [HackerOne Bug Bounty Report #3722842](https://hackerone.com/reports/3722842) (`permissions-required`, `exploit`, `technical-description`)
- https://about.gitlab.com/releases/2026/06/10/patch-release-gitlab-19-0-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable

## [CVE-2026-10087](https://nvd.nist.gov/vuln/detail/CVE-2026-10087)

**8.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Improper Neutralization of Input During Web Page Generation ('Cross-site Scripting') in GitLab**
GitLab has remediated an issue in GitLab EE affecting all versions from 17.1 before 18.10.8, 18.11 before 18.11.5, and 19.0 before 19.0.2 that under certain conditions could have allowed an authenticated user with developer-role permissions to execute arbitrary client-side code on behalf of a targeted user due to improper input sanitization in the Analytics Dashboard.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/601633
- [HackerOne Bug Bounty Report #3759090](https://hackerone.com/reports/3759090) (`permissions-required`, `exploit`, `technical-description`)
- https://about.gitlab.com/releases/2026/06/10/patch-release-gitlab-19-0-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable

## [CVE-2026-9694](https://nvd.nist.gov/vuln/detail/CVE-2026-9694)

**2.6 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Improper Neutralization of Substitution Characters in GitLab**
GitLab has remediated an issue in GitLab CE/EE affecting all versions from 15.9 before 18.10.8, 18.11 before 18.11.5, and 19.0 before 19.0.2 that under certain conditions, could have allowed an unauthenticated user to impersonate the GitLab Support Bot and inject arbitrary content via a specially crafted Service Desk email reply due to improper neutralization in email template processing.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/601330
- [HackerOne Bug Bounty Report #3685720](https://hackerone.com/reports/3685720) (`permissions-required`, `exploit`, `technical-description`)
- https://about.gitlab.com/releases/2026/06/10/patch-release-gitlab-19-0-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.3@nixos-26.05
  - 18.11.3@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530990
