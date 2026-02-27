From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick's MSL: Stack overflow via infinite recursion in ProcessMSLScript
Date: Fri, 27 Feb 2026 20:23:04 +0000
Message-ID: <494968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494968
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23874](https://nvd.nist.gov/vuln/detail/CVE-2026-23874)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0482)

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. Versions prior to 7.1.2-13 have a stack overflow via infinite recursion in MSL (Magick Scripting Language) `<write>` command when writing to MSL format. Version 7.1.2-13 fixes the issue.

CVSS CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/494968
