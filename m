From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?All_versions_of_the_package_django-mdeditor_are_vulnerable_to_M?= =?utf-8?q?issing_=E2=80=A6?=
Date: Fri, 01 May 2026 12:45:01 +0000
Message-ID: <515462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515462
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-13030](https://nvd.nist.gov/vuln/detail/CVE-2025-13030)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1347)
- affected package maintainers: cc @augustebaum

## Description

All versions of the package django-mdeditor are vulnerable to Missing Authentication for Critical Function in the image upload endpoint. An attacker can upload malicious files and achieve arbitrary code execution since this endpoint lacks authentication protection and proper sanitisation of file names.

## References

- https://github.com/pylixm/django-mdeditor/blob/e8dd73fb8571ddff2e7a20a4bfa88c376cc33b62/mdeditor/views.py%23L25
- https://github.com/pylixm/django-mdeditor/issues/151
- https://github.com/pylixm/django-mdeditor/pull/185
- https://github.com/pylixm/django-mdeditor/commit/3e80f9edcabc5d2fc136b05a501964b8a5e97cfe
- https://security.snyk.io/vuln/SNYK-PYTHON-DJANGOMDEDITOR-8630926

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:L/E:P
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Exploit Code Maturity (E): Proof-of-Concept (P)

Affected packages
- `python312Packages.django-mdeditor` (0.1.20@nixos-25.11)
- `python313Packages.django-mdeditor` (0.1.20@nixos-25.11, 0.1.20@nixos-unstable)
- `python314Packages.django-mdeditor` (0.1.20@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515462
