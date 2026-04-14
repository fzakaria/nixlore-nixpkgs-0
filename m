From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick: Heap buffer overflow (WRITE) in the YAML and JSON encoders
Date: Tue, 14 Apr 2026 11:24:49 +0000
Message-ID: <509926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509926
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40169](https://nvd.nist.gov/vuln/detail/CVE-2026-40169)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1104)
- affected package maintainers: cc @dotlambda, @rhendric, @faukah

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. In versions below 7.1.2-19, a crafted image could result in an out of bounds heap write when writing a yaml or json output, resulting in a crash. This issue has been fixed in version 7.1.2-19.

## References

- [https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-5592-p365-24xh](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-5592-p365-24xh) (`x_refsource_CONFIRM`)
- [https://github.com/ImageMagick/ImageMagick/commit/f86452a8aea37bf2b4bd36127f836dcc5f138b38](https://github.com/ImageMagick/ImageMagick/commit/f86452a8aea37bf2b4bd36127f836dcc5f138b38) (`x_refsource_MISC`)

**6.2 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `imagemagick` (7.1.2-18@nixos-25.11, 7.1.2-17@nixos-unstable)
- `imagemagick6` (6.9.13-38@nixos-25.11)
- `imagemagickBig` (7.1.2-18@nixos-25.11, 7.1.2-17@nixos-unstable)
- `imagemagick6Big` (6.9.13-38@nixos-25.11)
- `imagemagick_light` (7.1.2-18@nixos-25.11, 7.1.2-17@nixos-unstable)
- `imagemagick6_light` (6.9.13-38@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509926
