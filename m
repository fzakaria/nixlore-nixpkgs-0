From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gotenberg: Chromium deny-list bypass via case-insensitive URL scheme
Date: Tue, 31 Mar 2026 11:53:50 +0000
Message-ID: <505330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505330
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27018](https://nvd.nist.gov/vuln/detail/CVE-2026-27018)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0889)
- affected package maintainers: cc @pyrox0

## Description

Gotenberg is an API for converting document formats. Prior to version 8.29.0, the fix introduced for CVE-2024-21527 can be bypassed using mixed-case or uppercase URL schemes. This issue has been patched in version 8.29.0.

Affected packages
- `gotenberg` (8.24.0@nixos-25.11, 8.27.0@nixos-unstable)

## Additional comment
```
https://github.com/gotenberg/gotenberg/security/advisories/GHSA-jjwv-57xh-xr6r
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505330
