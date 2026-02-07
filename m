From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lua segfault in unpack()
Date: Sat, 07 Feb 2026 16:59:10 +0000
Message-ID: <488008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488008
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-67482](https://nvd.nist.gov/vuln/detail/CVE-2025-67482)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0138)
- affected package maintainers: cc @georgyo

## Description

Vulnerability in Wikimedia Foundation Scribunto, Wikimedia Foundation luasandbox. This vulnerability is associated with program files includes/Engines/LuaCommon/lualib/mwInit.Lua, library.C.

This issue affects Scribunto: from * before 1.39.16, 1.43.6, 1.44.3, 1.45.1; luasandbox: from * before fea2304f8f6ab30314369a612f4f5b165e68e95a.

Affected packages
- `phpExtensions.luasandbox` (4.1.3@nixos-unstable)
- `php81Extensions.luasandbox` (4.1.2@nixos-25.05)
- `php82Extensions.luasandbox` (4.1.2@nixos-25.05, 4.1.3@nixos-unstable)
- `php83Extensions.luasandbox` (4.1.2@nixos-25.05, 4.1.3@nixos-unstable)
- `php84Extensions.luasandbox` (4.1.2@nixos-25.05)
- `php85Extensions.luasandbox` (4.1.3@nixos-unstable)

## Additional comment
```
Unstable fix: https://github.com/NixOS/nixpkgs/pull/473141
Upstream fix: https://github.com/wikimedia/mediawiki-php-luasandbox/commit/fea2304f8f6ab30314369a612f4f5b165e68e95a
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488008
