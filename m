From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Windmill 1.607.0 before 1.819.0 Cross-Workspace Flow Resume and Cancel via Signed Endpoints
Date: Wed, 25 Nov 2026 07:44:29 +0000
Message-ID: <592885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592885
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3613)

## [CVE-2026-135158](https://tracker.security.nixos.org/suggestions/by-id/77806) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135158))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:N/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**Windmill 1.607.0 before 1.819.0 Cross-Workspace Flow Resume and Cancel via Signed Endpoints**
Windmill 1.607.0 before 1.819.0 contains an authorization bypass vulnerability that allows workspace members to resume or cancel suspended flows in other workspaces by abusing the jobs_u/resume and jobs_u/cancel endpoints. Attackers can mint a resume signature for an arbitrary job id via their own workspace's job_signature endpoint to approve or cancel another workspace's suspended flow steps.

### References

- https://github.com/windmill-labs/windmill/pull/11392 (`patch`, `issue-tracking`)
- https://github.com/windmill-labs/windmill/commit/163a4ffa4e60b1eb312476da617665a71bdae040 (`patch`)
- https://github.com/windmill-labs/windmill/blob/v1.818.0/backend/windmill-api/src/jobs.rs (`technical-description`)
- [windmill v1.819.0 Release Notes](https://github.com/windmill-labs/windmill/releases/tag/v1.819.0) (`release-notes`)
- [VulnCheck Advisory: Windmill 1.607.0 before 1.819.0 Cross-Workspace Flow Resume and Cancel via Signed Endpoints](https://www.vulncheck.com/advisories/windmill-1.607.0-before-1.819.0-cross-workspace-flow-resume-and-cancel-via-signed-endpoints) (`third-party-advisory`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `windmill` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+windmill+in%3Atitle))
  - 1.839.0@master
  - 1.601.1@release-26.05

## Affected package maintainers

@happysalada

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592885
