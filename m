From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_JetBrains_IntelliJ_IDEA,_PyCharm,_PhpStorm,_RubyMine_and_Web?= =?utf-8?q?Storm_before_=E2=80=A6?=
Date: Sat, 31 Oct 2026 11:02:41 +0000
Message-ID: <581357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581357
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3276)

## [CVE-2026-118696](https://tracker.security.nixos.org/suggestions/by-id/64349) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118696))

**8.0 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**In JetBrains IntelliJ IDEA, PyCharm, PhpStorm, RubyMine and WebStorm before …**
In JetBrains IntelliJ IDEA, PyCharm, PhpStorm, RubyMine and WebStorm before 2026.3, 2026.2.4, 2026.1.5.1, and 2025.3.6.2; GoLand before 2026.3, 2026.2.4, 2026.1.5.1, and 2025.3.5.2; Rider before 2026.3, 2026.2.4, 2026.1.5.3, and 2025.3.5.3; CLion before 2026.3, 2026.2.4.1, 2026.1.5.2, and 2025.3.6.3; DataGrip before 2026.3, 2026.2.6.1, 2026.1.4.1, and 2025.3.6.1; RustRover before 2026.3, 2026.2.5, 2026.1.4.1, and 2025.3.7.1; DataSpell before 2026.1.3.1 and 2025.3.3.1, the embedded browser trusted revoked intermediate certificates

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/
- https://blog.jetbrains.com/security/2026/10/compromised-emudhra-certificates-ides/
- https://emudhra.com/en/post/certificate-security-incident
- https://bugzilla.mozilla.org/show_bug.cgi?id=2083449

## Affected packages

- `goland` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+goland+in%3Atitle+-%3E+in%3Atitle))
  - 2026.2.2.1@master
- `pycharm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pycharm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.2.3@master
- `datagrip` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datagrip+in%3Atitle+-%3E+in%3Atitle))
  - 2026.2.2@master
- `phpstorm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+phpstorm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.2.0.1@master
- `webstorm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+webstorm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.2.0.1@master
- `dataspell` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dataspell+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.3@master
- `pycharm-oss` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pycharm-oss+in%3Atitle+-%3E+in%3Atitle))
  - 2025.3.3@master
- `jetbrains.clion` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.clion+in%3Atitle+-%3E+in%3Atitle))
  - 2026.2.4@master
  - 2026.2.0.1@release-26.05
- `jetbrains.rider` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.rider+in%3Atitle+-%3E+in%3Atitle))
  - 2026.2.0.1@master
  - 2026.2.0.1@release-26.05
- `jetbrains.goland` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.goland+in%3Atitle+-%3E+in%3Atitle))
  - 2026.2.2.1@master
  - 2026.2.2.1@release-26.05
- `jetbrains.pycharm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.pycharm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.2.3@master
  - 2026.2.0.1@release-26.05
- `jetbrains.datagrip` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.datagrip+in%3Atitle+-%3E+in%3Atitle))
  - 2026.2.2@master
  - 2026.2.1@release-26.05
- `jetbrains.phpstorm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.phpstorm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.2.0.1@master
  - 2026.2.0.1@release-26.05
- `jetbrains.webstorm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.webstorm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.2.0.1@master
  - 2026.2.0.1@release-26.05
- `jetbrains.dataspell` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.dataspell+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.3@master
  - 2026.1.2@release-26.05
- `jetbrains.pycharm-oss` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.pycharm-oss+in%3Atitle+-%3E+in%3Atitle))
  - 2025.3.3@master
  - 2025.3.3@release-26.05

## Affected package maintainers

@baldo, @theCapypara, @jamesward, @leona-ya, @Mic92, @tymscar, @raphaelr

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581357
