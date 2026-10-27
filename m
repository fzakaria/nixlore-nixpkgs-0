From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Asterisk: LDAP Filter Injection in res_config_ldap via SIP Username (Unauthenticated Information Disclosure)
Date: Tue, 27 Oct 2026 16:38:37 +0000
Message-ID: <579709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579709
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3197)

## [CVE-2026-57193](https://tracker.security.nixos.org/suggestions/by-id/61873) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-57193))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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
- Exploit Maturity (E): Not Defined (X)

**Asterisk: LDAP Filter Injection in res_config_ldap via SIP Username (Unauthenticated Information Disclosure)**
Asterisk is an open source private branch exchange and telephony toolkit. Prior to Asterisk 20.20.1, 21.12.3, 22.10.1, 23.4.1 and Certified Asterisk 20.7-cert11, 22.8-cert3, the LDAP realtime driver `res_config_ldap` may permit `LDAP filter injection` through a `SIP username`, allowing an unauthenticated attacker to make arbitrary LDAP queries using carefully crafted SIP packets and disclose information. The `res_config_ldap` module must be loaded and configured to access an LDAP server, which is not the default. This issue is fixed in Asterisk 20.20.1, 21.12.3, 22.10.1, 23.4.1 and Certified Asterisk 20.7-cert11, 22.8-cert3.

### References

- [https://github.com/asterisk/asterisk/security/advisories/GHSA-r6c2-hwc2-j4mp](https://github.com/asterisk/asterisk/security/advisories/GHSA-r6c2-hwc2-j4mp) (`x_refsource_CONFIRM`)
- [https://github.com/asterisk/asterisk/commit/04aa482212e43b292817444eb4de35499f4b1568](https://github.com/asterisk/asterisk/commit/04aa482212e43b292817444eb4de35499f4b1568) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/commit/14968f2f440ea0dd983caa4f477237a5224904dd](https://github.com/asterisk/asterisk/commit/14968f2f440ea0dd983caa4f477237a5224904dd) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/commit/23c01b6d359c5d85da725beea89e394a6c031c5d](https://github.com/asterisk/asterisk/commit/23c01b6d359c5d85da725beea89e394a6c031c5d) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/commit/7e1ae09594a101950398cc6aff2dd2e5ab314884](https://github.com/asterisk/asterisk/commit/7e1ae09594a101950398cc6aff2dd2e5ab314884) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/commit/8170a6bfa75994e7617a8b9d7fe7a7140b70cbe2](https://github.com/asterisk/asterisk/commit/8170a6bfa75994e7617a8b9d7fe7a7140b70cbe2) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/commit/dd0c768d9e9678e4cb1ed95689a254a61452239b](https://github.com/asterisk/asterisk/commit/dd0c768d9e9678e4cb1ed95689a254a61452239b) (`x_refsource_MISC`)
- [https://github.com/asterisk/asterisk/commit/ef280572a034cac3994075298facb1999778ee0d](https://github.com/asterisk/asterisk/commit/ef280572a034cac3994075298facb1999778ee0d) (`x_refsource_MISC`)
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
- `asterisk-stable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+asterisk-stable+in%3Atitle+-%3E+in%3Atitle))
  - 20.21.0@master
  - 20.18.2@release-26.05

## Affected package maintainers

@auntieNeo, @yorickvP, @DerTim1

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579709
