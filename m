From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kamailio sipt ss7_parser.c isup_get_calling_party buffer overflow
Date: Tue, 13 Oct 2026 16:55:28 +0000
Message-ID: <573668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573668
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2998)

## [CVE-2026-108822](https://tracker.security.nixos.org/suggestions/by-id/51639) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-108822))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:X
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
- Exploit Maturity (E): Not Defined (X)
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

**Kamailio sipt ss7_parser.c isup_get_calling_party buffer overflow**
A vulnerability was detected in Kamailio up to 6.0.7/6.1.3. The affected element is the function isup_get_calling_party of the file src/modules/sipt/ss7_parser.c of the component sipt Module. The manipulation of the argument length results in buffer overflow. The attack may be performed from remote. Upgrading to version 6.0.8 and 6.1.4 is sufficient to fix this issue. The patch is identified as 3667bebf8d0bea07ed16218fd921d07db87aeb21. Upgrading the affected component is advised.

### References

- [VDB-416599 | Kamailio sipt ss7_parser.c isup_get_calling_party buffer overflow](https://vuldb.com/vuln/416599) (`vdb-entry`, `technical-description`)
- [VDB-416599 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/416599/cti) (`signature`, `permissions-required`)
- [CVE-2026-108822 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-108822) (`third-party-advisory`)
- [Submit #964495 | Kamailio Kamailio SIP Server 6.1.3 (stable, verified) — fixed in PR #4905 (merged 2026-09-08) CWE-120: Buffer Overflow (Static/Global Buffer Overflow)](https://vuldb.com/submit/964495) (`third-party-advisory`)
- https://github.com/kamailio/kamailio/pull/4905 (`issue-tracking`, `patch`)
- https://github.com/kamailio/kamailio/commit/3667bebf8d0bea07ed16218fd921d07db87aeb21 (`patch`)
- https://github.com/kamailio/kamailio/releases/tag/6.0.8 (`patch`)
- https://github.com/kamailio/kamailio/ (`product`)

## Affected packages

- `kamailio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kamailio+in%3Atitle+-%3E+in%3Atitle))
  - 6.1.3@master
  - 6.0.1@release-25.05
  - 6.0.6@release-25.11
  - 6.1.3@release-26.05

## Affected package maintainers

@mawis

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573668
