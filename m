From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypdf has a possible infinite loop when loading circular /Prev entries in cross-reference streams
Date: Fri, 27 Feb 2026 11:41:48 +0000
Message-ID: <494750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494750
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27628](https://nvd.nist.gov/vuln/detail/CVE-2026-27628)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0408)
- affected package maintainers: cc @javaes, @desiderius

## Description

pypdf is a free and open-source pure-python PDF library. Prior to 6.7.2, an attacker who uses this vulnerability can craft a PDF which leads to an infinite loop. This requires reading the file. This has been fixed in pypdf 6.7.2. As a workaround, one may apply the patch manually.

Affected packages
- `python312Packages.pypdf` (6.6.0@nixos-25.11)
- `python313Packages.pypdf` (6.6.0@nixos-25.11, 6.7.0@nixos-unstable)
- `python314Packages.pypdf` (6.7.0@nixos-unstable)
- `python312Packages.pypdf2` (pypdf2-3.0.1@nixos-25.11)
- `python313Packages.pypdf2` (pypdf2-3.0.1@nixos-25.11, pypdf2-3.0.1@nixos-unstable)
- `python314Packages.pypdf2` (pypdf2-3.0.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/py-pdf/pypdf/security/advisories/GHSA-2rw7-x74f-jg35
Upstream patch: https://github.com/py-pdf/pypdf/commit/0fbd95938724ad2d72688d4112207c0590f0483f
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494750
