From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redmine 4.2.0 before 6.0.13, 6.1.7, and 7.0.4 Missing Authorization via CSV Import
Date: Tue, 08 Dec 2026 14:14:57 +0000
Message-ID: <599328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599328
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3846)

## [CVE-2026-143972](https://tracker.security.nixos.org/suggestions/by-id/84347) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-143972))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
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
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**Redmine 4.2.0 before 6.0.13, 6.1.7, and 7.0.4 Missing Authorization via CSV Import**
Redmine 4.2.0 before 6.0.13, 6.1.0 before 6.1.7, and 7.0.0 before 7.0.4 contains a missing authorization vulnerability that allows project members to relate imported issues to issues they cannot view. Attackers with import_issues and add_issues permissions can supply relation_<type> columns referencing guessable issue ids in IssueImport#build_relations to silently reschedule or close victim issues.

### References

- https://github.com/redmine/redmine/commit/495cb36fcb3c (`patch`)
- https://github.com/redmine/redmine/commit/87b19ee06446 (`patch`)
- https://github.com/redmine/redmine/commit/e3f1160e51a5 (`patch`)
- https://www.redmine.org/projects/redmine/wiki/Changelog_7_0 (`release-notes`)
- https://www.redmine.org/projects/redmine/wiki/Security_Advisories (`vendor-advisory`)
- https://github.com/redmine/redmine/blob/7.0.3/app/models/issue_import.rb#L247-L269 (`technical-description`)
- https://github.com/redmine/redmine/commit/43b231a2cceebd36a24ce3ba2c3436483b2f8a8b (`patch`)
- [VulnCheck Advisory: Redmine 4.2.0 before 6.0.13, 6.1.7, and 7.0.4 Missing Authorization via CSV Import](https://www.vulncheck.com/advisories/redmine-4.2.0-before-6.0.13-6.1.7-and-7.0.4-missing-authorization-via-csv-import) (`third-party-advisory`)

## Affected packages

- `redmine` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+redmine+in%3Atitle))
  - 7.0.3@master
  - 6.1.6@release-26.05
  - 7.0.3@release-26.11

## Affected package maintainers

@felixsinger, @megheaiulian

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599328
