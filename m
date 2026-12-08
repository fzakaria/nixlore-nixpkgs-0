From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeScout before 1.8.254 Customer Visibility Bypass via Email Normalization Mismatch
Date: Tue, 08 Dec 2026 16:03:43 +0000
Message-ID: <599445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599445
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3913)

## [CVE-2026-145559](https://tracker.security.nixos.org/suggestions/by-id/86048) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145559))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**FreeScout before 1.8.254 Customer Visibility Bypass via Email Normalization Mismatch**
FreeScout before 1.8.254 contains an authorization bypass vulnerability that allows authenticated non-admin agents to access hidden customers by submitting quoted-local-part email addresses that skip visibility checks. Attackers can abuse CustomersController::updateSave() or the ajax create action to reassign a victim's email to their own customer, or to attach the victim customer to their conversation and view or edit its profile.

### References

- [freescout 1.8.254 Release Notes](https://github.com/freescout-help-desk/freescout/releases/tag/1.8.254) (`release-notes`)
- [GitHub Security Advisory (GHSA-8967-5fxm-qh84)](https://github.com/freescout-help-desk/freescout/security/advisories/GHSA-8967-5fxm-qh84) (`vendor-advisory`)
- https://github.com/freescout-help-desk/freescout/commit/52c2975af0bde05806fde31ba680ae2dc579819e (`patch`)
- https://github.com/freescout-help-desk/freescout/blob/1.8.253/app/Http/Controllers/CustomersController.php#L113-L125 (`technical-description`)
- https://github.com/freescout-help-desk/freescout/blob/1.8.253/app/Http/Controllers/CustomersController.php#L485-L499 (`technical-description`)
- [VulnCheck Advisory: FreeScout before 1.8.254 Customer Visibility Bypass via Email Normalization Mismatch](https://www.vulncheck.com/advisories/freescout-before-1.8.254-customer-visibility-bypass-via-email-normalization-mismatch) (`third-party-advisory`)

## Affected packages

- `freescout` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freescout+in%3Atitle))
  - 1.8.252@master
  - 1.8.252@release-26.11

## Affected package maintainers

@e1mo

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599445
