From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick has heap overflow in pcd decoder that leads to out of bounds read.
Date: Fri, 27 Feb 2026 20:12:12 +0000
Message-ID: <494938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494938
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26284](https://nvd.nist.gov/vuln/detail/CVE-2026-26284)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0456)

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 7.1.2-15 and 6.9.13-40, ImageMagick lacks proper boundary checking when processing Huffman-coded data from PCD (Photo CD) files. The decoder contains an function that has an incorrect initialization that could cause an out of bounds read. Versions 7.1.2-15 and 6.9.13-40 contain a patch.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `imagemagick` (7.1.2-13@nixos-25.11, 7.1.2-12@nixos-unstable)
- `imagemagick6` (6.9.13-38@nixos-25.11, 6.9.13-38@nixos-unstable)
- `imagemagickBig` (7.1.2-13@nixos-25.11, 7.1.2-12@nixos-unstable)
- `imagemagick6Big` (6.9.13-38@nixos-25.11, 6.9.13-38@nixos-unstable)
- `imagemagick_light` (7.1.2-13@nixos-25.11, 7.1.2-12@nixos-unstable)
- `imagemagick6_light` (6.9.13-38@nixos-25.11, 6.9.13-38@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494938
