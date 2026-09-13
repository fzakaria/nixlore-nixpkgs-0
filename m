From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freeciv: security issues < 3.2.6
Date: Sun, 13 Sep 2026 10:16:23 +0000
Message-ID: <562845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562845
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2564)

## [CVE-2026-90557](https://nvd.nist.gov/vuln/detail/CVE-2026-90557)

**6.9 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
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
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**Freeciv 3.1.0 through 3.2.5 Out-of-Bounds Read via Savegame**
Freeciv versions 3.1.0 through 3.2.5 contain an out-of-bounds read vulnerability in sg_load_player_unit() when processing savegame files with invalid unit activity indices. An attacker can craft a malicious savegame file with an out-of-range activity index that bypasses bounds checking and causes a crash or limited heap memory exposure when loaded.

### References

- [Patch Commit](https://github.com/freeciv/freeciv/commit/ef0c76c2765fe383140eb1a70dbea1228844152e) (`patch`)
- https://github.com/freeciv/freeciv (`product`)
- https://redmine.freeciv.org/issues/2162 (`issue-tracking`)
- https://github.com/freeciv/freeciv/blob/R3_2_5/server/savegame/savegame3.c#L6108 (`technical-description`)
- [freeciv R3_2_6 Release Notes](https://github.com/freeciv/freeciv/releases/tag/R3_2_6) (`release-notes`)
- https://github.com/freeciv/freeciv/blob/R3_2_5/server/savegame/savegame2.c#L4282 (`technical-description`)
- [VulnCheck Advisory: Freeciv 3.1.0 through 3.2.5 Out-of-Bounds Read via Savegame](https://www.vulncheck.com/advisories/freeciv-3.1.0-through-3.2.5-out-of-bounds-read-via-savegame) (`third-party-advisory`)

### Affected packages

- `freeciv` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeciv+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
- `freeciv_qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeciv_qt+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
- `freeciv_gtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeciv_gtk+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
- `freeciv_sdl2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeciv_sdl2+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @nbp

## [CVE-2026-90556](https://nvd.nist.gov/vuln/detail/CVE-2026-90556)

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**Freeciv before 3.2.6 Heap Buffer Overflow via worklist_load**
Freeciv versions before 3.2.6 contain a heap buffer overflow in worklist_load() when processing savegame files with declared worklist lengths exceeding the fixed array bound of 64 elements. Attackers can craft malicious savegame files that write past the entries array into adjacent heap-allocated struct fields, potentially corrupting memory when a user or server operator loads the file.

### References

- [Patch Commit](https://github.com/freeciv/freeciv/commit/75ecde3e86ddf2fe775768450e9a290a4f4d4387) (`patch`)
- https://github.com/freeciv/freeciv (`product`)
- https://redmine.freeciv.org/issues/2161 (`issue-tracking`)
- https://github.com/freeciv/freeciv/blob/R3_2_5/server/savegame/savegame3.c#L964 (`technical-description`)
- [freeciv R3_2_6 Release Notes](https://github.com/freeciv/freeciv/releases/tag/R3_2_6) (`release-notes`)
- https://github.com/freeciv/freeciv/blob/R3_2_5/server/savegame/savegame2.c#L788 (`technical-description`)
- [VulnCheck Advisory: Freeciv before 3.2.6 Heap Buffer Overflow via worklist_load](https://www.vulncheck.com/advisories/freeciv-before-3.2.6-heap-buffer-overflow-via-worklist-load) (`third-party-advisory`)

### Affected packages

- `freeciv` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeciv+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
- `freeciv_qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeciv_qt+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
- `freeciv_gtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeciv_gtk+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
- `freeciv_sdl2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeciv_sdl2+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @nbp

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562845
