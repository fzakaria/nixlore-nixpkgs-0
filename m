From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open5GS PCF metrics.c pcf_metrics_inst_by_slice_add resource consumption
Date: Tue, 01 Dec 2026 20:53:00 +0000
Message-ID: <596264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596264
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3748)

## [CVE-2026-138363](https://tracker.security.nixos.org/suggestions/by-id/81500) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-138363))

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

**Open5GS PCF metrics.c pcf_metrics_inst_by_slice_add resource consumption**
A flaw has been found in Open5GS 2.8.0. The affected element is the function pcf_metrics_inst_by_slice_add of the file src/pcf/metrics.c of the component PCF. This manipulation of the argument allowedSnssais causes resource consumption. Remote exploitation of the attack is possible. The exploit has been published and may be used. Patch name: 48c0cc03740f1c36e5d868c94d21774a86bd8512. Applying a patch is the recommended action to fix this issue.

### References

- [VDB-445166 | Open5GS PCF metrics.c pcf_metrics_inst_by_slice_add resource consumption](https://vuldb.com/vuln/445166) (`technical-description`, `vdb-entry`)
- [Submit #1075865 | Open5GS 2.8.0 Resource Consumption](https://vuldb.com/submit/1075865) (`third-party-advisory`)
- [VDB-445166 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/445166/cti) (`permissions-required`, `signature`)
- https://github.com/open5gs/open5gs/ (`product`)
- [CVE-2026-138363 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-138363) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/pull/4962 (`issue-tracking`, `patch`)
- https://github.com/open5gs/open5gs/issues/4890 (`issue-tracking`, `exploit`)
- https://github.com/open5gs/open5gs/commit/48c0cc03740f1c36e5d868c94d21774a86bd8512 (`patch`)

## Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle))
  - 2.8.0@master
  - 2.8.0@release-26.05
  - 2.8.0@release-26.11

## Affected package maintainers

@xddxdd, @Bot-wxt1221

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596264
