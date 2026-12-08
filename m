From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ProFTPD mod_auth.c auth_user improper authentication
Date: Tue, 08 Dec 2026 15:51:12 +0000
Message-ID: <599396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599396
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3878)

## [CVE-2026-143862](https://tracker.security.nixos.org/suggestions/by-id/85077) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-143862))

**5.5 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:L/VA:L/SC:L/SI:L/SA:L/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): Low (L)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
- Modified Subsequent System Impact Availability (MSA): Low (L)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**ProFTPD mod_auth.c auth_user improper authentication**
A vulnerability was found in ProFTPD up to 1.3.10rc5. Affected by this issue is the function auth_user of the file modules/mod_auth.c. The manipulation results in improper authentication. The attack may be launched remotely. The exploit has been made public and could be used. Upgrading to version 1.3.10rc6 can resolve this issue. The patch is identified as 04f1ac85bef8ee0cae4cdbe915c7278b451f11c8. Upgrading the affected component is recommended.

### References

- [VDB-448615 | ProFTPD mod_auth.c auth_user improper authentication](https://vuldb.com/vuln/448615) (`vdb-entry`, `technical-description`)
- [Submit #1082239 | ProFTPD 1.3.7 through 1.3.9 and 1.3.10rcX Incorrect Behavior Order](https://vuldb.com/submit/1082239) (`third-party-advisory`)
- [VDB-448615 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/448615/cti) (`permissions-required`, `signature`)
- https://github.com/proftpd/proftpd/ (`product`)
- [CVE-2026-143862 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-143862) (`third-party-advisory`)
- https://poc.singto.io/proftpd-pf2-poc.tar.gz (`exploit`)
- https://github.com/proftpd/proftpd/releases/tag/v1.3.10rc6 (`patch`)
- https://github.com/proftpd/proftpd/commit/04f1ac85bef8ee0cae4cdbe915c7278b451f11c8 (`patch`)
- https://everydaysparkling.com/p/97c96846-1778-4402-8bd2-63246aa98e53/?member_status=free (`related`)

## Affected packages

- `proftpd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+proftpd+in%3Atitle))
  - 1.3.9e@master
  - 1.3.9e@release-26.05
  - 1.3.9e@release-26.11

## Affected package maintainers

@leona-ya, @osnyx

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599396
