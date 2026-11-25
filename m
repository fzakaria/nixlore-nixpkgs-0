From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Snes9x Save-State Screenshot Restoration snapshot.cpp S9xUnfreezeFromStream out-of-bounds
Date: Wed, 25 Nov 2026 07:45:35 +0000
Message-ID: <592901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592901
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3629)

## [CVE-2026-134856](https://tracker.security.nixos.org/suggestions/by-id/78077) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-134856))

**1.9 LOW** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Snes9x Save-State Screenshot Restoration snapshot.cpp S9xUnfreezeFromStream out-of-bounds**
A vulnerability was identified in Snes9x up to 1.63. The impacted element is the function S9xUnfreezeFromStream of the file snapshot.cpp of the component Save-State Screenshot Restoration. The manipulation leads to out-of-bounds read. The attack must be carried out locally. The exploit is publicly available and might be used. The project was informed of the problem early through an issue report but has not responded yet.

### References

- [VDB-442164 | Snes9x Save-State Screenshot Restoration snapshot.cpp S9xUnfreezeFromStream out-of-bounds](https://vuldb.com/vuln/442164) (`vdb-entry`, `technical-description`)
- [VDB-442164 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/442164/cti) (`signature`, `permissions-required`)
- [CVE-2026-134856 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-134856) (`third-party-advisory`)
- [Submit #1054757 | snes9x 1.63 / 1bcc369 Out-of-Bounds Read](https://vuldb.com/submit/1054757) (`third-party-advisory`)
- https://github.com/snes9xgit/snes9x/issues/1106 (`issue-tracking`)
- https://github.com/user-attachments/files/33880302/snes9x_snapshot_oob.zip (`exploit`)

## Affected packages

- `snes9x` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+snes9x+in%3Atitle))
  - 1.63@master
  - 1.63@release-26.05
- `snes9x-gtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+snes9x-gtk+in%3Atitle))
  - 1.63@master
  - 1.63@release-26.05

## Affected package maintainers

@thiagokokada, @qknight, @sugar700

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592901
