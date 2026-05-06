From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PrefectHQ prefect GitRepository Pull storage.py argument injection
Date: Wed, 06 May 2026 07:51:05 +0000
Message-ID: <517204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517204
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-7725](https://nvd.nist.gov/vuln/detail/CVE-2026-7725)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1414)
- affected package maintainers: cc @happysalada, @MrMebelMan

## Description

A vulnerability was found in PrefectHQ prefect up to 3.6.25.dev6. Affected by this issue is some unknown functionality of the file src/prefect/runner/storage.py of the component GitRepository Pull Handler. The manipulation of the argument commit_sha/directories results in argument injection. It is possible to launch the attack remotely. The exploit has been made public and could be used. Upgrading to version 3.6.25.dev7 can resolve this issue. The patch is identified as 6a9d9918716ce4ee0297b69f3046f7067ef1faae. It is advisable to upgrade the affected component. The vendor was contacted early, responded in a very professional manner and quickly released a fixed version of the affected product.

## References

- [VDB-360901 | PrefectHQ prefect GitRepository Pull storage.py argument injection](https://vuldb.com/vuln/360901) (`vdb-entry`, `technical-description`)
- https://gist.github.com/nedlir/c37d90dda5f715790eafc970b2ef0c8a (`exploit`)
- https://github.com/PrefectHQ/prefect/pull/21384 (`patch`, `issue-tracking`)
- https://github.com/PrefectHQ/prefect/commit/6a9d9918716ce4ee0297b69f3046f7067ef1faae (`patch`)

**6.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:L/E:P/RL:O/RC:C
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Exploit Code Maturity (E): Proof-of-Concept (P)
- Remediation Level (RL): Official Fix (O)
- Report Confidence (RC): Confirmed (C)

Affected packages
- `prefect` (3.5.0@nixos-25.11, 3.5.0@nixos-unstable)
- `python312Packages.prefect` (3.5.0@nixos-25.11)
- `python313Packages.prefect` (3.5.0@nixos-25.11, 3.5.0@nixos-unstable)
- `python314Packages.prefect` (3.5.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517204
