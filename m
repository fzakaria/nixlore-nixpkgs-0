From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_JetBrains_PyCharm_before_2026.3_code_execution_was_possible_?= =?utf-8?q?in_=E2=80=A6?=
Date: Sat, 07 Nov 2026 11:55:53 +0000
Message-ID: <584427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584427
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3387)

## [CVE-2026-123854](https://tracker.security.nixos.org/suggestions/by-id/67171) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-123854))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In JetBrains PyCharm before 2026.3 code execution was possible in …**
In JetBrains PyCharm before 2026.3 code execution was possible in Safe Mode via a crafted Jupyter notebook widget module

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

## Affected packages

- `pycharm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pycharm+in%3Atitle))
  - 2026.2.4@master
- `pycharm-oss` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pycharm-oss+in%3Atitle))
  - 2025.3.3@master
- `jetbrains.pycharm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.pycharm+in%3Atitle))
  - 2026.2.4@master
  - 2026.2.4@release-26.05
- `jetbrains.pycharm-oss` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.pycharm-oss+in%3Atitle))
  - 2025.3.3@master
  - 2025.3.3@release-26.05

## Affected package maintainers

@jamesward, @theCapypara, @tymscar, @leona-ya

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584427
