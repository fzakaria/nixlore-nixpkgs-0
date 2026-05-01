From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_Exim_before_4.99.2,_when_utf8_operators_are_enabled,_there_?= =?utf-8?q?=E2=80=A6?=
Date: Fri, 01 May 2026 12:48:49 +0000
Message-ID: <515467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515467
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40686](https://nvd.nist.gov/vuln/detail/CVE-2026-40686)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1352)

## Description

In Exim before 4.99.2, when utf8 operators are enabled, there is an out-of-bounds read if large UTF-8 trailing characters are present (malformed UTF-8 header data). Information might be divulged within an error message produced during handling of an unrelated e-mail message.

## References

- https://exim.org/static/doc/security/CVE-2025-40686.txt
- https://www.openwall.com/lists/oss-security/2026/04/30/21
- https://exim.org/static/doc/security/cve-2026-04.1/CVE2026-40686.assessment
- https://code.exim.org/exim/exim/commit/f2570bde16fb4d4a1242ff363a4c4eecf6372efc

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `exim` (4.99.1@nixos-25.11, 4.99.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515467
