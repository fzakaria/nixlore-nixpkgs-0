From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphify 0.9.70 through 0.9.126 Local File Read via Fortran cpp Preprocessing
Date: Tue, 08 Dec 2026 16:00:33 +0000
Message-ID: <599429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599429
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3903)

## [CVE-2026-144587](https://tracker.security.nixos.org/suggestions/by-id/85700) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144587))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**graphify 0.9.70 through 0.9.126 Local File Read via Fortran cpp Preprocessing**
Graphify 0.9.70 through 0.9.126 contains a file disclosure vulnerability that allows attackers to read local host files by bypassing include-directive stripping in Fortran preprocessing. Malicious capital-F Fortran files can use #import, #include_next, line splices, comments, or bare CR line endings to make cpp inline files like credentials into graph.json and LLM context.

### References

- https://github.com/Graphify-Labs/graphify/blob/v0.9.126/graphify/extractors/fortran.py#L10-L70 (`technical-description`)
- [VulnCheck Advisory: graphify 0.9.70 through 0.9.126 Local File Read via Fortran cpp Preprocessing](https://www.vulncheck.com/advisories/graphify-0.9.70-through-0.9.126-local-file-read-via-fortran-cpp-preprocessing) (`third-party-advisory`)

## Affected packages

- `graphify` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+graphify+in%3Atitle))
  - 0.9.91@master
  - 0.9.91@release-26.11

## Affected package maintainers

@Stunkymonkey

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599429
