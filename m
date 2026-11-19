From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Seerr before 3.5.2 Unauthenticated Disk Exhaustion via /imageproxy Cache Keys
Date: Thu, 19 Nov 2026 11:03:43 +0000
Message-ID: <590373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590373
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3534)

## [CVE-2026-130874](https://tracker.security.nixos.org/suggestions/by-id/74347) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-130874))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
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

**Seerr before 3.5.2 Unauthenticated Disk Exhaustion via /imageproxy Cache Keys**
Seerr before 3.5.2 contains an uncontrolled resource consumption vulnerability that allows unauthenticated attackers to exhaust disk space through unnormalized /imageproxy cache keys. Attackers can request the same TMDB image using many equivalent dot-segment path spellings, storing unlimited duplicate copies that fill the shared SQLite configuration volume and break logins and requests.

### References

- [GitHub Security Advisory (GHSA-849x-56wc-5rrv)](https://github.com/seerr-team/seerr/security/advisories/GHSA-849x-56wc-5rrv) (`vendor-advisory`)
- https://github.com/seerr-team/seerr/commit/66d31daf315ed952b301d6cf1874f1f1b2eaf516 (`patch`)
- https://github.com/seerr-team/seerr/blob/v3.5.1/server/lib/imageproxy.ts#L337-L339 (`technical-description`)
- [VulnCheck Advisory: Seerr before 3.5.2 Unauthenticated Disk Exhaustion via /imageproxy Cache Keys](https://www.vulncheck.com/advisories/seerr-before-3.5.2-unauthenticated-disk-exhaustion-via-imageproxy-cache-keys) (`third-party-advisory`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `seerr` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+seerr+in%3Atitle))
  - 3.5.2@master
  - 3.2.0@release-26.05

## Affected package maintainers

@camillemndn, @fallenbagel

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590373
