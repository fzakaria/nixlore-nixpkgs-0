From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shaarli vulnerable to stored XSS via Suggested Tags
Date: Tue, 27 Jan 2026 17:42:23 +0000
Message-ID: <484454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484454
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-24476](https://nvd.nist.gov/vuln/detail/CVE-2026-24476)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0090)
- affected package maintainers: cc @schneefux

## Description

Shaarli is a personal bookmarking service. Prior to version 0.16.0, crafting a malicious tag which starting with `"` prematurely ends the `<input>` tag on the start page and allows an attacker to add arbitrary html leading to a possible XSS attack. Version 0.16.0 fixes the issue.

Affected packages
- `shaarli` (0.15.0@nixos-25.05, 0.15.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/shaarli/Shaarli/security/advisories/GHSA-g3xq-mj52-f8pg
Upstream patch: https://github.com/shaarli/Shaarli/commit/b854c789289c4b0dfbb7c1e5793bae7d8f94e063
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484454
