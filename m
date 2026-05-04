From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open5GS UDR nudr-handler.c udr_nudr_dr_handle_subscription_context denial of service
Date: Mon, 04 May 2026 11:11:16 +0000
Message-ID: <516457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516457
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-7707](https://nvd.nist.gov/vuln/detail/CVE-2026-7707)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1372)
- affected package maintainers: cc @xddxdd, @Bot-wxt1221

## Description

A vulnerability was found in Open5GS up to 2.7.7. Impacted is the function udr_nudr_dr_handle_subscription_context of the file /src/udr/nudr-handler.c of the component UDR. The manipulation of the argument pei results in denial of service. The attack can be launched remotely. The exploit has been made public and could be used. The project was informed of the problem early through an issue report but has not responded yet.

## References

- [VDB-360883 | Open5GS UDR nudr-handler.c udr_nudr_dr_handle_subscription_context denial of service](https://vuldb.com/vuln/360883) (`vdb-entry`, `technical-description`)
- https://github.com/open5gs/open5gs/issues/4410 (`issue-tracking`)
- https://github.com/open5gs/open5gs/issues/4411 (`exploit`, `issue-tracking`)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L/E:P/RL:X/RC:R
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Exploit Code Maturity (E): Proof-of-Concept (P)
- Remediation Level (RL): Not Defined (X)
- Report Confidence (RC): Reasonable (R)

Affected packages
- `open5gs` (2.7.7@nixos-25.11, 2.7.7@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516457
