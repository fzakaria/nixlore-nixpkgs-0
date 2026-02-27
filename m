From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick has a NULL pointer dereference in MSL parser via <comment> tag before image load
Date: Fri, 27 Feb 2026 20:12:01 +0000
Message-ID: <494932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494932
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23952](https://nvd.nist.gov/vuln/detail/CVE-2026-23952)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0450)
- affected package maintainers: cc @rhendric, @faukah, @dotlambda

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. Versions 14.10.1 and below have a NULL pointer dereference vulnerability in the MSL (Magick Scripting Language) parser when processing <comment> tags before images are loaded. This can lead to DoS attack due to assertion failure (debug builds) or NULL pointer dereference (release builds). This issue is fixed in version 14.10.2.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `imagemagick` (7.1.2-8@nixos-unstable)
- `imagemagick6` (6.9.13-10@nixos-unstable)
- `imagemagickBig` (7.1.2-8@nixos-unstable)
- `imagemagick6Big` (6.9.13-10@nixos-unstable)
- `imagemagick_light` (7.1.2-8@nixos-unstable)
- `imagemagick6_light` (6.9.13-10@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494932
