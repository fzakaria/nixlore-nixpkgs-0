From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?apko_versions_through_1.4.5_generate_the_APK_package_inventory_?= =?utf-8?q?in_=E2=80=A6?=
Date: Tue, 08 Dec 2026 15:57:30 +0000
Message-ID: <599415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599415
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3892)

## [CVE-2026-145144](https://tracker.security.nixos.org/suggestions/by-id/85667) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145144))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:H/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): High (H)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): High (H)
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

**apko versions through 1.4.5 generate the APK package inventory in …**
apko versions through 1.4.5 generate the APK package inventory in image SPDX software bills of materials (SBOMs) from documents embedded in installed packages. apko fails to verify that each document belongs to and accurately identifies the package that supplied it, and silently omits packages whose documents are missing or invalid. If a build includes a crafted APK, the resulting SBOM can omit packages, report false package identities or versions, or replace a genuine package record. Vulnerability scanners, policy engines, and license reports that rely on the SBOM can therefore produce incorrect results, even when an attestation over the SBOM verifies successfully. The image’s installed APK database still records the actual packages. This issue is fixed in apko 1.4.6.

### References

- https://github.com/chainguard-dev/apko/security/advisories/GHSA-45cw-mp53-rrv6

## Affected packages

- `apko` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apko+in%3Atitle))
  - 1.2.37@master
  - 1.2.4@release-26.05
  - 1.2.37@release-26.11

## Affected package maintainers

@developer-guy, @06kellyjac

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599415
