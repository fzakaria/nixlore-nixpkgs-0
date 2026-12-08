From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.bleach: security issues <= 6.4.0
Date: Tue, 08 Dec 2026 14:21:16 +0000
Message-ID: <599355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599355
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3868)

## [CVE-2026-145194](https://tracker.security.nixos.org/suggestions/by-id/85338) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145194))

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

**Mozilla Bleach through 6.4.0 URI Scheme Sanitization Bypass via Object Data Attribute**
Bleach through 6.4.0 contains a cross-site scripting vulnerability because clean() omits URI protocol sanitization for the object data attribute and legacy codebase, classid, code, and archive attributes. When applications allow the object tag with data, attackers can supply javascript:, data:text/html, or file: URIs that bypass allowed protocols, loading attacker-controlled content for victims.

### References

- https://github.com/mozilla/bleach/blob/v6.4.0/CHANGES#L7-L9 (`release-notes`)
- https://github.com/mozilla/bleach/blob/v6.4.0/bleach/sanitizer.py#L556 (`technical-description`)
- [GitHub Security Advisory (GHSA-gj48-438w-jh9v)](https://github.com/mozilla/bleach/security/advisories/GHSA-gj48-438w-jh9v) (`related`, `exploit`, `vendor-advisory`)
- https://github.com/mozilla/bleach/blob/v6.4.0/bleach/_vendor/html5lib/filters/sanitizer.py#L525-L540 (`technical-description`)
- [VulnCheck Advisory: Mozilla Bleach through 6.4.0 URI Scheme Sanitization Bypass via Object Data Attribute](https://www.vulncheck.com/advisories/mozilla-bleach-through-6.4.0-uri-scheme-sanitization-bypass-via-object-data-attribute) (`third-party-advisory`)

## [CVE-2026-145193](https://tracker.security.nixos.org/suggestions/by-id/85843) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145193))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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
- Exploit Maturity (E): Not Defined (X)

**Mozilla Bleach through 6.4.0 ReDoS via linkify() URL_RE**
Mozilla Bleach through 6.4.0 contains an inefficient regular expression vulnerability in the URL_RE pattern used by linkify() that allows remote attackers to cause denial of service through quadratic backtracking. Attackers can submit long text containing runs of word characters without a valid URL to consume seconds of CPU per call and tie up worker processes.

### References

- https://github.com/mozilla/bleach/blob/v6.4.0/CHANGES#L7-L9 (`release-notes`)
- https://github.com/mozilla/bleach/blob/v6.4.0/bleach/linkifier.py#L412 (`technical-description`)
- https://github.com/mozilla/bleach/blob/v6.4.0/bleach/linkifier.py#L31-L56 (`technical-description`)
- [VulnCheck Advisory: Mozilla Bleach through 6.4.0 ReDoS via linkify() URL_RE](https://www.vulncheck.com/advisories/mozilla-bleach-through-6.4.0-redos-via-linkify-url-re) (`third-party-advisory`)

## Affected packages

- `python313Packages.bleach` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.bleach+in%3Atitle))
  - 6.4.0@master
  - 6.3.0@release-26.05
  - 6.4.0@release-26.11
- `python314Packages.bleach` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.bleach+in%3Atitle))
  - 6.4.0@master
  - 6.3.0@release-26.05
  - 6.4.0@release-26.11

## Affected package maintainers

@prikhi

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599355
