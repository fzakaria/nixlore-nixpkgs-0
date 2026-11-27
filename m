From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: karakeep: security issues < 0.35.0
Date: Fri, 27 Nov 2026 13:57:11 +0000
Message-ID: <594142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594142
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3679)

## [CVE-2026-136619](https://tracker.security.nixos.org/suggestions/by-id/79318) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-136619))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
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

**Karakeep before 0.35.0 Information Disclosure via Shared-List Bookmark Filters**
Karakeep before 0.35.0 contains an information disclosure vulnerability that allows shared-list collaborators to learn other users' private favourited and archived bookmark state through filter queries. Viewer or editor collaborators can call bookmarks.getBookmarks on a shared list with favourited or archived set to true, inferring owners' private flags from which bookmarks buildCommonFilters returns.

### References

- [GitHub Security Advisory (GHSA-94f3-j5c2-m8pq)](https://github.com/karakeep-app/karakeep/security/advisories/GHSA-94f3-j5c2-m8pq) (`vendor-advisory`)
- https://github.com/karakeep-app/karakeep/commit/f38028428b808ecdc8b4384240cc46624e25e826 (`patch`)
- [karakeep v0.35.0 Release Notes](https://github.com/karakeep-app/karakeep/releases/tag/v0.35.0) (`release-notes`)
- https://github.com/karakeep-app/karakeep/blob/v0.34.1/packages/trpc/models/bookmarks.ts#L496-L537 (`technical-description`)
- [VulnCheck Advisory: Karakeep before 0.35.0 Information Disclosure via Shared-List Bookmark Filters](https://www.vulncheck.com/advisories/karakeep-before-0.35.0-information-disclosure-via-shared-list-bookmark-filters) (`third-party-advisory`)

### Additional comment
```
Needs something for 26.05
```
## [CVE-2026-136618](https://tracker.security.nixos.org/suggestions/by-id/79596) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-136618))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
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

**Karakeep before 0.35.0 Improper Access Control via lists.merge Procedure**
Karakeep before 0.35.0 contains an improper access control vulnerability in ManualList.mergeInto that allows list owners to retain collaborator bookmarks by merging shared lists without ownership checks. Owners invoking the lists.merge tRPC procedure create rows not tied to collaborator membership, preserving read access to collaborator bookmarks and assets after the collaborator's access is revoked.

### References

- [GitHub Security Advisory (GHSA-94f3-j5c2-m8pq)](https://github.com/karakeep-app/karakeep/security/advisories/GHSA-94f3-j5c2-m8pq) (`vendor-advisory`)
- https://github.com/karakeep-app/karakeep/commit/f6c6ffd29a64bfdb178d761466f9151465cc7ecb (`patch`)
- [karakeep v0.35.0 Release Notes](https://github.com/karakeep-app/karakeep/releases/tag/v0.35.0) (`release-notes`)
- https://github.com/karakeep-app/karakeep/blob/v0.34.1/packages/trpc/models/lists.ts#L1222-L1255 (`technical-description`)
- [VulnCheck Advisory: Karakeep before 0.35.0 Improper Access Control via lists.merge Procedure](https://www.vulncheck.com/advisories/karakeep-before-0.35.0-improper-access-control-via-lists-merge-procedure) (`third-party-advisory`)

### Additional comment
```
Needs something for 26.05
```
## Affected packages

- `karakeep` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+karakeep+in%3Atitle))
  - 0.35.0@master
  - 0.33.0@release-26.05
  - 0.35.0@release-26.11

## Affected package maintainers

@three

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594142
