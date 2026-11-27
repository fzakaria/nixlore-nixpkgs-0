From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: assimp: security issues < 6.0.6
Date: Fri, 27 Nov 2026 13:55:17 +0000
Message-ID: <594132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594132
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3669)

## [CVE-2026-137092](https://tracker.security.nixos.org/suggestions/by-id/79241) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-137092))

**7.3 HIGH** | CVSS:4.0/AV:L/AC:H/AT:P/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**Assimp before 6.0.6 Out-of-Bounds Write via MD5 Importer MakeDataUnique**
Assimp before 6.0.6 contains an out-of-bounds write vulnerability in MD5Importer::MakeDataUnique() that allows attackers to corrupt heap memory by supplying unvalidated face indices. Attackers can craft an .md5mesh file with out-of-range face vertex indices or unfilled faces to set bits past the abHad allocation, read vertex data out of bounds, or crash the application.

### References

- https://github.com/assimp/assimp/pull/6701 (`patch`, `issue-tracking`)
- https://github.com/assimp/assimp/commit/e04b60f61522e1d5594ef25addcfae7cb156f085 (`patch`)
- https://github.com/assimp/assimp/commit/bf9dabb617c46e5133dac65cca6bff177917afcb (`patch`)
- [assimp v6.0.6 Release Notes](https://github.com/assimp/assimp/releases/tag/v6.0.6) (`release-notes`)
- https://github.com/assimp/assimp/blob/v6.0.5/code/AssetLib/MD5/MD5Loader.cpp#L200-L230 (`technical-description`)
- [VulnCheck Advisory: Assimp before 6.0.6 Out-of-Bounds Write via MD5 Importer MakeDataUnique](https://www.vulncheck.com/advisories/assimp-before-6.0.6-out-of-bounds-write-via-md5-importer-makedataunique) (`third-party-advisory`)

## [CVE-2026-137093](https://tracker.security.nixos.org/suggestions/by-id/79396) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-137093))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**Assimp before 6.0.6 Out-of-Bounds Write via MD5 Importer LoadMD5MeshFile**
Assimp before 6.0.6 contains an out-of-bounds write vulnerability in MD5Importer::LoadMD5MeshFile() that allows attackers to corrupt heap memory via unvalidated weight ranges and bone indices. Attackers can supply a crafted .md5mesh file with out-of-range mBone values to increment heap words past the piCount allocation, causing memory corruption, out-of-bounds reads, or crashes.

### References

- https://github.com/assimp/assimp/pull/6700 (`issue-tracking`, `patch`)
- https://github.com/assimp/assimp/pull/6685 (`issue-tracking`, `patch`)
- https://github.com/assimp/assimp/commit/49fa5d051ed274ea0e51efee0514cde0dacf75db (`patch`)
- https://github.com/assimp/assimp/commit/7555cc90df828f391d9f58aed1f46a065a02ca2c (`patch`)
- [assimp v6.0.6 Release Notes](https://github.com/assimp/assimp/releases/tag/v6.0.6) (`release-notes`)
- https://github.com/assimp/assimp/blob/v6.0.5/code/AssetLib/MD5/MD5Loader.cpp#L413-L425 (`technical-description`)
- [VulnCheck Advisory: Assimp before 6.0.6 Out-of-Bounds Write via MD5 Importer LoadMD5MeshFile](https://www.vulncheck.com/advisories/assimp-before-6.0.6-out-of-bounds-write-via-md5-importer-loadmd5meshfile) (`third-party-advisory`)

## Affected packages

- `assimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+assimp+in%3Atitle))
  - 6.0.5@master
  - 6.0.5@release-26.05
  - 6.0.5@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594132
