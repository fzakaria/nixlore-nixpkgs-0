From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incus: Nil-Pointer Dereference via S3 Bucket Import
Date: Fri, 08 May 2026 10:35:46 +0000
Message-ID: <518012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518012
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41647](https://nvd.nist.gov/vuln/detail/CVE-2026-41647)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1436)
- affected package maintainers: cc @adamcstephens, @aanderse, @herbetom, @megheaiulian

## Description

Incus is a system container and virtual machine manager. Prior to version 7.0.0, a missing error handling could lead an authenticated Incus user to cause a daemon crash through the import of a truncated storage bucket backup file. This issue has been patched in version 7.0.0.

## References

- [https://github.com/lxc/incus/security/advisories/GHSA-fwj8-62r8-8p8m](https://github.com/lxc/incus/security/advisories/GHSA-fwj8-62r8-8p8m) (`x_refsource_CONFIRM`)
- [https://github.com/lxc/incus/releases/tag/v7.0.0](https://github.com/lxc/incus/releases/tag/v7.0.0) (`x_refsource_MISC`)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

Affected packages
- `incus` (6.23.0@nixos-25.11, 6.23.0@nixos-unstable)
- `incus-lts` (6.0.6-unstable-2026-03-27@nixos-25.11, 6.0.6-unstable-2026-03-27@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518012
