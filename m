From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Insufficient input validation of internal webserver
Date: Thu, 23 Apr 2026 09:34:54 +0000
Message-ID: <512722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512722
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33260](https://nvd.nist.gov/vuln/detail/CVE-2026-33260)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1251)
- affected package maintainers: cc @Mic92, @NickCao, @jojosch, @rnhmjoj

## Description

An attacker can send a web request that causes unlimited memory allocation in the internal web server, leading to a denial of service. The internal web server is disabled by default.

## References

- https://docs.powerdns.com/authoritative/security-advisories/powerdns-advisory-2026-05.html
- https://www.dnsdist.org/security-advisories/powerdns-advisory-for-dnsdist-2026-04.html
- https://docs.powerdns.com/recursor/security-advisories/powerdns-advisory-powerdns-2026-03.html

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `pdns` (4.9.8@nixos-25.11, 5.0.3@nixos-unstable)
- `dnsdist` (1.9.12@nixos-25.11, 2.0.3@nixos-unstable)
- `pdns-recursor` (5.2.8@nixos-25.11, 5.4.0@nixos-unstable)

## Additional comment
```
https://blog.powerdns.com/2026/04/22/powerdns-security-advisory-2026-05-for-powerdns-authoritative-server
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512722
