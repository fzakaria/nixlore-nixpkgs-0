From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LimeSurvey before 6.17.16+260814 and 7.x before 7.0.10+260813 Unauthenticated SQL Injection via Public Statistics
Date: Wed, 18 Nov 2026 22:17:39 +0000
Message-ID: <590104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590104
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3494)

## [CVE-2026-129853](https://tracker.security.nixos.org/suggestions/by-id/73027) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129853))

**8.2 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**LimeSurvey before 6.17.16+260814 and 7.x before 7.0.10+260813 Unauthenticated SQL Injection via Public Statistics**
LimeSurvey before 6.17.16+260814 and 7.x before 7.0.10+260813 contains an unauthenticated SQL injection vulnerability in the public statistics page via POST parameter names. Attackers can submit backtick-containing parameter names to buildSelects() and use blind techniques to read administrator password hashes and survey responses on MySQL or MariaDB.

### References

- https://github.com/LimeSurvey/LimeSurvey/pull/5225 (`patch`, `issue-tracking`)
- https://github.com/LimeSurvey/LimeSurvey/commit/a628daa5dc30cb40567dcfb541a92fd67beaeb65 (`patch`)
- https://github.com/LimeSurvey/LimeSurvey/commit/6df34368fc83ef9357c86da6163d6b1605beb6da (`patch`)
- https://github.com/LimeSurvey/LimeSurvey/blob/83896f131ad3c66513a7fae851b6eabe846c845c/application/helpers/userstatistics_helper.php#L325-L373 (`technical-description`)
- [VulnCheck Advisory: LimeSurvey before 6.17.16+260814 and 7.x before 7.0.10+260813 Unauthenticated SQL Injection via Public Statistics](https://www.vulncheck.com/advisories/limesurvey-before-6.17.16-260814-and-7-x-before-7.0.10-260813-unauthenticated-sql-injection-via-public-statistics) (`third-party-advisory`)

## Affected packages

- `limesurvey` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+limesurvey+in%3Atitle))
  - 6.15.14+250924@master
  - 6.15.14+250924@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590104
