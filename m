From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitLab: security issues < 18.11.7
Date: Thu, 09 Jul 2026 09:00:09 +0000
Message-ID: <539870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539870
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2100)

## [CVE-2026-13320](https://nvd.nist.gov/vuln/detail/CVE-2026-13320)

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
GitLab has remediated an issue in GitLab CE/EE affecting all versions from 15.7 before 18.11.7, 19.0 before 19.0.4, and 19.1 before 19.1.2 that under certain conditions could have allowed an authenticated user to execute arbitrary scripts in another user's browser session due to improper sanitization of user-supplied input.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/604063
- [HackerOne Bug Bounty Report #3816917](https://hackerone.com/reports/3816917) (`permissions-required`, `technical-description`, `exploit`)
- https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-1-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya, @krav, @gabyx, @yayayayaka

## [CVE-2025-12506](https://nvd.nist.gov/vuln/detail/CVE-2025-12506)

**3.5 LOW** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Use of Incorrectly-Resolved Name or Reference in GitLab**
GitLab has remediated an issue in GitLab CE/EE affecting all versions from 16.5 before 18.11.7, 19.0 before 19.0.4, and 19.1 before 19.1.2 that under certain conditions could have allowed an authenticated user to create a repository where the content displayed in the web interface differed from the content available for download, due to improper handling of Git reference name resolution.

### References

- [HackerOne Bug Bounty Report #3351460](https://hackerone.com/reports/3351460) (`permissions-required`, `technical-description`, `exploit`)
- https://gitlab.com/gitlab-org/gitlab/-/work_items/578988
- https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-1-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya, @krav, @gabyx, @yayayayaka

## [CVE-2026-13151](https://nvd.nist.gov/vuln/detail/CVE-2026-13151)

**2.7 LOW** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Incorrect Authorization in GitLab**
GitLab has remediated an issue in GitLab EE affecting all versions from 16.10 before 18.11.7, 19.0 before 19.0.4, and 19.1 before 19.1.2 that under certain conditions could have allowed an authenticated user to modify group-level settings beyond their intended permissions due to improper authorization controls.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/598813
- https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-1-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya, @krav, @gabyx, @yayayayaka

## [CVE-2026-8472](https://nvd.nist.gov/vuln/detail/CVE-2026-8472)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Missing Authorization in GitLab**
GitLab has remediated an issue in GitLab EE affecting all versions from 18.9 before 18.11.7, 19.0 before 19.0.4, and 19.1 before 19.1.2 that under certain conditions could have allowed an authenticated user with minimal access permissions to read work item metadata from private projects due to missing authorization checks.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/599987
- [HackerOne Bug Bounty Report #3615282](https://hackerone.com/reports/3615282) (`permissions-required`, `technical-description`, `exploit`)
- https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-1-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya, @krav, @gabyx, @yayayayaka

## [CVE-2026-11827](https://nvd.nist.gov/vuln/detail/CVE-2026-11827)

**4.9 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Insufficiently Protected Credentials in GitLab**
GitLab has remediated an issue in GitLab EE affecting all versions from 9.5 before 18.11.7, 19.0 before 19.0.4, and 19.1 before 19.1.2 that under certain conditions could have allowed an authenticated user with maintainer-role permissions to obtain another user's stored credentials due to improper authorization controls.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/602478
- [HackerOne Bug Bounty Report #3720483](https://hackerone.com/reports/3720483) (`permissions-required`, `technical-description`, `exploit`)
- https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-1-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya, @krav, @gabyx, @yayayayaka

## [CVE-2026-7492](https://nvd.nist.gov/vuln/detail/CVE-2026-7492)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Missing Authorization in GitLab**
GitLab has remediated an issue in GitLab CE/EE affecting all versions from 9.1 before 18.11.7, 19.0 before 19.0.4, and 19.1 before 19.1.2 that under certain conditions could have allowed an unauthenticated user to determine the existence of a private project due to improper authorization controls on cross-project reference pages.

### References

- [HackerOne Bug Bounty Report #3704739](https://hackerone.com/reports/3704739) (`permissions-required`, `technical-description`, `exploit`)
- https://gitlab.com/gitlab-org/gitlab/-/work_items/597947
- https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-1-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya, @krav, @gabyx, @yayayayaka

## [CVE-2026-6896](https://nvd.nist.gov/vuln/detail/CVE-2026-6896)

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
GitLab has remediated an issue in GitLab EE affecting all versions from 13.11 before 18.11.7, 19.0 before 19.0.4, and 19.1 before 19.1.2 that under certain conditions could have allowed an authenticated user with developer-role permissions to execute arbitrary scripts in another user's browser session due to improper sanitization of user-supplied input.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/597887
- [HackerOne Bug Bounty Report #3682085](https://hackerone.com/reports/3682085) (`permissions-required`, `technical-description`, `exploit`)
- https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-1-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya, @krav, @gabyx, @yayayayaka

## [CVE-2026-6352](https://nvd.nist.gov/vuln/detail/CVE-2026-6352)

**2.7 LOW** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Incorrect Authorization in GitLab**
GitLab has remediated an issue in GitLab EE affecting all versions from 18.2 before 18.11.7, 19.0 before 19.0.4, and 19.1 before 19.1.2 that under certain conditions could have allowed an authenticated user with auditor-level access to modify compliance violation records due to improper authorization on certain GraphQL operations.

### References

- https://gitlab.com/gitlab-org/gitlab/-/work_items/596789
- [HackerOne Bug Bounty Report #3631344](https://hackerone.com/reports/3631344) (`permissions-required`, `technical-description`, `exploit`)
- https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-1-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.4@nixos-26.05
  - 18.11.5@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya, @krav, @gabyx, @yayayayaka

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539870
