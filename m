From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docling-core 2.5.0 before 2.103.0 Local File Disclosure via Plain Path ImageRef
Date: Thu, 22 Oct 2026 11:38:33 +0000
Message-ID: <577310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577310
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3123)

## [CVE-2026-112310](https://tracker.security.nixos.org/suggestions/by-id/57209) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-112310))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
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
- Modified User Interaction (MUI): Passive (P)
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

**docling-core 2.5.0 before 2.103.0 Local File Disclosure via Plain Path ImageRef**
docling-core 2.5.0 before 2.103.0 contains a local file disclosure vulnerability that allows attackers to read local images by supplying plain filesystem paths in ImageRef URIs, bypassing the allow_image_file_uri gate. Attackers can submit crafted DoclingDocument JSON or YAML that, when exported with ImageRefMode.EMBEDDED or rendered to HTML, embeds readable local image files as base64 and reveals path existence.

### References

- [GitHub Security Advisory (GHSA-jx5c-6gmw-72m3)](https://github.com/docling-project/docling-core/security/advisories/GHSA-jx5c-6gmw-72m3) (`vendor-advisory`)
- https://github.com/docling-project/docling-core/commit/f952fc5d4c68fb673043c7c9f9c4390052959517 (`patch`)
- [docling-core v2.103.0 Release Notes](https://github.com/docling-project/docling-core/releases/tag/v2.103.0) (`release-notes`)
- https://github.com/docling-project/docling-core/pull/900 (`issue-tracking`, `patch`)
- https://github.com/docling-project/docling-core/blob/v2.102.0/docling_core/types/doc/common/reference.py (`technical-description`)
- https://github.com/docling-project/docling-core/blob/v2.102.0/docling_core/types/doc/document.py (`technical-description`)
- [VulnCheck Advisory: docling-core through 2.102.0 Local File Disclosure via Plain Path ImageRef](https://www.vulncheck.com/advisories/docling-core-through-2.102.0-local-file-disclosure-via-plain-path-imageref) (`third-party-advisory`)

## Affected packages

- `python313Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.90.0@master
  - 2.50.1@release-25.11
  - 2.73.0@release-26.05
- `python314Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.90.0@master
  - 2.73.0@release-26.05
- `pkgsRocm.python3Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.90.0@master
  - 2.50.1@release-25.11
  - 2.73.0@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577310
