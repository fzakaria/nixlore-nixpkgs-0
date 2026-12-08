From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tablib through 3.11.0 TeX Injection via LaTeX Export Caption
Date: Tue, 08 Dec 2026 14:16:25 +0000
Message-ID: <599342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599342
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3859)

## [CVE-2026-144573](https://tracker.security.nixos.org/suggestions/by-id/85298) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144573))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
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

**tablib through 3.11.0 TeX Injection via LaTeX Export Caption**
Jazzband tablib through 3.11.0 contains a TeX injection vulnerability that allows attackers to inject TeX commands by supplying unescaped Dataset titles inserted into the LaTeX export caption. Attackers can embed control sequences like \input in JSON/YAML sheet titles or ODS/XLS sheet names to read local files when compiled, or execute commands if shell escape is enabled.

### References

- https://github.com/jazzband/tablib/pull/719 (`patch`, `issue-tracking`)
- https://github.com/jazzband/tablib/blob/v3.11.0/src/tablib/formats/_latex.py#L55 (`technical-description`)
- https://github.com/jazzband/tablib/blob/v3.11.0/src/tablib/formats/_latex.py#L116-L135 (`technical-description`)
- [VulnCheck Advisory: tablib through 3.11.0 TeX Injection via LaTeX Export Caption](https://www.vulncheck.com/advisories/tablib-through-3.11.0-tex-injection-via-latex-export-caption) (`third-party-advisory`)

## Affected packages

- `python313Packages.tablib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.tablib+in%3Atitle))
  - 3.10.0@master
  - 3.10.0@release-26.05
  - 3.10.0@release-26.11
- `python314Packages.tablib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.tablib+in%3Atitle))
  - 3.10.0@master
  - 3.10.0@release-26.05
  - 3.10.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599342
