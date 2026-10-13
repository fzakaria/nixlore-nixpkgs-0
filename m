From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: janus-gateway: security issues < 1.4.3
Date: Tue, 13 Oct 2026 11:44:12 +0000
Message-ID: <573573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573573
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2992)

## [CVE-2026-108830](https://tracker.security.nixos.org/suggestions/by-id/51445) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-108830))

**1.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:N/PR:L/UI:N/VC:N/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**meetecho janus-gateway VideoRoom janus_videoroom.c race condition**
A weakness has been identified in meetecho janus-gateway up to 1.4.2. This affects an unknown part of the file src/plugins/janus_videoroom.c of the component VideoRoom. This manipulation causes race condition. Remote exploitation of the attack is possible. The attack's complexity is rated as high. It is indicated that the exploitability is difficult. The exploit has been made available to the public and could be used for attacks. Patch name: 27c0d1af888153e818675b56a4e6267f62d57097. Applying a patch is the recommended action to fix this issue. The vendor was contacted early, responded in a very professional manner and quickly released a fixed version of the affected product.

### References

- [VDB-416606 | meetecho janus-gateway VideoRoom janus_videoroom.c race condition](https://vuldb.com/vuln/416606) (`vdb-entry`)
- [VDB-416606 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/416606/cti) (`signature`, `permissions-required`)
- [CVE-2026-108830 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-108830) (`third-party-advisory`)
- [Submit #931618 | meetecho janus webrtc server 1.4.2-videoroom Race Condition](https://vuldb.com/submit/931618) (`third-party-advisory`)
- https://github.com/meetecho/janus-gateway/blob/master/src/plugins/janus_videoroom.c (`exploit`)
- https://github.com/meetecho/janus-gateway/pull/3678 (`issue-tracking`, `patch`)
- https://github.com/meetecho/janus-gateway/commit/27c0d1af888153e818675b56a4e6267f62d57097 (`patch`)
- https://github.com/meetecho/janus-gateway/ (`product`)

## [CVE-2026-108831](https://tracker.security.nixos.org/suggestions/by-id/51946) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-108831))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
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
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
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

**meetecho janus-gateway Admin API admin.js hard-coded credentials**
A security vulnerability has been detected in meetecho janus-gateway up to 1.4.2. This vulnerability affects unknown code of the file html/demos/admin.js of the component Admin API. Such manipulation leads to hard-coded credentials. The attack can be executed remotely. The exploit has been disclosed publicly and may be used.

### References

- [VDB-416607 | meetecho janus-gateway Admin API admin.js hard-coded credentials](https://vuldb.com/vuln/416607) (`vdb-entry`)
- [VDB-416607 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/416607/cti) (`signature`, `permissions-required`)
- [CVE-2026-108831 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-108831) (`third-party-advisory`)
- [Submit #930157 | meetecho janus webrtc server 1.4.2 Authentication Issues](https://vuldb.com/submit/930157) (`third-party-advisory`)
- [Submit #930158 | meetecho janus webrtc server admin demo 1.4.2-admin-demo Authentication Issues (Duplicate)](https://vuldb.com/submit/930158) (`third-party-advisory`)

## Affected packages

- `janus-gateway` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+janus-gateway+in%3Atitle+-%3E+in%3Atitle))
  - 1.4.1@master
  - 1.3.3@release-25.11
  - 1.4.1@release-26.05

## Affected package maintainers

@fpletz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573573
