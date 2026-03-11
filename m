From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick has a Heap Overflow when writing extremely large image profile in the PNG encoder
Date: Wed, 11 Mar 2026 12:22:11 +0000
Message-ID: <498838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498838
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-30883](https://nvd.nist.gov/vuln/detail/CVE-2026-30883)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0605)
- affected package maintainers: cc @faukah, @rhendric, @dotlambda

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 7.1.2-16 and 6.9.13-41, an extremely large image profile could result in a heap overflow when encoding a PNG image. This vulnerability is fixed in 7.1.2-16 and 6.9.13-41.

CVSS CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)

Affected packages
- `imagemagick` (7.1.2-13@nixos-25.11, 7.1.2-13@nixos-unstable)
- `imagemagickBig` (7.1.2-13@nixos-25.11, 7.1.2-13@nixos-unstable)
- `imagemagick_light` (7.1.2-13@nixos-25.11, 7.1.2-13@nixos-unstable)

## Additional comment
```
https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-qmw5-2p58-xvrc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498838
