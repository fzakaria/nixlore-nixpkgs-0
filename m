From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pillow has an out-of-bounds write when loading PSD images
Date: Sun, 15 Feb 2026 14:07:47 +0000
Message-ID: <490677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490677
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25990](https://nvd.nist.gov/vuln/detail/CVE-2026-25990)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0237)

## Description

Pillow is a Python imaging library. From 10.3.0 to before 12.1.1, n out-of-bounds write may be triggered when loading a specially crafted PSD image. This vulnerability is fixed in 12.1.1.

Affected packages
- `python312Packages.pillow` (12.1.0@nixos-25.11)
- `python313Packages.pillow` (12.1.0@nixos-25.11, 12.1.0@nixos-unstable)
- `python314Packages.pillow` (12.1.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/python-pillow/Pillow/security/advisories/GHSA-cfh3-3jmp-rvhc
Upstream patch: https://github.com/python-pillow/Pillow/commit/9000313cc5d4a31bdcdd6d7f0781101abab553aa
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490677
