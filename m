From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Null pointer accces in aggressive NSEC(3) cache
Date: Thu, 23 Apr 2026 09:34:42 +0000
Message-ID: <512717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512717
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33261](https://nvd.nist.gov/vuln/detail/CVE-2026-33261)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1246)
- affected package maintainers: cc @rnhmjoj

## Description

A zone transition from NSEC to NSEC3 might trigger an internal inconsistency and cause a denial of service.

## References

- https://docs.powerdns.com/recursor/security-advisories/powerdns-advisory-powerdns-2026-03.html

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
- `pdns-recursor` (5.2.8@nixos-25.11, 5.4.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512717
