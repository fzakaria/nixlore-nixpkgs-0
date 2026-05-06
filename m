From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PrefectHQ prefect Webhook/Notification validate_restricted_url toctou
Date: Wed, 06 May 2026 07:48:45 +0000
Message-ID: <517176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517176
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-7724](https://nvd.nist.gov/vuln/detail/CVE-2026-7724)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1387)
- affected package maintainers: cc @happysalada, @MrMebelMan

## Description

A vulnerability has been found in PrefectHQ prefect up to 3.6.28.dev1. Affected by this vulnerability is the function validate_restricted_url of the component Webhook/Notification. The manipulation leads to time-of-check time-of-use. It is possible to initiate the attack remotely. The attack is considered to have high complexity. The exploitation appears to be difficult. The exploit has been disclosed to the public and may be used. Upgrading to version 3.6.28.dev2 addresses this issue. The identifier of the patch is 7c70ac54a5e101431d83b9f2681ec88d5e0021ed. Upgrading the affected component is advised. The vendor was contacted early, responded in a very professional manner and quickly released a fixed version of the affected product.

## References

- [VDB-360900 | PrefectHQ prefect Webhook/Notification validate_restricted_url toctou](https://vuldb.com/vuln/360900) (`vdb-entry`, `technical-description`)
- https://github.com/PrefectHQ/prefect/pull/21591 (`patch`, `issue-tracking`)
- https://gist.github.com/nedlir/fa99777e8989414585d08c3625bf044a (`exploit`)
- https://github.com/PrefectHQ/prefect/commit/7c70ac54a5e101431d83b9f2681ec88d5e0021ed (`patch`)

**5.0 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:L/I:L/A:L/E:P/RL:O/RC:C
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/517176
