From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DjVuLibre through 3.5.30.1 Uncontrolled Recursion via DjVuDocument::process_threqs
Date: Tue, 08 Dec 2026 16:05:35 +0000
Message-ID: <599459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599459
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3927)

## [CVE-2026-145798](https://tracker.security.nixos.org/suggestions/by-id/86494) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145798))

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

**DjVuLibre through 3.5.30.1 Uncontrolled Recursion via DjVuDocument::process_threqs**
DjVuLibre through 3.5.30.1 contains an uncontrolled recursion vulnerability in DjVuDocument::process_threqs() that allows attackers to crash applications by supplying a corrupt TH44 thumbnail chunk. Attackers can trick users into opening or browsing a folder containing a crafted .djvu file, exhausting the stack and crashing viewers or thumbnailers like evince-thumbnailer.

### References

- https://sourceforge.net/p/djvu/bugs/372/ (`issue-tracking`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/68d71aaf9e07091cb7b7443b2dab91891e4d99b9/ (`patch`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/DjVuDocument.cpp (`technical-description`)
- [VulnCheck Advisory: DjVuLibre through 3.5.30.1 Uncontrolled Recursion via DjVuDocument::process_threqs](https://www.vulncheck.com/advisories/djvulibre-through-3.5.30.1-uncontrolled-recursion-via-djvudocument-process-threqs) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599459
