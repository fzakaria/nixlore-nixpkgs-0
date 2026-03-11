From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick affected by stack corruption through long morphology kernel names or arrays
Date: Wed, 11 Mar 2026 12:20:28 +0000
Message-ID: <498823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498823
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28494](https://nvd.nist.gov/vuln/detail/CVE-2026-28494)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0590)
- affected package maintainers: cc @faukah, @rhendric, @dotlambda

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 7.1.2-16 and 6.9.13-41, a stack buffer overflow exists in ImageMagick's morphology kernel parsing functions. User-controlled kernel strings exceeding a buffer are copied into fixed-size stack buffers via memcpy without bounds checking, resulting in stack corruption. This vulnerability is fixed in 7.1.2-16 and 6.9.13-41.

CVSS CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `imagemagick` (7.1.2-13@nixos-25.11, 7.1.2-13@nixos-unstable)
- `imagemagickBig` (7.1.2-13@nixos-25.11, 7.1.2-13@nixos-unstable)
- `imagemagick_light` (7.1.2-13@nixos-25.11, 7.1.2-13@nixos-unstable)

## Additional comment
```
https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-932h-jw47-73jm
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498823
