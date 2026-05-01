From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_Exim_before_4.99.2,_when_the_SPA_authentication_driver_is_?= =?utf-8?q?=E2=80=A6?=
Date: Fri, 01 May 2026 12:48:47 +0000
Message-ID: <515466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515466
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40687](https://nvd.nist.gov/vuln/detail/CVE-2026-40687)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1351)

## Description

In Exim before 4.99.2, when the SPA authentication driver is used with an adversarial SPA resource, there can be an out-of-bounds write that crashes the connection instance, or erroneous data processing that divulges data from uninitialized heap memory.

## References

- https://exim.org/static/doc/security/CVE-2025-40687.txt
- https://www.openwall.com/lists/oss-security/2026/04/30/21
- https://exim.org/static/doc/security/cve-2026-04.1/CVE2026-40687.assessment
- https://code.exim.org/exim/exim/commit/68b963b9f75ca27b38e1c0f8c87037990199f505

**4.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `exim` (4.99.1@nixos-25.11, 4.99.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515466
