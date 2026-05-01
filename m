From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_Exim_before_4.99.2,_on_systems_using_musl_libc_(not_?= =?utf-8?q?=E2=80=A6?=
Date: Fri, 01 May 2026 12:48:52 +0000
Message-ID: <515469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515469
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40684](https://nvd.nist.gov/vuln/detail/CVE-2026-40684)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1354)

## Description

In Exim before 4.99.2, on systems using musl libc (not glibc), an attacker can crash the connection instance when malformed DNS data is present in PTR records. This is caused by a dn_expand oddity in octal printing.

## References

- https://exim.org/static/doc/security/CVE-2025-40684.txt
- https://www.openwall.com/lists/oss-security/2026/04/30/21
- https://exim.org/static/doc/security/cve-2026-04.1/CVE2026-40684.assessment
- https://code.exim.org/exim/exim/commit/628bbaca7672748d941a12e7cd5f0122a4e18c81

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `exim` (4.99.1@nixos-25.11, 4.99.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515469
