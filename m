From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zammad before 7.2.3 Missing Authorization Allows Deletion of Shared Ticket Drafts
Date: Thu, 19 Nov 2026 11:03:51 +0000
Message-ID: <590374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590374
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3535)

## [CVE-2026-130384](https://tracker.security.nixos.org/suggestions/by-id/74439) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-130384))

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

**Zammad before 7.2.3 Missing Authorization Allows Deletion of Shared Ticket Drafts**
Zammad before 7.2.3 contains a missing authorization vulnerability that allows authenticated customers to delete agents' shared ticket drafts by supplying a shared_draft_id. Attackers can create tickets via POST /api/v1/tickets or reply to accessible tickets referencing a draft id, destroying draft text prepared by agents.

### References

- [GitHub Security Advisory (GHSA-m4x5-m8q6-5q6v)](https://github.com/zammad/zammad/security/advisories/GHSA-m4x5-m8q6-5q6v) (`vendor-advisory`)
- https://github.com/zammad/zammad/commit/146fbeb12ba50fabd15edaa923ce143da5132d68 (`patch`)
- [Zammad 7.2.3 Release Notes](https://github.com/zammad/zammad/releases/tag/7.2.3) (`release-notes`)
- https://github.com/zammad/zammad/blob/7.2.2/app/controllers/tickets_controller.rb#L89-L96 (`technical-description`)
- [VulnCheck Advisory: Zammad before 7.2.3 Missing Authorization Allows Deletion of Shared Ticket Drafts](https://www.vulncheck.com/advisories/zammad-before-7.2.3-missing-authorization-allows-deletion-of-shared-ticket-drafts) (`third-party-advisory`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `zammad` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zammad+in%3Atitle))
  - 7.2.3@master
  - 7.1.3@release-26.05

## Affected package maintainers

@Radvendii, @NetaliDev, @meenzen

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590374
