From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect Privilege Assignment in GitLab
Date: Thu, 13 Aug 2026 08:09:02 +0000
Message-ID: <552200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552200
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2432)

## [CVE-2025-9486](https://nvd.nist.gov/vuln/detail/CVE-2025-9486)

**3.3 LOW** | CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Incorrect Privilege Assignment in GitLab**
GitLab has remediated an issue in GitLab EE affecting all versions from 15.6 before 19.0.6, 19.1 before 19.1.4, and 19.2 before 19.2.2 that under certain conditions could have allowed a user with a pending membership to receive permissions granted by a custom role, due to incorrect privilege assignment that did not account for membership state.

### References

- [GitLab Issue #565412](https://gitlab.com/gitlab-org/gitlab/-/issues/565412) (`issue-tracking`, `permissions-required`)
- [HackerOne Bug Bounty Report #3262844](https://hackerone.com/reports/3262844) (`exploit`, `technical-description`, `permissions-required`)
- https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-2-2-released/

### Affected packages

- `gitlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.6@nixos-26.05
  - 18.11.6@nixos-unstable
- `gitlab-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gitlab-ee+in%3Atitle+-%3E+in%3Atitle))
  - 18.11.6@nixos-26.05
  - 18.11.6@nixos-unstable
Affected package maintainers: cc @gabyx, @krav, @yayayayaka, @talyz, @leona-ya

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552200
