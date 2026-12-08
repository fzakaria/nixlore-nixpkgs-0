From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Copier 8.0.0 before 9.17.2 Arbitrary File Read via Symlinked Jinja Include
Date: Tue, 08 Dec 2026 16:03:52 +0000
Message-ID: <599446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599446
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3914)

## [CVE-2026-145570](https://tracker.security.nixos.org/suggestions/by-id/86150) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145570))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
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
- Modified Attack Vector (MAV): Local (L)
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

**Copier 8.0.0 before 9.17.2 Arbitrary File Read via Symlinked Jinja Include**
Copier 8.0.0 before 9.17.2 contains an arbitrary file read vulnerability that allows malicious templates to read files outside the template root via symlinks followed by the Jinja FileSystemLoader. Attackers can ship a symlink, enable _preserve_symlinks, and reference it with an include tag to render credentials or SSH keys into generated projects without --trust.

### References

- [copier v9.17.2 Release Notes](https://github.com/copier-org/copier/releases/tag/v9.17.2) (`release-notes`)
- https://github.com/copier-org/copier/blob/v9.17.1/copier/_main.py#L698-L705 (`technical-description`)
- [GitHub Security Advisory (GHSA-rg63-g45r-jc58)](https://github.com/copier-org/copier/security/advisories/GHSA-rg63-g45r-jc58) (`vendor-advisory`)
- https://github.com/copier-org/copier/commit/1ae1a9461e80662a4a11b62f423d56590dfb93f6 (`patch`)
- [VulnCheck Advisory: Copier 8.0.0 before 9.17.2 Arbitrary File Read via Symlinked Jinja Include](https://www.vulncheck.com/advisories/copier-8.0.0-before-9.17.2-arbitrary-file-read-via-symlinked-jinja-include) (`third-party-advisory`)

## Affected packages

- `copier` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+copier+in%3Atitle))
  - 9.17.1@master
  - 9.15.1@release-26.05
  - 9.17.1@release-26.11
- `python313Packages.copier` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.copier+in%3Atitle))
  - 9.17.1@master
  - 9.15.1@release-26.05
  - 9.17.1@release-26.11

## Affected package maintainers

@savtrip, @greg-hellings

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599446
