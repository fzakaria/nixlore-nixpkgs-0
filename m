From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Konstanty Bialkowski libmodplug ABC Music Format load_abc.cpp abc_add_gchord resource consumption
Date: Mon, 12 Oct 2026 15:00:02 +0000
Message-ID: <573230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573230
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2979)

## [CVE-2026-108577](https://tracker.security.nixos.org/suggestions/by-id/51291) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-108577))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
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

**Konstanty Bialkowski libmodplug ABC Music Format load_abc.cpp abc_add_gchord resource consumption**
A vulnerability was determined in Konstanty Bialkowski libmodplug up to 0.8.9.1. This issue affects the function abc_add_gchord of the file src/load_abc.cpp of the component ABC Music Format Parser. This manipulation causes resource consumption. The attack may be initiated remotely. The vendor was contacted early about this disclosure but did not respond in any way.

### References

- [VDB-416234 | Konstanty Bialkowski libmodplug ABC Music Format load_abc.cpp abc_add_gchord resource consumption](https://vuldb.com/vuln/416234) (`vdb-entry`, `technical-description`)
- [VDB-416234 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/416234/cti) (`signature`, `permissions-required`)
- [CVE-2026-108577 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-108577) (`third-party-advisory`)
- [Submit #956556 | Konstanty（Konstanty Bialkowski， github.com/Konstanty/libmod） libmodplug   0.8.9.0 CWE-400 Uncontrolled Resource Consumption](https://vuldb.com/submit/956556) (`third-party-advisory`)
- [Submit #956555 | Konstanty（Konstanty Bialkowski，上游仓库 github.com/Konstanty/libmodp libmodplug        0.8.9.0 资源耗尽 (Duplicate)](https://vuldb.com/submit/956555) (`third-party-advisory`)

## Affected packages

- `libmodplug` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libmodplug+in%3Atitle+-%3E+in%3Atitle))
  - 0.8.9.0@master
  - 0.8.9.0@release-25.11
  - 0.8.9.0@release-26.05

## Affected package maintainers

@7c6f434c

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573230
