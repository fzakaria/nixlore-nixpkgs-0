From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nschloe meshio VTK Reader _vtk_42.py memory allocation
Date: Thu, 29 Oct 2026 14:21:56 +0000
Message-ID: <580529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580529
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3212)

## [CVE-2026-118589](https://tracker.security.nixos.org/suggestions/by-id/63055) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118589))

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

**nschloe meshio VTK Reader _vtk_42.py memory allocation**
A weakness has been identified in nschloe meshio up to 5.3.5. Impacted is an unknown function of the file meshio/_vtk_42.py of the component VTK Reader. Executing a manipulation of the argument DIMENSIONS can lead to uncontrolled memory allocation. The attack can be executed remotely. The project was informed of the problem early through an issue report but has not responded yet.

### References

- [VDB-428027 | nschloe meshio VTK Reader _vtk_42.py memory allocation](https://vuldb.com/vuln/428027) (`vdb-entry`, `technical-description`)
- [VDB-428027 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/428027/cti) (`permissions-required`, `signature`)
- [CVE-2026-118589 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-118589) (`third-party-advisory`)
- [Submit #1026207 | nschloe meshio 5.3.5 Uncontrolled Memory Allocation](https://vuldb.com/submit/1026207) (`third-party-advisory`)
- https://github.com/nschloe/meshio/issues/1576 (`issue-tracking`)
- https://github.com/nschloe/meshio/ (`product`)

## Affected packages

- `python313Packages.meshio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.meshio+in%3Atitle+-%3E+in%3Atitle))
  - 5.3.5@master
  - 5.3.5@release-26.05
- `python314Packages.meshio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.meshio+in%3Atitle+-%3E+in%3Atitle))
  - 5.3.5@master
  - 5.3.5@release-26.05

## Affected package maintainers

@wd15

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580529
