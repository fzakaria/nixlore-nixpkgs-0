From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PrefectHQ prefect WebSocket Endpoint in missing authentication
Date: Wed, 06 May 2026 07:49:52 +0000
Message-ID: <517183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517183
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-7723](https://nvd.nist.gov/vuln/detail/CVE-2026-7723)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1394)
- affected package maintainers: cc @happysalada, @MrMebelMan

## Description

A flaw has been found in PrefectHQ prefect up to 3.6.13. Affected is an unknown function of the file /api/events/in of the component WebSocket Endpoint. Executing a manipulation can lead to missing authentication. The attack may be performed from remote. The exploit has been published and may be used. Upgrading to version 3.6.14 is able to address this issue. This patch is called f8afecadf88ea5f73694dafa3a365b9d8fae1ad6. It is recommended to upgrade the affected component. The vendor was contacted early, responded in a very professional manner and quickly released a fixed version of the affected product.

## References

- [VDB-360899 | PrefectHQ prefect WebSocket Endpoint in missing authentication](https://vuldb.com/vuln/360899) (`vdb-entry`)
- https://gist.github.com/nedlir/f1ab8aa038aafbcc6beeef21fab1d74f (`exploit`)
- https://github.com/PrefectHQ/prefect/pull/20372 (`patch`, `issue-tracking`)
- https://github.com/PrefectHQ/prefect/commit/f8afecadf88ea5f73694dafa3a365b9d8fae1ad6 (`patch`)

**7.3 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:L/A:L/E:P/RL:O/RC:C
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/517183
