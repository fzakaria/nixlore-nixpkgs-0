From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CairoSVG vulnerable to Exponential DoS via recursive <use> element amplification
Date: Sun, 15 Mar 2026 16:50:12 +0000
Message-ID: <500135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500135
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-31899](https://nvd.nist.gov/vuln/detail/CVE-2026-31899)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0646)
- affected package maintainers: cc @sarahec

## Description

CairoSVG is an SVG converter based on Cairo, a 2D graphics library. Prior to Kozea/CairoSVG has exponential denial of service via recursive <use> element amplification in cairosvg/defs.py. This causes CPU exhaustion from a small input.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `cairosvg` (2.8.2@nixos-25.11, 2.8.2@nixos-unstable)
- `python312Packages.cairosvg` (2.8.2@nixos-25.11)
- `python313Packages.cairosvg` (2.8.2@nixos-25.11, 2.8.2@nixos-unstable)
- `python314Packages.cairosvg` (2.8.2@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/Kozea/CairoSVG/security/advisories/GHSA-f38f-5xpm-9r7c
Upstream patch: https://github.com/Kozea/CairoSVG/commit/6dde8685ed3f19837767bce7a13a5491e3d0e0bf
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500135
