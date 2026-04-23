From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Out-of-bounds read in cache inspection via Lua
Date: Thu, 23 Apr 2026 09:34:19 +0000
Message-ID: <512708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512708
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33598](https://nvd.nist.gov/vuln/detail/CVE-2026-33598)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1237)
- affected package maintainers: cc @jojosch

## Description

A cached crafted response can cause an out-of-bounds read if custom Lua code calls getDomainListByAddress() or getAddressListByDomain() on a packet cache.

## References

- https://www.dnsdist.org/security-advisories/powerdns-advisory-for-dnsdist-2026-04.html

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
- `dnsdist` (1.9.12@nixos-25.11, 2.0.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512708
