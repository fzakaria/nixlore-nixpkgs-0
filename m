From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Luanti_5_before_5.15.2_sometimes_allows_unintended_access_to_an?= =?utf-8?q?_=E2=80=A6?=
Date: Fri, 17 Apr 2026 12:10:27 +0000
Message-ID: <510868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510868
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40960](https://nvd.nist.gov/vuln/detail/CVE-2026-40960)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1138)

## Description

Luanti 5 before 5.15.2 sometimes allows unintended access to an insecure environment. If at least one mod is listed as secure.trusted_mods or secure.http_mods, then a crafted mod can intercept the request for the insecure environment or HTTP API, and also receive access to it.

## References

- https://github.com/luanti-org/luanti/security/advisories/GHSA-22c4-238c-m5j4
- https://github.com/luanti-org/luanti/commit/0faf529bc4b89e70a275ed1162047815118f2413
- https://github.com/luanti-org/luanti/commit/827fd4cf7f989482b2dad381fa4afd642ea73e8c

**8.1 HIGH** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:C/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `luanti` (5.14.0@nixos-25.11, 5.15.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510868
