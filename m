From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PrefectHQ prefect Health Check API health endswith improper authentication
Date: Wed, 06 May 2026 07:48:43 +0000
Message-ID: <517175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517175
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-7722](https://nvd.nist.gov/vuln/detail/CVE-2026-7722)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1386)
- affected package maintainers: cc @happysalada, @MrMebelMan

## Description

A vulnerability was detected in PrefectHQ prefect up to 3.6.21. This impacts the function endswith of the file /api/health of the component Health Check API. Performing a manipulation results in improper authentication. The attack is possible to be carried out remotely. The exploit is now public and may be used. Upgrading to version 3.6.22 will fix this issue. The patch is named e21617125335025b4b27e7d6f0ca028e8e8f3b79. Upgrading the affected component is recommended. The vendor was contacted early, responded in a very professional manner and quickly released a fixed version of the affected product.

## References

- [VDB-360898 | PrefectHQ prefect Health Check API health endswith improper authentication](https://vuldb.com/vuln/360898) (`vdb-entry`, `technical-description`)
- https://gist.github.com/nedlir/f576abbb0e491dc9bb7e106c140dda04 (`exploit`)
- https://github.com/PrefectHQ/prefect/pull/21063 (`patch`, `issue-tracking`)
- https://github.com/PrefectHQ/prefect/commit/e21617125335025b4b27e7d6f0ca028e8e8f3b79 (`patch`)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N/E:P/RL:O/RC:C
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Exploit Code Maturity (E): Proof-of-Concept (P)
- Remediation Level (RL): Official Fix (O)
- Report Confidence (RC): Confirmed (C)

Affected packages
- `prefect` (3.5.0@nixos-25.11, 3.5.0@nixos-unstable)
- `python312Packages.prefect` (3.5.0@nixos-25.11)
- `python313Packages.prefect` (3.5.0@nixos-25.11, 3.5.0@nixos-unstable)
- `python314Packages.prefect` (3.5.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517175
