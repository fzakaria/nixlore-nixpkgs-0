From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trilium Notes has a Timing Attack Vulnerability in /api/login/sync
Date: Sat, 07 Feb 2026 17:54:39 +0000
Message-ID: <488030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488030
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-68621](https://nvd.nist.gov/vuln/detail/CVE-2025-68621)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0144)
- affected package maintainers: cc @eliandoran, @FliegendeWurst

## Description

Trilium Notes is an open-source, cross-platform hierarchical note taking application with focus on building large personal knowledge bases.  Prior to 0.101.0, a critical timing attack vulnerability in Trilium's sync authentication endpoint allows unauthenticated remote attackers to recover HMAC authentication hashes byte-by-byte through statistical timing analysis. This enables complete authentication bypass without password knowledge, granting full read/write access to victim's knowledge base. This vulnerability is fixed in 0.101.0.

CVSS CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)

Affected packages
- `trilium-server` (0.99.5@nixos-25.11, 0.101.3@nixos-unstable)
- `trilium-desktop`
- `trilium-next-desktop` (0.99.5@nixos-25.11, 0.101.3@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/TriliumNext/Trilium/security/advisories/GHSA-hxf6-58cx-qq3x
Upstream PR: https://github.com/TriliumNext/Trilium/pull/8129
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488030
