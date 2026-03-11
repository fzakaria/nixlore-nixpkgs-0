From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypdf: manipulated stream length values can exhaust RAM
Date: Wed, 11 Mar 2026 12:23:41 +0000
Message-ID: <498853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498853
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-31826](https://nvd.nist.gov/vuln/detail/CVE-2026-31826)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0619)
- affected package maintainers: cc @javaes

## Description

pypdf is a free and open-source pure-python PDF library. Prior to 6.8.0, an attacker who uses this vulnerability can craft a PDF which leads to large memory usage. This requires parsing a content stream with a rather large /Length value, regardless of the actual data length inside the stream. This vulnerability is fixed in 6.8.0.

Affected packages
- `python312Packages.pypdf` (6.6.0@nixos-25.11)
- `python313Packages.pypdf` (6.6.0@nixos-25.11, 6.7.0@nixos-unstable)
- `python314Packages.pypdf` (6.7.0@nixos-unstable)

## Additional comment
```
https://github.com/py-pdf/pypdf/security/advisories/GHSA-hqmh-ppp3-xvm7
https://github.com/py-pdf/pypdf/releases/tag/6.8.0
https://github.com/py-pdf/pypdf/pull/3675
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498853
