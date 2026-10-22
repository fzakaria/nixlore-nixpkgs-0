From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wiki-go: security issues < 1.9.2
Date: Thu, 22 Oct 2026 11:35:36 +0000
Message-ID: <577298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577298
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3112)

## [CVE-2026-114375](https://tracker.security.nixos.org/suggestions/by-id/59525) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114375))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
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

**leomoon-studios wiki-go Files Rename API files.go RenameFileHandler path traversal**
A security flaw has been discovered in leomoon-studios wiki-go up to 1.9.1. Affected is the function RenameFileHandler of the file internal/handlers/files.go of the component Files Rename API. Performing a manipulation of the argument currentPath/newName results in path traversal. The attack can be initiated remotely. The exploit has been released to the public and may be used for attacks. Upgrading to version 1.9.2 is able to address this issue. The patch is named 81cd12e248314a52605f0f39718c8a76272eac29. It is recommended to upgrade the affected component.

### References

- [VDB-424732 | leomoon-studios wiki-go Files Rename API files.go RenameFileHandler path traversal](https://vuldb.com/vuln/424732) (`technical-description`, `vdb-entry`)
- [VDB-424732 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/424732/cti) (`permissions-required`, `signature`)
- [CVE-2026-114375 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-114375) (`third-party-advisory`)
- [Submit #1019389 | leomoon-studios wiki-go <= 1.9.1 Path Traversal](https://vuldb.com/submit/1019389) (`third-party-advisory`)
- https://github.com/leomoon-studios/wiki-go/security/advisories/GHSA-xg75-vx57-m5mx (`exploit`)
- https://github.com/leomoon-studios/wiki-go/commit/81cd12e248314a52605f0f39718c8a76272eac29 (`patch`)
- https://github.com/leomoon-studios/wiki-go/releases/tag/v1.9.2 (`patch`)
- https://github.com/leomoon-studios/wiki-go/ (`product`)

### Additional comment
```
Needs something for stable
```
## [CVE-2026-114374](https://tracker.security.nixos.org/suggestions/by-id/59533) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114374))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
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

**leomoon-studios wiki-go fetch-metadata Endpoint metadata_api.go server-side request forgery**
A vulnerability was identified in leomoon-studios wiki-go up to 1.9.1. This impacts an unknown function of the file internal/handlers/metadata_api.go of the component fetch-metadata Endpoint. Such manipulation leads to server-side request forgery. It is possible to launch the attack remotely. The exploit is publicly available and might be used. Upgrading to version 1.9.2 will fix this issue. The name of the patch is 25498ebf5c012b870967e38eec2a1e5133fa1a83. Upgrading the affected component is recommended.

### References

- [VDB-424731 | leomoon-studios wiki-go fetch-metadata Endpoint metadata_api.go server-side request forgery](https://vuldb.com/vuln/424731) (`vdb-entry`)
- [VDB-424731 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/424731/cti) (`permissions-required`, `signature`)
- [CVE-2026-114374 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-114374) (`third-party-advisory`)
- [Submit #1019388 | leomoon-studios wiki-go <= 1.9.1 Server-Side Request Forgery](https://vuldb.com/submit/1019388) (`third-party-advisory`)
- https://github.com/leomoon-studios/wiki-go/security/advisories/GHSA-7q4p-98g4-pwp7 (`exploit`)
- https://github.com/leomoon-studios/wiki-go/commit/25498ebf5c012b870967e38eec2a1e5133fa1a83 (`patch`)
- https://github.com/leomoon-studios/wiki-go/releases/tag/v1.9.2 (`patch`)
- https://github.com/leomoon-studios/wiki-go/ (`product`)

## [CVE-2026-114377](https://tracker.security.nixos.org/suggestions/by-id/59748) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114377))

**2.0 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:N/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): High (H)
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

**leomoon-studios wiki-go Comment Deletion comments.go DeleteComment path traversal**
A security vulnerability has been detected in leomoon-studios wiki-go up to 1.9.1. Affected by this issue is the function DeleteComment of the file internal/comments/comments.go of the component Comment Deletion Handler. The manipulation of the argument documentPath leads to path traversal. The attack may be initiated remotely. The exploit has been disclosed publicly and may be used. Upgrading to version 1.9.2 can resolve this issue. The identifier of the patch is 224ef2a11facddef6b3a3c1f0a69156d1e574a33. It is advisable to upgrade the affected component.

### References

- [VDB-424734 | leomoon-studios wiki-go Comment Deletion comments.go DeleteComment path traversal](https://vuldb.com/vuln/424734) (`technical-description`, `vdb-entry`)
- [VDB-424734 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/424734/cti) (`permissions-required`, `signature`)
- [CVE-2026-114377 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-114377) (`third-party-advisory`)
- [Submit #1019399 | leomoon-studios wiki-go <= 1.9.1 Path Traversal](https://vuldb.com/submit/1019399) (`third-party-advisory`)
- https://github.com/leomoon-studios/wiki-go/security/advisories/GHSA-g86r-58wp-4v86 (`exploit`)
- https://github.com/leomoon-studios/wiki-go/commit/224ef2a11facddef6b3a3c1f0a69156d1e574a33 (`patch`)
- https://github.com/leomoon-studios/wiki-go/releases/tag/v1.9.2 (`patch`)
- https://github.com/leomoon-studios/wiki-go/ (`product`)

### Additional comment
```
Needs something for stable
```
## [CVE-2026-114376](https://tracker.security.nixos.org/suggestions/by-id/59507) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114376))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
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

**leomoon-studios wiki-go API editor.go SourceHandler path traversal**
A weakness has been identified in leomoon-studios wiki-go up to 1.9.1. Affected by this vulnerability is the function SaveHandler/SourceHandler of the file internal/handlers/editor.go of the component API. Executing a manipulation can lead to path traversal. The attack can be launched remotely. The exploit has been made available to the public and could be used for attacks. Upgrading to version 1.9.2 addresses this issue. This patch is called 94f7e73ef8df7c58091d72d77a5e26e9fdad98b8. Upgrading the affected component is advised.

### References

- [VDB-424733 | leomoon-studios wiki-go API editor.go SourceHandler path traversal](https://vuldb.com/vuln/424733) (`technical-description`, `vdb-entry`)
- [VDB-424733 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/424733/cti) (`permissions-required`, `signature`)
- [CVE-2026-114376 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-114376) (`third-party-advisory`)
- [Submit #1019390 | leomoon-studios wiki-go <= 1.9.1 Path Traversal](https://vuldb.com/submit/1019390) (`third-party-advisory`)
- https://github.com/leomoon-studios/wiki-go/security/advisories/GHSA-wv68-7fq9-834c (`exploit`)
- https://github.com/leomoon-studios/wiki-go/commit/94f7e73ef8df7c58091d72d77a5e26e9fdad98b8 (`patch`)
- https://github.com/leomoon-studios/wiki-go/releases/tag/v1.9.2 (`patch`)
- https://github.com/leomoon-studios/wiki-go/ (`product`)

## Affected packages

- `wiki-go` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wiki-go+in%3Atitle+-%3E+in%3Atitle))
  - 1.9.2@master
  - 1.8.9@release-26.05

## Affected package maintainers

@paepckehh

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577298
