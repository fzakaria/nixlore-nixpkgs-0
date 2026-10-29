From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Asterisk: Possible RED T.140 Generation Accumulation OOB Write
Date: Thu, 29 Oct 2026 09:54:07 +0000
Message-ID: <580442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580442
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3201)

## [CVE-2026-57189](https://tracker.security.nixos.org/suggestions/by-id/62547) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-57189))

**2.3 LOW** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**Asterisk: Possible RED T.140 Generation Accumulation OOB Write**
Asterisk is an open source private branch exchange and telephony toolkit. In affected deployments, an authenticated attacker may cause a `T.140 RED` out-of-bounds write during `generation accumulation` using carefully crafted packets, potentially allowing remote code execution or causing Asterisk to crash. The `chan_sip` channel driver must be installed and configured, and its `textsupport` option must be enabled; `textsupport` defaults to no. `The chan_sip driver was deprecated in Asterisk 20 and completely removed in all later versions.` Repository comparisons verify patch containment in Asterisk 20.20.1, 21.12.3, 22.10.1 and 23.4.1, and Certified Asterisk 20.7-cert11 and 22.8-cert3. The affected release-track scope remains unresolved: structured metadata includes later release tracks even though the advisory says the required `chan_sip` driver was removed there.

### References

- [https://github.com/asterisk/asterisk/security/advisories/GHSA-j2mm-57pq-jh94](https://github.com/asterisk/asterisk/security/advisories/GHSA-j2mm-57pq-jh94) (`x_refsource_CONFIRM`)
- [https://github.com/asterisk/asterisk/commit/0601c33d4edf8c8f221de91cead59460fb1e7180](https://github.com/asterisk/asterisk/commit/0601c33d4edf8c8f221de91cead59460fb1e7180) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/commit/111487298a954a029daae941eac423f0609b1261](https://github.com/asterisk/asterisk/commit/111487298a954a029daae941eac423f0609b1261) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/commit/536218a86b797996e8e8844deacc8207de373701](https://github.com/asterisk/asterisk/commit/536218a86b797996e8e8844deacc8207de373701) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/commit/a89b61d7c756f816c7fa5327ead9e889f1531202](https://github.com/asterisk/asterisk/commit/a89b61d7c756f816c7fa5327ead9e889f1531202) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/commit/eaa108c68a32c080d7a168ef1d8bf784d5d830f4](https://github.com/asterisk/asterisk/commit/eaa108c68a32c080d7a168ef1d8bf784d5d830f4) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/commit/eef894282be203cb9e6d8e9692e9c360a0b569b4](https://github.com/asterisk/asterisk/commit/eef894282be203cb9e6d8e9692e9c360a0b569b4) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/commit/fde69a1f3ff17f507a1578ae27b528f43ceb5efd](https://github.com/asterisk/asterisk/commit/fde69a1f3ff17f507a1578ae27b528f43ceb5efd) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/releases/tag/20.20.1](https://github.com/asterisk/asterisk/releases/tag/20.20.1) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/releases/tag/21.12.3](https://github.com/asterisk/asterisk/releases/tag/21.12.3) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/releases/tag/22.10.1](https://github.com/asterisk/asterisk/releases/tag/22.10.1) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/releases/tag/23.4.1](https://github.com/asterisk/asterisk/releases/tag/23.4.1) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/releases/tag/certified-20.7-cert11](https://github.com/asterisk/asterisk/releases/tag/certified-20.7-cert11) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/releases/tag/certified-22.8-cert3](https://github.com/asterisk/asterisk/releases/tag/certified-22.8-cert3) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/tree/24.0.0-pre1](https://github.com/asterisk/asterisk/tree/24.0.0-pre1) (`x_refsource_MISC`)

## Affected packages

- `asterisk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk+in%3Atitle+-%3E+in%3Atitle))
  - 22.11.0@master
  - 22.8.2@release-26.05
- `asterisk_20` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk_20+in%3Atitle+-%3E+in%3Atitle))
  - 20.21.0@master
  - 20.18.2@release-26.05
- `asterisk_22` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk_22+in%3Atitle+-%3E+in%3Atitle))
  - 22.11.0@master
  - 22.8.2@release-26.05
- `asterisk_23` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk_23+in%3Atitle+-%3E+in%3Atitle))
  - 23.5.0@master
  - 23.2.2@release-26.05
- `asterisk-lts` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk-lts+in%3Atitle+-%3E+in%3Atitle))
  - 22.11.0@master
  - 22.8.2@release-26.05
- `asterisk-ldap` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk-ldap+in%3Atitle+-%3E+in%3Atitle))
  - 22.11.0@master
  - 22.8.2@release-26.05
- `asterisk-stable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk-stable+in%3Atitle+-%3E+in%3Atitle))
  - 20.21.0@master
  - 20.18.2@release-26.05

## Affected package maintainers

@auntieNeo, @yorickvP, @DerTim1

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580442
