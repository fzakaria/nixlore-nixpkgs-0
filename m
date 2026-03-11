From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick has a heap Buffer Over-Read in BilateralBlurImage
Date: Wed, 11 Mar 2026 12:20:42 +0000
Message-ID: <498826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498826
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-30935](https://nvd.nist.gov/vuln/detail/CVE-2026-30935)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0593)
- affected package maintainers: cc @faukah, @rhendric, @dotlambda

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 7.1.2-16, BilateralBlurImage contains a heap buffer over-read caused by an incorrect conversion. When processing a crafted image with the -bilateral-blur operation an out of bounds read can occur. This vulnerability is fixed in 7.1.2-16.

CVSS CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `imagemagick` (7.1.2-13@nixos-25.11, 7.1.2-13@nixos-unstable)
- `imagemagickBig` (7.1.2-13@nixos-25.11, 7.1.2-13@nixos-unstable)
- `imagemagick_light` (7.1.2-13@nixos-25.11, 7.1.2-13@nixos-unstable)

## Additional comment
```
https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-cqw9-w2m7-r2m2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498826
