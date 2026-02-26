From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypdf has a possible infinite loop when processing TreeObject
Date: Thu, 26 Feb 2026 10:30:22 +0000
Message-ID: <494319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494319
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27024](https://nvd.nist.gov/vuln/detail/CVE-2026-27024)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0315)
- affected package maintainers: cc @javaes, @desiderius, @ambroisie

## Description

pypdf is a free and open-source pure-python PDF library. Prior to 6.7.1, an attacker who uses this vulnerability can craft a PDF which leads to an infinite loop. This requires accessing the children of a TreeObject, for example as part of outlines. This vulnerability is fixed in 6.7.1.

Affected packages
- `python312Packages.pypdf` (6.6.0@nixos-25.11)
- `python313Packages.pypdf` (6.6.0@nixos-25.11, 6.7.0@nixos-unstable)
- `python314Packages.pypdf` (6.7.0@nixos-unstable)
- `python312Packages.pypdf2` (pypdf2-3.0.1@nixos-25.11)
- `python312Packages.pypdf3` (pypdf3-1.0.6@nixos-25.11)
- `python313Packages.pypdf2` (pypdf2-3.0.1@nixos-25.11, pypdf2-3.0.1@nixos-unstable)
- `python313Packages.pypdf3` (pypdf3-1.0.6@nixos-25.11, pypdf3-1.0.6@nixos-unstable)
- `python314Packages.pypdf2` (pypdf2-3.0.1@nixos-unstable)
- `python314Packages.pypdf3` (pypdf3-1.0.6@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/py-pdf/pypdf/security/advisories/GHSA-996q-pr4m-cvgq
Upstream patch: https://github.com/py-pdf/pypdf/commit/bd2f6d052fe5941e85e37082c2a43453d48d1295
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494319
