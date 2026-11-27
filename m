From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libical 4.0.0 before 4.0.7 Infinite Loop via icalrecur_iterator_set_range
Date: Fri, 27 Nov 2026 13:55:41 +0000
Message-ID: <594136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594136
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3673)

## [CVE-2026-137080](https://tracker.security.nixos.org/suggestions/by-id/79224) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-137080))

**5.7 MEDIUM** | CVSS:4.0/AV:L/AC:H/AT:P/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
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

**libical 4.0.0 before 4.0.7 Infinite Loop via icalrecur_iterator_set_range**
libical 4.0.0 before 4.0.7 contains an infinite loop vulnerability in icalrecur_iterator_set_range() that allows attackers to cause denial of service by supplying crafted recurrence rules. Attackers can provide a calendar whose recurrence rule is iterated over a reverse range, causing the loop to never terminate and spin the calling thread at full CPU indefinitely.

### References

- https://github.com/libical/libical/pull/1458 (`patch`, `issue-tracking`)
- https://github.com/libical/libical/commit/0380a29f6fbfb2d23d5fe98b42edbb2353b04f63 (`patch`)
- https://github.com/libical/libical/pull/1510 (`patch`, `issue-tracking`)
- [libical v4.0.7 Release Notes](https://github.com/libical/libical/releases/tag/v4.0.7) (`release-notes`)
- https://github.com/libical/libical/blob/v4.0.6/src/libical/icalrecur.c#L4198 (`technical-description`)
- [VulnCheck Advisory: libical 4.0.0 before 4.0.7 Infinite Loop via icalrecur_iterator_set_range](https://www.vulncheck.com/advisories/libical-4.0.0-before-4.0.7-infinite-loop-via-icalrecur-iterator-set-range) (`third-party-advisory`)

## Affected packages

- `libical` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libical+in%3Atitle))
  - 3.0.20@master
  - 3.0.20@release-26.05
  - 3.0.20@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594136
