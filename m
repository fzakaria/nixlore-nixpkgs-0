From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LimeSurvey 6.16.0 before 7.10.0 Authorization Bypass via Participant Table Restore oldtable
Date: Tue, 08 Dec 2026 14:10:36 +0000
Message-ID: <599311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599311
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3832)

## [CVE-2026-141590](https://tracker.security.nixos.org/suggestions/by-id/83785) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141590))

**8.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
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

**LimeSurvey 6.16.0 before 7.10.0 Authorization Bypass via Participant Table Restore oldtable**
LimeSurvey 6.16.0 before 7.10.0 contains an authorization bypass vulnerability in the participant table restore function of Tokens.php that allows authenticated users to copy other surveys' participant tables. Attackers can post restoretable=Y with oldtable set to tokens_<victim survey id> to steal names, emails, attributes and valid access tokens for submitting responses.

### References

- https://github.com/LimeSurvey/LimeSurvey/pull/5531 (`issue-tracking`, `patch`)
- https://github.com/LimeSurvey/LimeSurvey/commit/4bf220e41b62754b595fdf15147f7115e3013c15 (`patch`)
- https://github.com/LimeSurvey/LimeSurvey/blob/7.9.1%2B261102/application/controllers/admin/Tokens.php#L3085-L3089 (`technical-description`)
- [VulnCheck Advisory: LimeSurvey 6.16.0 before 7.10.0 Authorization Bypass via Participant Table Restore oldtable](https://www.vulncheck.com/advisories/limesurvey-6.16.0-before-7.10.0-authorization-bypass-via-participant-table-restore-oldtable) (`third-party-advisory`)

## Affected packages

- `limesurvey` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+limesurvey+in%3Atitle))
  - 6.17.19+260832@master
  - 6.17.19+260832@release-26.05
  - 6.17.19+260832@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599311
