From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CCExtractor lib_ccx avc_functions.c sei_message null pointer dereference
Date: Tue, 01 Dec 2026 20:07:30 +0000
Message-ID: <596235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596235
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3732)

## [CVE-2026-138212](https://tracker.security.nixos.org/suggestions/by-id/80638) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-138212))

**0.9 LOW** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:P/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Passive (P)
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

**CCExtractor lib_ccx avc_functions.c sei_message null pointer dereference**
A security flaw has been discovered in CCExtractor up to 0.96.6. This impacts the function sei_message of the file src/lib_ccx/avc_functions.c of the component lib_ccx. The manipulation results in null pointer dereference. Attacking locally is a requirement. The exploit has been released to the public and may be used for attacks. The patch is identified as 6c3fe675b603515b3b3003aaa491cc0570429961. Applying a patch is advised to resolve this issue.

### References

- [VDB-445081 | CCExtractor lib_ccx avc_functions.c sei_message null pointer dereference](https://vuldb.com/vuln/445081) (`technical-description`, `vdb-entry`)
- [Submit #1071165 | CCExtractor 0.96.5, master commit d7eb132e15f4d1e2c40f4655349596b2b8f708de  NULL Pointer Dereference](https://vuldb.com/submit/1071165) (`third-party-advisory`)
- [VDB-445081 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/445081/cti) (`permissions-required`, `signature`)
- [CVE-2026-138212 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-138212) (`third-party-advisory`)
- https://github.com/CCExtractor/ccextractor/ (`product`)
- https://github.com/CCExtractor/ccextractor/pull/2448 (`issue-tracking`, `patch`)
- https://github.com/CCExtractor/ccextractor/issues/2444 (`issue-tracking`, `exploit`)
- https://github.com/CCExtractor/ccextractor/commit/6c3fe675b603515b3b3003aaa491cc0570429961 (`patch`)

## Affected packages

- `ccextractor` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ccextractor+in%3Atitle))
  - 0.96.6@master
  - 0.94-unstable-2025-05-20@release-26.05
  - 0.96.6@release-26.11

## Affected package maintainers

@emilazy

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596235
