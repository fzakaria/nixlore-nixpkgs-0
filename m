From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?GCHQ_CyberChef_before_11.0.0_allows_XSS_via_Show_Base64_offsets?= =?utf-8?q?,_=E2=80=A6?=
Date: Thu, 30 Apr 2026 08:04:04 +0000
Message-ID: <514994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514994
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42615](https://nvd.nist.gov/vuln/detail/CVE-2026-42615)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1294)
- affected package maintainers: cc @sebastianblunt, @aldenparker

## Description

GCHQ CyberChef before 11.0.0 allows XSS via Show Base64 offsets, as demonstrated by the /#recipe=Show_Base64_offsets('%3Cscript substring.

## References

- https://github.com/gchq/CyberChef/issues/2344
- https://github.com/gchq/CyberChef/commit/9641ae07f92e9af50f10e978385465b2f4a36c4d
- https://github.com/gchq/CyberChef/pull/2346

**7.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:L/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `cyberchef` (10.19.4@nixos-25.11, 10.23.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514994
