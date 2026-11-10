From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nushell Data Conversion ser.rs escape_bytes control sequence
Date: Tue, 10 Nov 2026 14:18:08 +0000
Message-ID: <586115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586115
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3420)

## [CVE-2026-124992](https://tracker.security.nixos.org/suggestions/by-id/68517) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-124992))

**1.9 LOW** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**nushell Data Conversion ser.rs escape_bytes control sequence**
A vulnerability was identified in nushell up to 0.116.1. Impacted is the function escape_bytes of the file crates/nu-json/src/ser.rs of the component Data Conversion Handler. The manipulation leads to improper neutralization of escape, meta, or control sequences. The attack must be carried out locally. The pull request to fix this issue awaits acceptance.

### References

- [VDB-433164 | nushell Data Conversion ser.rs escape_bytes control sequence](https://vuldb.com/vuln/433164) (`vdb-entry`, `technical-description`)
- [VDB-433164 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/433164/cti) (`permissions-required`, `signature`)
- [CVE-2026-124992 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-124992) (`third-party-advisory`)
- [Submit #1040563 | https://github.com/nushell/ nushell 0.114.1 Improper Encoding or Escaping of Output](https://vuldb.com/submit/1040563) (`third-party-advisory`)
- https://github.com/nushell/nushell/issues/19197 (`issue-tracking`)
- https://github.com/nushell/nushell/pull/19443 (`patch`, `issue-tracking`)
- https://github.com/nushell/nushell/ (`product`)

## Affected packages

- `nushell` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nushell+in%3Atitle))
  - 0.116.1@master
  - 0.112.2@release-26.05

## Affected package maintainers

@ryan4yin, @JohnTitor, @JoaquinTrinanes, @koffydrop

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586115
