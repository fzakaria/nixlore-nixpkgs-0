From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bacnet-stack through 1.7.0 Broadcast Injection via BBMD Distribute-Broadcast-To-Network
Date: Tue, 08 Dec 2026 14:15:04 +0000
Message-ID: <599330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599330
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3848)

## [CVE-2026-144204](https://tracker.security.nixos.org/suggestions/by-id/84528) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144204))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**bacnet-stack through 1.7.0 Broadcast Injection via BBMD Distribute-Broadcast-To-Network**
bacnet-stack through 1.7.0 contains a missing authorization vulnerability in bvlc_bbmd_enabled_handler that allows unauthenticated attackers to inject broadcasts by sending Distribute-Broadcast-To-Network messages without Foreign Device Table registration. Attackers can send a single UDP datagram to port 47808 to amplify Forwarded-NPDUs to local subnets, BDT peers, and foreign devices, and trigger local execution of broadcast confirmed requests.

### References

- https://github.com/bacnet-stack/bacnet-stack/pull/1669 (`patch`, `issue-tracking`)
- https://github.com/bacnet-stack/bacnet-stack/commit/871a10d7db2a500da8906fe31b13cdd277836ed3 (`patch`)
- https://github.com/bacnet-stack/bacnet-stack/blob/bacnet-stack-1.7.0/src/bacnet/basic/bbmd/h_bbmd.c#L1070-L1094 (`technical-description`)
- [VulnCheck Advisory: bacnet-stack through 1.7.0 Broadcast Injection via BBMD Distribute-Broadcast-To-Network](https://www.vulncheck.com/advisories/bacnet-stack-through-1.7.0-broadcast-injection-via-bbmd-distribute-broadcast-to-network) (`third-party-advisory`)

## Affected packages

- `bacnet-stack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bacnet-stack+in%3Atitle))
  - 1.5.0@master
  - 1.3.5@release-26.05
  - 1.5.0@release-26.11

## Affected package maintainers

@WhittlesJr

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599330
