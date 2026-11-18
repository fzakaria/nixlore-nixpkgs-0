From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wallabag 2.3.3 before 2.6.16 Stored XSS via Article Author Metadata
Date: Wed, 18 Nov 2026 22:24:15 +0000
Message-ID: <590115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590115
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3500)

## [CVE-2026-129856](https://tracker.security.nixos.org/suggestions/by-id/73040) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129856))

**5.1 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:N/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**wallabag 2.3.3 before 2.6.16 Stored XSS via Article Author Metadata**
wallabag 2.3.3 before 2.6.16 contains a stored cross-site scripting vulnerability that allows unauthenticated attackers to inject scripts through article author metadata rendered with Twig raw in entry.html.twig. Attackers can embed HTML event handlers in a web page's author metadata so scripts run in a victim's wallabag session when the saved entry is opened, exposing their data.

### References

- [GitHub Security Advisory (GHSA-rr6m-92cx-w69q)](https://github.com/wallabag/wallabag/security/advisories/GHSA-rr6m-92cx-w69q) (`vendor-advisory`)
- https://github.com/wallabag/wallabag/commit/c8268381ca199825bb94a6aa996217c8f2cf2739 (`patch`)
- [wallabag 2.6.16 Release Notes](https://github.com/wallabag/wallabag/releases/tag/2.6.16) (`release-notes`)
- https://wallabag.org/news/20261113-new-release-wallabag-2616/ (`release-notes`)
- https://github.com/wallabag/wallabag/blob/2.6.15/src/Wallabag/CoreBundle/Resources/views/Entry/entry.html.twig#L292-L297 (`technical-description`)
- [VulnCheck Advisory: wallabag 2.3.3 before 2.6.16 Stored XSS via Article Author Metadata](https://www.vulncheck.com/advisories/wallabag-2.3.3-before-2.6.16-stored-xss-via-article-author-metadata) (`third-party-advisory`)

## Affected packages

- `wallabag` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wallabag+in%3Atitle))
  - 2.6.14@master
  - 2.6.14@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590115
