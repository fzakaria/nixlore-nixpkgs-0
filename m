From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DjVuLibre through 3.5.30.1 Infinite Loop via DjVuMessageLite::InsertArg
Date: Tue, 08 Dec 2026 16:05:04 +0000
Message-ID: <599452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599452
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3920)

## [CVE-2026-145799](https://tracker.security.nixos.org/suggestions/by-id/86436) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145799))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**DjVuLibre through 3.5.30.1 Infinite Loop via DjVuMessageLite::InsertArg**
DjVuLibre through 3.5.30.1 contains an infinite loop vulnerability in DjVuMessageLite::InsertArg() that allows attackers to cause denial of service via crafted DjVu files. Attackers can embed an INCL chunk naming a missing component containing "%0!", causing ddjvuapi-based viewers and thumbnailers to hang at 100% CPU.

### References

- https://sourceforge.net/p/djvu/bugs/373/ (`issue-tracking`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/5099075399386c6878e29cc925003ca9c963d4ad/ (`patch`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/DjVuMessageLite.cpp (`technical-description`)
- [VulnCheck Advisory: DjVuLibre through 3.5.30.1 Infinite Loop via DjVuMessageLite::InsertArg](https://www.vulncheck.com/advisories/djvulibre-through-3.5.30.1-infinite-loop-via-djvumessagelite-insertarg) (`third-party-advisory`)

## Affected packages

- `djvulibre` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+djvulibre+in%3Atitle))
  - 3.5.30@master
  - 3.5.29@release-26.05
  - 3.5.30@release-26.11

## Affected package maintainers

@Anton-Latukha

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599452
