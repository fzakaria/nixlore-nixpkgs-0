From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kyz libmspack CHM File chminfo.c print_dir out-of-bounds
Date: Tue, 01 Dec 2026 20:08:38 +0000
Message-ID: <596240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596240
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3737)

## [CVE-2026-138216](https://tracker.security.nixos.org/suggestions/by-id/80632) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-138216))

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

**kyz libmspack CHM File chminfo.c print_dir out-of-bounds**
A flaw has been found in kyz libmspack up to 1.11. This affects the function print_dir of the file test/chminfo.c of the component CHM File Handler. Executing a manipulation can lead to out-of-bounds read. The attack may be launched remotely. The exploit has been published and may be used. Upgrading to version 0.12alpha is able to mitigate this issue. This patch is called fdfe82c6a72420dca7f8e63492a2373399f1b464. The affected component should be upgraded.

### References

- [VDB-445085 | kyz libmspack CHM File chminfo.c print_dir out-of-bounds](https://vuldb.com/vuln/445085) (`technical-description`, `vdb-entry`)
- [Submit #1071169 | kyz libmspack commit 55d5019 (master, 2026-07-21) Out-of-bounds Read](https://vuldb.com/submit/1071169) (`third-party-advisory`)
- https://github.com/kyz/libmspack/ (`product`)
- [VDB-445085 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/445085/cti) (`permissions-required`, `signature`)
- [CVE-2026-138216 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-138216) (`third-party-advisory`)
- https://github.com/kyz/libmspack/issues/61 (`issue-tracking`)
- https://github.com/kyz/libmspack/releases/tag/v0.12alpha (`patch`)
- https://github.com/user-attachments/files/34297048/poc.zip (`exploit`)
- https://github.com/kyz/libmspack/commit/fdfe82c6a72420dca7f8e63492a2373399f1b464 (`patch`)

## Affected packages

- `libmspack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libmspack+in%3Atitle))
  - 0.11alpha@master
  - 0.11alpha@release-26.05
  - 0.11alpha@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596240
