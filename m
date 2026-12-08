From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hoppscotch through 2026.11.1 Cross-Team Information Disclosure via exportCollectionToJSON
Date: Tue, 08 Dec 2026 16:04:00 +0000
Message-ID: <599447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599447
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3915)

## [CVE-2026-145495](https://tracker.security.nixos.org/suggestions/by-id/86404) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145495))

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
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

**Hoppscotch through 2026.11.1 Cross-Team Information Disclosure via exportCollectionToJSON**
Hoppscotch self-hosted backend through 2026.11.1 contains an authorization bypass vulnerability that allows authenticated team members to read other teams' root collection data via the exportCollectionToJSON GraphQL query. Attackers with VIEWER role in any team can supply another team's collection ID to retrieve its name, headers, and auth settings, including bearer tokens or basic-auth credentials.

### References

- [VulnCheck Advisory: Hoppscotch through 2026.11.1 Cross-Team Information Disclosure via exportCollectionToJSON](https://www.vulncheck.com/advisories/hoppscotch-through-2026.11.1-cross-team-information-disclosure-via-exportcollectiontojson) (`third-party-advisory`)
- https://github.com/hoppscotch/hoppscotch/blob/2026.11.1/packages/hoppscotch-backend/src/team-collection/team-collection.service.ts#L112-L117 (`technical-description`)
- https://github.com/hoppscotch/hoppscotch/blob/2026.11.1/packages/hoppscotch-backend/src/team-collection/team-collection.service.ts#L414-L425 (`technical-description`)
- https://github.com/hoppscotch/hoppscotch/blob/2026.11.1/packages/hoppscotch-backend/src/team-collection/team-collection.resolver.ts#L113-L131 (`technical-description`)

## Affected packages

- `hoppscotch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+hoppscotch+in%3Atitle))
  - 26.9.0-0@master
  - 26.4.1-0@release-26.05
  - 26.9.0-0@release-26.11

## Affected package maintainers

@DataHearth

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599447
