From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plack::Middleware::Session::Cookie versions through 0.21 for Perl allows remote code execution
Date: Fri, 27 Mar 2026 11:37:21 +0000
Message-ID: <504050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504050
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2014-125112](https://nvd.nist.gov/vuln/detail/CVE-2014-125112)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0799)

## Description

Plack::Middleware::Session::Cookie versions through 0.21 for Perl allows remote code execution.

Plack::Middleware::Session::Cookie versions through 0.21 has a security vulnerability where it allows an attacker to execute arbitrary code on the server during deserialization of the cookie data, when there is no secret used to sign the cookie.

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `perlPackages.PlackMiddlewareSession` (0.33@nixos-25.11, 0.33@nixos-unstable)
- `perl5Packages.PlackMiddlewareSession` (0.33@nixos-unstable)
- `perl538Packages.PlackMiddlewareSession` (0.33@nixos-25.11)
- `perl540Packages.PlackMiddlewareSession` (0.33@nixos-25.11)

## Additional comment
```
Advisory: http://www.openwall.com/lists/oss-security/2026/03/26/2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504050
