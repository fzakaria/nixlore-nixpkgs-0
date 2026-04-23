From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Insufficient validation of zonemd record
Date: Thu, 23 Apr 2026 09:34:28 +0000
Message-ID: <512712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512712
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33601](https://nvd.nist.gov/vuln/detail/CVE-2026-33601)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1241)
- affected package maintainers: cc @rnhmjoj

## Description

If you use the zoneToCache function with a malicious authoritative server, an attacker can send a zone that result in a null pointer dereference, caused by a missing consistency check and leading to a denial of service.

## References

- https://docs.powerdns.com/recursor/security-advisories/powerdns-advisory-powerdns-2026-03.html

**4.4 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `pdns-recursor` (5.2.8@nixos-25.11, 5.4.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512712
