From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GPAC MP4Box box_code_base.c elng_box_read out-of-bounds
Date: Tue, 28 Apr 2026 13:01:13 +0000
Message-ID: <514412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514412
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-7135](https://nvd.nist.gov/vuln/detail/CVE-2026-7135)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1281)
- affected package maintainers: cc @thesn10, @mgdelacroix

## Description

A security flaw has been discovered in GPAC up to 26.03-DEV-rev105-g8f39a1eb3-master. Affected by this vulnerability is the function elng_box_read of the file src/isomedia/box_code_base.c of the component MP4Box. Performing a manipulation of the argument elng results in out-of-bounds read. The attack needs to be approached locally. The exploit has been released to the public and may be used for attacks. The patch is named cf6ac48c972eaaee2af270adc3f36615325deb3e. The affected component should be upgraded.

## References

- [VDB-359734 | GPAC MP4Box box_code_base.c elng_box_read out-of-bounds](https://vuldb.com/vuln/359734) (`vdb-entry`, `technical-description`)
- https://github.com/gpac/gpac/issues/3516 (`issue-tracking`, `exploit`)
- https://github.com/gpac/gpac/commit/cf6ac48c972eaaee2af270adc3f36615325deb3e (`patch`)

**5.3 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:L/E:P/RL:O/RC:C
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Exploit Code Maturity (E): Proof-of-Concept (P)
- Remediation Level (RL): Official Fix (O)
- Report Confidence (RC): Confirmed (C)

Affected packages
- `gpac` (2.4.0@nixos-25.11, 2.4.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514412
