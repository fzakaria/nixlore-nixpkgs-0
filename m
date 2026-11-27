From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tornado before 6.6.1 NTFS Alternate Data Stream Disclosure via StaticFileHandler
Date: Fri, 27 Nov 2026 13:49:16 +0000
Message-ID: <594110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594110
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3647)

## [CVE-2026-137540](https://tracker.security.nixos.org/suggestions/by-id/79868) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-137540))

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

**Tornado before 6.6.1 NTFS Alternate Data Stream Disclosure via StaticFileHandler**
Tornado before 6.6.1 contains an information disclosure vulnerability in StaticFileHandler on Windows that allows unauthenticated attackers to read NTFS Alternate Data Streams by appending :streamname to URL paths. Attackers can request stream paths that pass the get_absolute_path and _check_in_root prefix checks to read hidden stream content, such as stored secrets or Zone.Identifier source data.

### References

- [GitHub Security Advisory (GHSA-p3r8-9mfh-25p7)](https://github.com/tornadoweb/tornado/security/advisories/GHSA-p3r8-9mfh-25p7) (`vendor-advisory`)
- [VulnCheck Advisory: Tornado before 6.6.1 NTFS Alternate Data Stream Disclosure via StaticFileHandler](https://www.vulncheck.com/advisories/tornado-before-6.6.1-ntfs-alternate-data-stream-disclosure-via-staticfilehandler) (`third-party-advisory`)

## Affected packages

- `python313Packages.tornado` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.tornado+in%3Atitle))
  - 6.5.8@master
  - 6.5.7@release-26.05
  - 6.5.8@release-26.11
- `python314Packages.tornado` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.tornado+in%3Atitle))
  - 6.5.8@master
  - 6.5.7@release-26.05
  - 6.5.8@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594110
