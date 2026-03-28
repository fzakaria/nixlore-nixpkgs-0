From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypdf: Possible infinite loop during recovery attempts in DictionaryObject.read_from_stream
Date: Sat, 28 Mar 2026 19:08:49 +0000
Message-ID: <504451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504451
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33699](https://nvd.nist.gov/vuln/detail/CVE-2026-33699)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0818)
- affected package maintainers: cc @javaes, @desiderius, @ambroisie

## Description

pypdf is a free and open-source pure-python PDF library. Versions prior to 6.9.2 have a vulnerability in which an attacker can craft a PDF which leads to an infinite loop. This requires reading a file in non-strict mode. This has been fixed in pypdf 6.9.2. If users cannot upgrade yet, consider applying the changes from the patch manually.

Affected packages
- `python312Packages.pypdf` (6.8.0@nixos-25.11)
- `python313Packages.pypdf` (6.8.0@nixos-25.11, 6.8.0@nixos-unstable)
- `python314Packages.pypdf` (6.8.0@nixos-unstable)
- `python312Packages.pypdf2` (pypdf2-3.0.1@nixos-25.11)
- `python312Packages.pypdf3` (pypdf3-1.0.6@nixos-25.11)
- `python313Packages.pypdf2` (pypdf2-3.0.1@nixos-25.11, pypdf2-3.0.1@nixos-unstable)
- `python313Packages.pypdf3` (pypdf3-1.0.6@nixos-25.11, pypdf3-1.0.6@nixos-unstable)
- `python314Packages.pypdf2` (pypdf2-3.0.1@nixos-unstable)
- `python314Packages.pypdf3` (pypdf3-1.0.6@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/py-pdf/pypdf/security/advisories/GHSA-87mj-5ggw-8qc3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504451
