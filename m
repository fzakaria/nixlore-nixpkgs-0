From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick: Heap BufferOverflow write of single zero byte when parsing XML
Date: Tue, 14 Apr 2026 11:24:26 +0000
Message-ID: <509918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509918
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33899](https://nvd.nist.gov/vuln/detail/CVE-2026-33899)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1097)
- affected package maintainers: cc @dotlambda, @rhendric, @faukah

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. In versions below 7.1.2-189 and 6.9.13-44, when `Magick` parses an XML file it is possible that a single zero byte is written out of the bounds. This issue has been fixed in versions 6.9.13-44 and 7.1.2-19.

## References

- [https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-cr67-pvmx-2pp2](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-cr67-pvmx-2pp2) (`x_refsource_CONFIRM`)
- [https://github.com/ImageMagick/ImageMagick/commit/ae679e2fd19ec656bfab9f822ae4cf06bf91604d](https://github.com/ImageMagick/ImageMagick/commit/ae679e2fd19ec656bfab9f822ae4cf06bf91604d) (`x_refsource_MISC`)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `imagemagick` (7.1.2-18@nixos-25.11, 7.1.2-17@nixos-unstable)
- `imagemagick6` (6.9.13-38@nixos-25.11)
- `imagemagickBig` (7.1.2-18@nixos-25.11, 7.1.2-17@nixos-unstable)
- `imagemagick6Big` (6.9.13-38@nixos-25.11)
- `imagemagick_light` (7.1.2-18@nixos-25.11, 7.1.2-17@nixos-unstable)
- `imagemagick6_light` (6.9.13-38@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509918
