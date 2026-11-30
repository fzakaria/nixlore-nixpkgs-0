From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OSGeo libgeotiff Copy Loop geotifcp.c cpStripToTile buffer overflow
Date: Mon, 30 Nov 2026 12:53:58 +0000
Message-ID: <595552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595552
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3729)

## [CVE-2026-138214](https://tracker.security.nixos.org/suggestions/by-id/80659) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-138214))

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

**OSGeo libgeotiff Copy Loop geotifcp.c cpStripToTile buffer overflow**
A security vulnerability has been detected in OSGeo libgeotiff up to 1.7.4. Affected by this vulnerability is the function cpStripToTile of the file bin/geotifcp.c of the component Copy Loop Handler. Such manipulation of the argument tile width/length/StripOffsets/StripByteCounts leads to buffer overflow. The attack can be launched remotely. The exploit has been disclosed publicly and may be used. The project was informed of the problem early through an issue report but has not responded yet.

### References

- [VDB-445083 | OSGeo libgeotiff Copy Loop geotifcp.c cpStripToTile buffer overflow](https://vuldb.com/vuln/445083) (`technical-description`, `vdb-entry`)
- [VDB-445083 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/445083/cti) (`signature`, `permissions-required`)
- [CVE-2026-138214 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-138214) (`third-party-advisory`)
- [Submit #1071167 | OSGeo libgeotiff master commit 75cfca539667c6483e796b24b78ecef72e311a1a (commit date 2026-08-11) Heap-based Buffer Overflow](https://vuldb.com/submit/1071167) (`third-party-advisory`)
- https://github.com/OSGeo/libgeotiff/issues/149 (`issue-tracking`)
- https://github.com/user-attachments/files/34296977/poc.zip (`exploit`)
- https://github.com/OSGeo/libgeotiff/ (`product`)

## Affected packages

- `libgeotiff` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libgeotiff+in%3Atitle))
  - 1.7.4@master
  - 1.7.4@release-26.05
  - 1.7.4@release-26.11

## Affected package maintainers

@autra, @willcohen, @sikmir, @nialov, @l0b0, @nh2, @imincik

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595552
