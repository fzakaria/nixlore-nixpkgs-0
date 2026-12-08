From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LimeSurvey through 7.12.1+261125 Expired Reset Key Acceptance via newPassword
Date: Tue, 08 Dec 2026 14:08:56 +0000
Message-ID: <599301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599301
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3825)

## [CVE-2026-142254](https://tracker.security.nixos.org/suggestions/by-id/83288) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142254))

**9.1 CRITICAL** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**LimeSurvey through 7.12.1+261125 Expired Reset Key Acceptance via newPassword**
LimeSurvey through 7.12.1+261125 contains an improper expiration check in Authentication::newPassword() that allows unauthenticated attackers to reuse expired password reset or invitation keys. Attackers holding an old unused key from a reset or invitation email can submit it during recurring monthly windows when DateTime::diff ignores months and years, setting a new password to take over the account.

### References

- [VulnCheck Advisory: LimeSurvey through 7.12.1+261125 Expired Reset Key Acceptance via newPassword](https://www.vulncheck.com/advisories/limesurvey-through-7.12.1-261125-expired-reset-key-acceptance-via-newpassword) (`third-party-advisory`)
- https://github.com/LimeSurvey/LimeSurvey/blob/d6f65177d776eef351725f558dce2a4d52c8076f/application/models/User.php#L1100-L1108 (`technical-description`)
- https://github.com/LimeSurvey/LimeSurvey/blob/d6f65177d776eef351725f558dce2a4d52c8076f/application/controllers/admin/Authentication.php#L400-L411 (`technical-description`)

## Affected packages

- `limesurvey` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+limesurvey+in%3Atitle))
  - 6.17.19+260832@master
  - 6.17.19+260832@release-26.05
  - 6.17.19+260832@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599301
