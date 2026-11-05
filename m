From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nipy nibabel Header volumeutils.py array_from_file memory allocation
Date: Thu, 05 Nov 2026 18:38:35 +0000
Message-ID: <583728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583728
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3353)

## [CVE-2026-118590](https://tracker.security.nixos.org/suggestions/by-id/66297) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118590))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:X
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): Not Defined (X)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**nipy nibabel Header volumeutils.py array_from_file memory allocation**
A security vulnerability has been detected in nipy nibabel up to 5.4.2. The affected element is the function array_from_file of the file nibabel/volumeutils.py of the component Header Handler. The manipulation leads to uncontrolled memory allocation. The attack is possible to be carried out remotely. The pull request to fix this issue awaits acceptance.

### References

- [VDB-428028 | nipy nibabel Header volumeutils.py array_from_file memory allocation](https://vuldb.com/vuln/428028) (`vdb-entry`, `technical-description`)
- [VDB-428028 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/428028/cti) (`signature`, `permissions-required`)
- [CVE-2026-118590 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-118590) (`third-party-advisory`)
- [Submit #1026208 | nipy nibabel 5.4.2 Uncontrolled Memory Allocation](https://vuldb.com/submit/1026208) (`third-party-advisory`)
- https://github.com/nipy/nibabel/issues/1566 (`issue-tracking`)
- https://github.com/nipy/nibabel/pull/1587 (`patch`, `issue-tracking`)
- https://github.com/nipy/nibabel/ (`product`)

## Affected packages

- `python313Packages.nibabel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.nibabel+in%3Atitle))
  - 5.4.2@master
  - 5.3.3@release-26.05
- `python314Packages.nibabel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.nibabel+in%3Atitle))
  - 5.4.2@master
  - 5.3.3@release-26.05

## Affected package maintainers

@ashgillman

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583728
