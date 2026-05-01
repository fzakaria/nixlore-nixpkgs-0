From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_Exim_before_4.99.2,_when_JSON_lookup_is_enabled,_an_?= =?utf-8?q?=E2=80=A6?=
Date: Fri, 01 May 2026 12:48:51 +0000
Message-ID: <515468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515468
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40685](https://nvd.nist.gov/vuln/detail/CVE-2026-40685)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1353)

## Description

In Exim before 4.99.2, when JSON lookup is enabled, an out-of-bounds heap write can occur when a JSON operator encounters malformed JSON in an untrusted header, because of an incorrect implementation of \ skipping.

## References

- https://exim.org/static/doc/security/CVE-2025-40685.txt
- https://www.openwall.com/lists/oss-security/2026/04/30/21
- https://exim.org/static/doc/security/cve-2026-04.1/CVE2026-40685.assessment
- https://code.exim.org/exim/exim/commit/9fdc057e71b87c87a0d3d2288b2810a0efaaba57

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)

Affected packages
- `exim` (4.99.1@nixos-25.11, 4.99.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515468
