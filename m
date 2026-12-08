From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dynaconf 3.2.13 through 3.3.5 Information Disclosure via @format Object Traversal
Date: Tue, 08 Dec 2026 16:02:21 +0000
Message-ID: <599439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599439
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3909)

## [CVE-2026-144578](https://tracker.security.nixos.org/suggestions/by-id/85728) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144578))

**5.7 MEDIUM** | CVSS:4.0/AV:L/AC:H/AT:P/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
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
- Modified Attack Vector (MAV): Local (L)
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

**Dynaconf 3.2.13 through 3.3.5 Information Disclosure via @format Object Traversal**
Dynaconf 3.2.13 through 3.3.5 contains an object-graph traversal vulnerability in _format_formatter() that allows attackers who control settings values to access process internals via the env context. Attackers can inject @format values through environment variables or .env files that walk os.environ globals into sys.modules, exposing credentials and other settings wherever rendered.

### References

- https://github.com/dynaconf/dynaconf/blob/3.3.5/dynaconf/utils/parse_conf.py#L438-L460 (`technical-description`)
- https://github.com/dynaconf/dynaconf/blob/3.3.5/dynaconf/utils/parse_conf.py#L492-L494 (`technical-description`)
- [VulnCheck Advisory: Dynaconf 3.2.13 through 3.3.5 Information Disclosure via @format Object Traversal](https://www.vulncheck.com/advisories/dynaconf-3.2.13-through-3.3.5-information-disclosure-via-format-object-traversal) (`third-party-advisory`)

## Affected packages

- `python313Packages.dynaconf` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.dynaconf+in%3Atitle))
  - 3.2.13@master
  - 3.2.13@release-26.05
  - 3.2.13@release-26.11
- `python314Packages.dynaconf` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.dynaconf+in%3Atitle))
  - 3.2.13@master
  - 3.2.13@release-26.05
  - 3.2.13@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599439
