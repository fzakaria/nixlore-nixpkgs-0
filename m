From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_Paramiko_through_4.0.0_before_a448945,_rsakey.py_allows_the_?= =?utf-8?q?SHA-1_=E2=80=A6?=
Date: Thu, 07 May 2026 12:20:09 +0000
Message-ID: <517661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517661
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44405](https://nvd.nist.gov/vuln/detail/CVE-2026-44405)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1425)
- affected package maintainers: cc @Conni2461, @helsinki-Jo, @dasJ

## Description

In Paramiko through 4.0.0 before a448945, rsakey.py allows the SHA-1 algorithm.

## References

- https://github.com/paramiko/paramiko/commit/a4489456b6f65281e172380cc4826cee5e851dbb
- https://ostif.org/wp-content/uploads/2026/05/25-11-2415-REP_paramiko-security-audit_v1.1.pdf

**3.4 LOW** | CVSS:3.1/AV:A/AC:H/PR:N/UI:N/S:C/C:N/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `python312Packages.paramiko` (4.0.0@nixos-25.11)
- `python313Packages.paramiko` (4.0.0@nixos-25.11, 4.0.0@nixos-unstable)
- `python314Packages.paramiko` (4.0.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517661
