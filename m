From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Copyparty vulnerable to eflected cross-site scripting via setck parameter
Date: Fri, 27 Feb 2026 11:41:41 +0000
Message-ID: <494749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494749
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27948](https://nvd.nist.gov/vuln/detail/CVE-2026-27948)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0407)
- affected package maintainers: cc @shelvacu

## Description

Copyparty is a portable file server. In versions prior to 1.20.9, an XSS allows for reflected cross-site scripting via URL-parameter `?setck=...`. Version 1.20.9 fixes the issue.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:L/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `copyparty` (1.19.23@nixos-25.11, 1.20.7@nixos-unstable)
- `copyparty-min` (1.19.23@nixos-25.11, 1.20.7@nixos-unstable)
- `copyparty-most` (1.19.23@nixos-25.11, 1.20.7@nixos-unstable)
- `copyparty-full-buggy` (1.19.23@nixos-25.11, 1.20.7@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/9001/copyparty/security/advisories/GHSA-62cr-6wp5-q43h
Upstream patch: https://github.com/9001/copyparty/commit/31b2801fd041f803f4a3d5c12c7d7cb5419048bc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494749
