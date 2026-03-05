From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vaultwarden: Collection Management Operations Allowed Without `manage` Verification for Manager Role
Date: Thu, 05 Mar 2026 10:56:37 +0000
Message-ID: <496849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496849
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27803](https://nvd.nist.gov/vuln/detail/CVE-2026-27803)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0516)

## Description

Vaultwarden is an unofficial Bitwarden compatible server written in Rust, formerly known as bitwarden_rs. Prior to version 1.35.4, when a Manager has manage=false for a given collection, they can still perform several management operations as long as they have access to the collection. This issue has been patched in version 1.35.4.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)

Affected packages
- `vaultwarden` (1.35.4@nixos-25.11, 1.35.4@nixos-unstable)
- `vaultwarden-mysql` (1.35.4@nixos-25.11, 1.35.4@nixos-unstable)
- `vaultwarden-sqlite` (1.35.4@nixos-25.11, 1.35.4@nixos-unstable)
- `vaultwarden-postgresql` (1.35.4@nixos-25.11, 1.35.4@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/dani-garcia/vaultwarden/security/advisories/GHSA-h4hq-rgvh-wh27
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496849
