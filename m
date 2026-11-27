From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wallabag 2.0.0-beta.1 before 2.6.16 Missing Authorization via Annotation Creation
Date: Fri, 27 Nov 2026 14:01:52 +0000
Message-ID: <594188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594188
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3723)

## [CVE-2026-136166](https://tracker.security.nixos.org/suggestions/by-id/78734) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-136166))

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

**Wallabag 2.0.0-beta.1 before 2.6.16 Missing Authorization via Annotation Creation**
Wallabag from 2.0.0-beta.1 before 2.6.16 contains a missing authorization vulnerability that allows authenticated users to annotate other users' entries by referencing global entry IDs. Attackers can send requests to the /annotations/{entry} or /api/annotations/{entry} routes to inject annotations into victims' private entries, API output, and exports, and enumerate existing entry IDs.

### References

- [GitHub Security Advisory (GHSA-q2r9-jqp3-5f26)](https://github.com/wallabag/wallabag/security/advisories/GHSA-q2r9-jqp3-5f26) (`vendor-advisory`)
- https://github.com/wallabag/wallabag/commit/59a2e8043d867e5227d97abcf852958cebc491bd (`patch`)
- [wallabag 2.6.16 Release Notes](https://github.com/wallabag/wallabag/releases/tag/2.6.16) (`release-notes`)
- https://github.com/wallabag/wallabag/blob/2.6.15/src/Wallabag/AnnotationBundle/Controller/WallabagAnnotationController.php#L62-L67 (`technical-description`)
- [VulnCheck Advisory: Wallabag 2.0.0-beta.1 before 2.6.16 Missing Authorization via Annotation Creation](https://www.vulncheck.com/advisories/wallabag-2.0.0-beta.1-before-2.6.16-missing-authorization-via-annotation-creation) (`third-party-advisory`)

## Affected packages

- `wallabag` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wallabag+in%3Atitle))
  - 2.6.14@master
  - 2.6.14@release-26.05
  - 2.6.14@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594188
