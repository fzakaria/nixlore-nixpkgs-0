From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meilisearch through 1.59.0 Information Disclosure via GET /tasks and GET /batches
Date: Tue, 08 Dec 2026 14:05:37 +0000
Message-ID: <599291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599291
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3815)

## [CVE-2026-142335](https://tracker.security.nixos.org/suggestions/by-id/83458) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142335))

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

**Meilisearch through 1.59.0 Information Disclosure via GET /tasks and GET /batches**
Meilisearch through 1.59.0 contains an information disclosure vulnerability that allows authenticated API key holders to read task and batch counts for unauthorized indexes. Attackers can combine indexUids, statuses, types and date filters against the unfiltered total field to probe the task history of indexes they cannot access.

### References

- https://github.com/meilisearch/meilisearch/blob/v1.59.0/crates/meilisearch/src/routes/tasks.rs#L573-L595 (`technical-description`)
- https://github.com/meilisearch/meilisearch/blob/v1.59.0/crates/index-scheduler/src/queue/tasks.rs#L576-L612 (`technical-description`)
- https://github.com/meilisearch/meilisearch/blob/v1.59.0/crates/index-scheduler/src/queue/batches.rs#L580-L642 (`technical-description`)
- [VulnCheck Advisory: Meilisearch through 1.59.0 Information Disclosure via GET /tasks and GET /batches](https://www.vulncheck.com/advisories/meilisearch-through-1.59.0-information-disclosure-via-get-tasks-and-get-batches) (`third-party-advisory`)

## Affected packages

- `meilisearch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+meilisearch+in%3Atitle))
  - 1.59.0@master
  - 1.43.1@release-26.05
  - 1.58.0@release-26.11

## Affected package maintainers

@bbenno, @happysalada

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599291
