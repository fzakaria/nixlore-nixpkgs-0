From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tobychui zoraxy Path Exception Matcher authProviders.go handleBasicAuth improper authorization
Date: Tue, 13 Oct 2026 16:55:43 +0000
Message-ID: <573671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573671
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3001)

## [CVE-2026-108899](https://tracker.security.nixos.org/suggestions/by-id/51765) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-108899))

**5.5 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**tobychui zoraxy Path Exception Matcher authProviders.go handleBasicAuth improper authorization**
A flaw has been found in tobychui zoraxy up to 3.3.4. This impacts the function handleBasicAuth of the file mod/dynamicproxy/authProviders.go of the component Path Exception Matcher. This manipulation of the argument PathPrefix causes improper authorization. It is possible to initiate the attack remotely. The exploit has been published and may be used. Upgrading to version 3.3.5-rc1 will fix this issue. Patch name: 37cd0f27b17cd15cfa4af409bfec943146f5fdfe. Upgrading the affected component is advised.

### References

- [VDB-416690 | tobychui zoraxy Path Exception Matcher authProviders.go handleBasicAuth improper authorization](https://vuldb.com/vuln/416690) (`vdb-entry`, `technical-description`)
- [VDB-416690 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/416690/cti) (`signature`, `permissions-required`)
- [CVE-2026-108899 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-108899) (`third-party-advisory`)
- [Submit #976047 | https://github.com/tobychui/ zoraxy <= 3.3.4 Improper Input Validation](https://vuldb.com/submit/976047) (`third-party-advisory`)
- https://github.com/carfeii/oss/blob/main/zoraxy.md#finding-1-path-exception-rules-for-basic-auth-zorxauth-and-captcha-match-on-raw-string-prefix-not-a-path-boundary (`exploit`)
- https://github.com/tobychui/zoraxy/pull/1291 (`issue-tracking`, `patch`)
- https://github.com/tobychui/zoraxy/commit/37cd0f27b17cd15cfa4af409bfec943146f5fdfe (`patch`)
- https://github.com/tobychui/zoraxy/releases/tag/v3.3.5-rc1 (`patch`)
- https://github.com/tobychui/zoraxy/ (`product`)

## Affected packages

- `zoraxy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zoraxy+in%3Atitle+-%3E+in%3Atitle))
  - 3.3.1@master
  - 3.1.9@release-25.05
  - 3.2.5r2@release-25.11
  - 3.3.1@release-26.05

## Affected package maintainers

@luftmensch-luftmensch

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573671
