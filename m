From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coleifer peewee File Import pwiz.py _print_table code injection
Date: Fri, 27 Nov 2026 13:58:44 +0000
Message-ID: <594151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594151
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3687)

## [CVE-2026-136721](https://tracker.security.nixos.org/suggestions/by-id/79499) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-136721))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**coleifer peewee File Import pwiz.py _print_table code injection**
A vulnerability was determined in coleifer peewee up to 4.5.3. This affects the function _print_table of the file pwiz.py of the component File Import Handler. This manipulation causes code injection. Remote exploitation of the attack is possible. The exploit has been publicly disclosed and may be utilized. The reported GitHub issue was closed with the reason "completed". However, it was not possible to determine the PR or commit which could have fixed this issue.

### References

- [VDB-443666 | coleifer peewee File Import pwiz.py _print_table code injection](https://vuldb.com/vuln/443666) (`vdb-entry`, `technical-description`)
- [VDB-443666 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/443666/cti) (`permissions-required`, `signature`)
- [CVE-2026-136721 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-136721) (`third-party-advisory`)
- [Submit #1058804 | coleifer peewee 4.5.2 Code Execution](https://vuldb.com/submit/1058804) (`third-party-advisory`)
- https://github.com/coleifer/peewee/issues/3090 (`issue-tracking`, `exploit`)
- https://github.com/coleifer/peewee/ (`product`)

## Affected packages

- `python313Packages.peewee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.peewee+in%3Atitle))
  - 4.4.0@master
  - 3.19.0@release-26.05
  - 4.4.0@release-26.11
- `python314Packages.peewee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.peewee+in%3Atitle))
  - 4.4.0@master
  - 3.19.0@release-26.05
  - 4.4.0@release-26.11
- `python313Packages.peewee_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.peewee_3+in%3Atitle))
  - 3.19.0@master
  - 3.19.0@release-26.11
- `python314Packages.peewee_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.peewee_3+in%3Atitle))
  - 3.19.0@master
  - 3.19.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594151
