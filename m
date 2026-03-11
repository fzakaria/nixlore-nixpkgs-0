From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick has a stack buffer overflow in MagnifyImage
Date: Wed, 11 Mar 2026 12:20:33 +0000
Message-ID: <498824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498824
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-30929](https://nvd.nist.gov/vuln/detail/CVE-2026-30929)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0591)
- affected package maintainers: cc @faukah, @rhendric, @dotlambda

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 7.1.2-16 and 6.9.13-41, MagnifyImage uses a fixed-size stack buffer. When using a specific image it is possible to overflow this buffer and corrupt the stack. This vulnerability is fixed in 7.1.2-16 and 6.9.13-41.

CVSS CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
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
https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-rqq8-jh93-f4vg
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498824
