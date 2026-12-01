From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GopeedLab Gopeed Web Proxy Endpoint api.go DoProxy server-side request forgery
Date: Tue, 01 Dec 2026 20:08:19 +0000
Message-ID: <596239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596239
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3736)

## [CVE-2026-138331](https://tracker.security.nixos.org/suggestions/by-id/80626) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-138331))

**5.5 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**GopeedLab Gopeed Web Proxy Endpoint api.go DoProxy server-side request forgery**
A security flaw has been discovered in GopeedLab Gopeed up to 2.0.0-beta.3. The affected element is the function DoProxy of the file pkg/rest/api.go of the component Web Proxy Endpoint. Performing a manipulation of the argument X-Target-Uri results in server-side request forgery. The attack may be initiated remotely. Upgrading to version 2.0.0-beta.4 is sufficient to fix this issue. The patch is named 4214765d3966e72e1315b8d78eca23d47fe36a27. It is recommended to upgrade the affected component.

### References

- [VDB-445144 | GopeedLab Gopeed Web Proxy Endpoint api.go DoProxy server-side request forgery](https://vuldb.com/vuln/445144) (`technical-description`, `vdb-entry`)
- [Submit #1078334 | https://github.com/GopeedLab/ gopeed commit eee39e012f9681983ebe61e7549b5facb9453b77 Server-Side Request Forgery](https://vuldb.com/submit/1078334) (`third-party-advisory`)
- [VDB-445144 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/445144/cti) (`permissions-required`, `signature`)
- https://github.com/GopeedLab/gopeed/ (`product`)
- [CVE-2026-138331 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-138331) (`third-party-advisory`)
- https://github.com/GopeedLab/gopeed/pull/1596 (`issue-tracking`, `patch`)
- https://github.com/GopeedLab/gopeed/issues/1589 (`issue-tracking`)
- https://github.com/GopeedLab/gopeed/releases/tag/v2.0.0-beta.4 (`patch`)
- https://github.com/GopeedLab/gopeed/commit/4214765d3966e72e1315b8d78eca23d47fe36a27 (`patch`)

## Affected packages

- `gopeed` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gopeed+in%3Atitle))
  - 2.0.0@master
  - 1.9.0@release-26.05
  - 1.9.3@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596239
