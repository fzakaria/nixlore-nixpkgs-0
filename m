From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adminer before 6.3.1 RCE via SQLite file: URI in check_sqlite_name()
Date: Tue, 08 Dec 2026 13:56:05 +0000
Message-ID: <599263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599263
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3789)

## [CVE-2026-145605](https://tracker.security.nixos.org/suggestions/by-id/86742) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145605))

**7.6 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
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
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**Adminer before 6.3.1 RCE via SQLite file: URI in check_sqlite_name()**
Adminer before 6.3.1 contains a remote code execution vulnerability that allows authenticated users to create arbitrary files by passing a file: URI database name that satisfies the check_sqlite_name() suffix check. Attackers can force the PDO_SQLite backend, create a .php file in the web root, and write PHP code via CREATE TABLE to execute commands as the web server user.

### References

- [GitHub Security Advisory (GHSA-5xfm-7vgj-3f39)](https://github.com/vrana/adminer/security/advisories/GHSA-5xfm-7vgj-3f39) (`exploit`, `vendor-advisory`)
- [VulnCheck Advisory: Adminer before 6.3.1 RCE via SQLite file: URI in check_sqlite_name()](https://www.vulncheck.com/advisories/adminer-before-6.3.1-rce-via-sqlite-file-uri-in-check-sqlite-name) (`third-party-advisory`)

## Affected packages

- `adminer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+adminer+in%3Atitle))
  - 6.3.1@master
  - 5.4.2@release-26.05
  - 6.3.0@release-26.11

## Affected package maintainers

@haskelious, @jtojnar

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599263
