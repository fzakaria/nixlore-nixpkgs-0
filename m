From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jackett through 0.25.77 XSS via Release Description in Search Results Tooltip
Date: Tue, 08 Dec 2026 14:10:52 +0000
Message-ID: <599315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599315
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3836)

## [CVE-2026-142293](https://tracker.security.nixos.org/suggestions/by-id/83762) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142293))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:L/VI:L/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Jackett through 0.25.77 XSS via Release Description in Search Results Tooltip**
Jackett through 0.25.77 contains a cross-site scripting vulnerability that allows attackers controlling indexer data to inject script by supplying malicious release descriptions rendered in unsanitized Bootstrap tooltips. Attackers can embed HTML and script in a Torznab, Newznab, or Cardigann-scraped description that executes in the Jackett web UI origin when users hover over release titles.

### References

- https://github.com/Jackett/Jackett/blob/v0.25.77/src/Jackett.Common/Content/index.html#L630 (`technical-description`)
- https://github.com/Jackett/Jackett/blob/v0.25.77/src/Jackett.Common/Content/custom.js#L979-L996 (`technical-description`)
- [VulnCheck Advisory: Jackett through 0.25.77 XSS via Release Description in Search Results Tooltip](https://www.vulncheck.com/advisories/jackett-through-0.25.77-xss-via-release-description-in-search-results-tooltip) (`third-party-advisory`)

## Affected packages

- `jackett` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jackett+in%3Atitle))
  - 0.25.72@master
  - 0.24.2586@release-26.05
  - 0.25.72@release-26.11

## Affected package maintainers

@purcell, @nyanloutre

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599315
