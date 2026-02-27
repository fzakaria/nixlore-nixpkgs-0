From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick has a heap Buffer Over-read in its DJVU image format handler
Date: Fri, 27 Feb 2026 20:13:06 +0000
Message-ID: <494960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494960
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27799](https://nvd.nist.gov/vuln/detail/CVE-2026-27799)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0477)

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 7.1.2-15 and 6.9.13-40, a heap buffer over-read vulnerability exists in the DJVU image format handler. The vulnerability occurs due to integer truncation when calculating the stride (row size) for pixel buffer allocation. The stride calculation overflows a 32-bit signed integer, resulting in an out-of-bounds memory reads. Versions 7.1.2-15 and 6.9.13-40 contain a patch.

CVSS CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)

Affected packages
- `imagemagick` (7.1.2-13@nixos-25.11, 7.1.2-12@nixos-unstable)
- `imagemagick6` (6.9.13-38@nixos-25.11, 6.9.13-38@nixos-unstable)
- `imagemagickBig` (7.1.2-13@nixos-25.11, 7.1.2-12@nixos-unstable)
- `imagemagick6Big` (6.9.13-38@nixos-25.11, 6.9.13-38@nixos-unstable)
- `imagemagick_light` (7.1.2-13@nixos-25.11, 7.1.2-12@nixos-unstable)
- `imagemagick6_light` (6.9.13-38@nixos-25.11, 6.9.13-38@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494960
