From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick has a Path Policy TOCTOU symlink race bypass
Date: Wed, 11 Mar 2026 12:21:54 +0000
Message-ID: <498835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498835
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28689](https://nvd.nist.gov/vuln/detail/CVE-2026-28689)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0602)
- affected package maintainers: cc @faukah, @rhendric, @dotlambda

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 7.1.2-16 and 6.9.13-41, domain="path" authorization is checked before final file open/use. A symlink swap between check-time and use-time bypasses policy-denied read/write. This vulnerability is fixed in 7.1.2-16 and 6.9.13-41.

CVSS CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:H/I:H/A:N
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)

Affected packages
- `imagemagick` (7.1.2-13@nixos-25.11, 7.1.2-13@nixos-unstable)
- `imagemagickBig` (7.1.2-13@nixos-25.11, 7.1.2-13@nixos-unstable)
- `imagemagick_light` (7.1.2-13@nixos-25.11, 7.1.2-13@nixos-unstable)

## Additional comment
```
https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-493f-jh8w-qhx3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498835
