From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mealie 3.22.0 through 3.32.0 SSRF via FlareSolverr Escalation
Date: Tue, 08 Dec 2026 14:16:37 +0000
Message-ID: <599343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599343
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3860)

## [CVE-2026-144594](https://tracker.security.nixos.org/suggestions/by-id/85290) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144594))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:L/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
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
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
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

**Mealie 3.22.0 through 3.32.0 SSRF via FlareSolverr Escalation**
Mealie 3.22.0 through 3.32.0 contains a server-side request forgery vulnerability that allows authenticated users to bypass safehttp address validation by triggering FlareSolverr escalation during recipe URL import. Attackers can serve a bot challenge or non-recipe page that redirects, navigates, or DNS-rebinds the FlareSolverr browser to internal addresses, reading responses back through imported recipe content.

### References

- https://github.com/mealie-recipes/mealie/blob/v3.32.0/mealie/pkgs/safehttp/fetch.py#L347-L354 (`technical-description`)
- https://github.com/mealie-recipes/mealie/blob/v3.32.0/mealie/pkgs/safehttp/flaresolverr.py#L36-L45 (`technical-description`)
- [VulnCheck Advisory: Mealie 3.22.0 through 3.32.0 SSRF via FlareSolverr Escalation](https://www.vulncheck.com/advisories/mealie-3.22.0-through-3.32.0-ssrf-via-flaresolverr-escalation) (`third-party-advisory`)
- https://github.com/mealie-recipes/mealie/blob/v3.32.0/mealie/services/scraper/recipe_scraper.py#L104-L112 (`technical-description`)

## Affected packages

- `mealie` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mealie+in%3Atitle))
  - 3.31.0@master
  - 3.31.0@release-26.05
  - 3.31.0@release-26.11

## Affected package maintainers

@Eschguy, @litchipi, @anoadragon453

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599343
