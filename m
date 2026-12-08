From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jupyter nbconvert 7.17.1 through 7.17.2 Arbitrary File Read via embed_images Symlink Bypass
Date: Tue, 08 Dec 2026 16:05:29 +0000
Message-ID: <599457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599457
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3925)

## [CVE-2026-145830](https://tracker.security.nixos.org/suggestions/by-id/86477) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145830))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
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
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Jupyter nbconvert 7.17.1 through 7.17.2 Arbitrary File Read via embed_images Symlink Bypass**
Jupyter nbconvert 7.17.1 through 7.17.2 contains a path traversal vulnerability that allows attackers to read files by bypassing the IPythonRenderer._src_to_base64 containment check with symbolic links. Attackers can supply a notebook directory containing a symlinked image so HTMLExporter with embed_images base64-embeds files readable by the converting user into generated HTML.

### References

- [GitHub Security Advisory (GHSA-7jqv-fw35-gmx9)](https://github.com/jupyter/nbconvert/security/advisories/GHSA-7jqv-fw35-gmx9) (`related`, `vendor-advisory`)
- https://github.com/jupyter/nbconvert/blob/v7.17.2/nbconvert/filters/markdown_mistune.py#L433-L449 (`technical-description`)
- [VulnCheck Advisory: Jupyter nbconvert 7.17.1 through 7.17.2 Arbitrary File Read via embed_images Symlink Bypass](https://www.vulncheck.com/advisories/jupyter-nbconvert-7.17.1-through-7.17.2-arbitrary-file-read-via-embed-images-symlink-bypass) (`third-party-advisory`)

## Affected packages

- `python313Packages.nbconvert` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.nbconvert+in%3Atitle))
  - 7.17.1@master
  - 7.17.1@release-26.05
  - 7.17.1@release-26.11
- `python314Packages.nbconvert` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.nbconvert+in%3Atitle))
  - 7.17.1@master
  - 7.17.1@release-26.05
  - 7.17.1@release-26.11

## Affected package maintainers

@GaetanLepage, @natsukium, @haansn08, @thomasjm

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599457
