From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick: Stack Overflow via Recursive FX Expression Parsing
Date: Tue, 14 Apr 2026 11:25:04 +0000
Message-ID: <509931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509931
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33902](https://nvd.nist.gov/vuln/detail/CVE-2026-33902)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1109)
- affected package maintainers: cc @dotlambda, @rhendric, @faukah

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. In versions below both 7.1.2-19 and 6.9.13-44, a stack overflow vulnerability in ImageMagick's FX expression parser allows an attacker to crash the process by providing a deeply nested expression. This issue has been fixed in versions 6.9.13-44 and 7.1.2-19.

## References

- [https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-f4qm-vj5j-9xpw](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-f4qm-vj5j-9xpw) (`x_refsource_CONFIRM`)
- [https://github.com/ImageMagick/ImageMagick/commit/d3c0a37485314c5ccef72efb18f3847cd53868ba](https://github.com/ImageMagick/ImageMagick/commit/d3c0a37485314c5ccef72efb18f3847cd53868ba) (`x_refsource_MISC`)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/509931
