From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatcc: security issues <= 0.6.3
Date: Tue, 15 Sep 2026 07:07:00 +0000
Message-ID: <563471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563471
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2572)

## [CVE-2026-90784](https://nvd.nist.gov/vuln/detail/CVE-2026-90784)

**5.5 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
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

**Dvidelabs flatcc semantics.c fb_clear_parser memory leak**
A vulnerability has been found in Dvidelabs flatcc up to 0.6.3. The impacted element is the function fb_clear_parser of the file src/Compiler/semantics.c. The manipulation leads to memory leak. It is possible to initiate the attack remotely. The exploit has been disclosed to the public and may be used. The identifier of the patch is 8dbc3419738da066151991fd2bf1d0c85591dea2. It is suggested to install a patch to address this issue.

### References

- [VDB-403290 | Dvidelabs flatcc semantics.c fb_clear_parser memory leak](https://vuldb.com/vuln/403290) (`technical-description`, `vdb-entry`)
- [VDB-403290 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/403290/cti) (`permissions-required`, `signature`)
- [CVE-2026-90784 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-90784) (`third-party-advisory`)
- [Submit #919199 | dvidelabs flatcc v0.6.3 Memory Leak](https://vuldb.com/submit/919199) (`third-party-advisory`)
- https://github.com/dvidelabs/flatcc/issues/389 (`issue-tracking`, `exploit`)
- https://github.com/dvidelabs/flatcc/commit/8dbc3419738da066151991fd2bf1d0c85591dea2 (`patch`)
- https://github.com/dvidelabs/flatcc/ (`product`)

### Affected packages

- `flatcc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+flatcc+in%3Atitle+-%3E+in%3Atitle))
  - 0.6.1@nixos-26.05
  - 0.6.1@nixos-unstable
Affected package maintainers: cc @onny

## [CVE-2026-90786](https://nvd.nist.gov/vuln/detail/CVE-2026-90786)

**5.5 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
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

**Dvidelabs flatcc Duplicate Symbol semantics.c align_order_members assertion**
A vulnerability was determined in Dvidelabs flatcc up to 0.6.3. This impacts the function align_order_members of the file src/compiler/semantics.c of the component Duplicate Symbol Handler. This manipulation causes reachable assertion. The attack can be initiated remotely. The exploit has been publicly disclosed and may be utilized. Patch name: 8b19ba4e992ebcad7f5970704d1afc5507fa5205. To fix this issue, it is recommended to deploy a patch.

### References

- [VDB-403292 | Dvidelabs flatcc Duplicate Symbol semantics.c align_order_members assertion](https://vuldb.com/vuln/403292) (`technical-description`, `vdb-entry`)
- [VDB-403292 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/403292/cti) (`permissions-required`, `signature`)
- [CVE-2026-90786 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-90786) (`third-party-advisory`)
- [Submit #919201 | dvidelabs flatcc v0.6.3 Reachable Assertion](https://vuldb.com/submit/919201) (`third-party-advisory`)
- https://github.com/dvidelabs/flatcc/issues/387 (`issue-tracking`, `exploit`)
- https://github.com/jimjag/flatcc/commit/8b19ba4e992ebcad7f5970704d1afc5507fa5205 (`patch`)
- https://github.com/dvidelabs/flatcc/ (`product`)

### Affected packages

- `flatcc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+flatcc+in%3Atitle+-%3E+in%3Atitle))
  - 0.6.1@nixos-26.05
  - 0.6.1@nixos-unstable
Affected package maintainers: cc @onny

## [CVE-2026-90785](https://nvd.nist.gov/vuln/detail/CVE-2026-90785)

**5.5 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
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

**Dvidelabs flatcc Struct Analysis semantics.c analyze_struct assertion**
A vulnerability was found in Dvidelabs flatcc up to 0.6.3. This affects the function analyze_struct of the file src/compiler/semantics.c of the component Struct Analysis. The manipulation results in reachable assertion. It is possible to launch the attack remotely. The exploit has been made public and could be used. The patch is identified as f705032346ee39efd7d3848c50b73d455d28d06d. A patch should be applied to remediate this issue.

### References

- [VDB-403291 | Dvidelabs flatcc Struct Analysis semantics.c analyze_struct assertion](https://vuldb.com/vuln/403291) (`technical-description`, `vdb-entry`)
- [VDB-403291 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/403291/cti) (`permissions-required`, `signature`)
- [CVE-2026-90785 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-90785) (`third-party-advisory`)
- [Submit #919200 | dvidelabs flatcc v0.6.3 Reachable Assertion](https://vuldb.com/submit/919200) (`third-party-advisory`)
- https://github.com/dvidelabs/flatcc/issues/388 (`issue-tracking`, `exploit`)
- https://github.com/dvidelabs/flatcc/commit/f705032346ee39efd7d3848c50b73d455d28d06d (`patch`)
- https://github.com/dvidelabs/flatcc/ (`product`)

### Affected packages

- `flatcc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+flatcc+in%3Atitle+-%3E+in%3Atitle))
  - 0.6.1@nixos-26.05
  - 0.6.1@nixos-unstable
Affected package maintainers: cc @onny

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563471
