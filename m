From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypdf has possible long runtimes/large memory usage for large /ToUnicode streams
Date: Thu, 26 Feb 2026 14:08:24 +0000
Message-ID: <494381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494381
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27025](https://nvd.nist.gov/vuln/detail/CVE-2026-27025)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0336)
- affected package maintainers: cc @javaes, @desiderius, @ambroisie

## Description

pypdf is a free and open-source pure-python PDF library. Prior to 6.7.1, an attacker who uses this vulnerability can craft a PDF which leads to long runtimes and large memory consumption. This requires parsing the /ToUnicode entry of a font with unusually large values, for example during text extraction. This vulnerability is fixed in 6.7.1.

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
Upstream advisory: https://github.com/py-pdf/pypdf/security/advisories/GHSA-wgvp-vg3v-2xq3
Upstream patch: https://github.com/py-pdf/pypdf/commit/77d7b8d7cfbe8dd179858dfa42666f73fc6e57a2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494381
