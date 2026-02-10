From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_JetBrains_PyCharm_before_2025.3.2_a_DOM-based_XSS_on_Jupyter?= =?utf-8?q?_=E2=80=A6?=
Date: Tue, 10 Feb 2026 08:03:55 +0000
Message-ID: <488993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488993
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25847](https://nvd.nist.gov/vuln/detail/CVE-2026-25847)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0208)
- affected package maintainers: cc @tymscar, @theCapypara, @edwtjo, @thiagokokada, @GenericNerdyUsername, @leona-ya, @jamesward

## Description

In JetBrains PyCharm before 2025.3.2 a DOM-based XSS on Jupyter viewer page was possible

CVSS CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:C/C:H/I:H/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)

Affected packages
- `jetbrains.pycharm` (2025.3.2@nixos-unstable)
- `jetbrains.pycharm-oss` (2025.3.1@nixos-25.11, 2025.3.1.1@nixos-unstable)
- `jetbrains.pycharm-community`
- `jetbrains.pycharm-professional` (2025.3.1@nixos-25.11)
- `jetbrains.pycharm-community-bin` (2025.2.5@nixos-25.11)
- `jetbrains.pycharm-community-src`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488993
