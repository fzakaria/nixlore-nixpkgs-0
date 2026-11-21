From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OSGeo shapelib dbfopen.c DBFCloneEmpty null pointer dereference
Date: Sat, 21 Nov 2026 13:05:09 +0000
Message-ID: <591295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591295
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3596)

## [CVE-2026-133217](https://tracker.security.nixos.org/suggestions/by-id/76221) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-133217))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:X
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): Not Defined (X)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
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

**OSGeo shapelib dbfopen.c DBFCloneEmpty null pointer dereference**
A weakness has been identified in OSGeo shapelib up to 1.6.3. This vulnerability affects the function DBFCloneEmpty of the file dbfopen.c. This manipulation causes null pointer dereference. It is possible to launch the attack on the local host. Patch name: f79050a900d2a05529501b2b714b8f89067db071. It is recommended to apply a patch to fix this issue.

### References

- [VDB-440312 | OSGeo shapelib dbfopen.c DBFCloneEmpty null pointer dereference](https://vuldb.com/vuln/440312) (`vdb-entry`, `technical-description`)
- [VDB-440312 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/440312/cti) (`permissions-required`, `signature`)
- [CVE-2026-133217 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-133217) (`third-party-advisory`)
- [Submit #1045787 | shapelib  shapelib 6e3ac42 NULL Pointer Dereference](https://vuldb.com/submit/1045787) (`third-party-advisory`)
- https://github.com/OSGeo/shapelib/issues/196 (`issue-tracking`)
- https://github.com/OSGeo/shapelib/pull/197 (`issue-tracking`, `patch`)
- https://github.com/OSGeo/shapelib/commit/f79050a900d2a05529501b2b714b8f89067db071 (`patch`)
- https://github.com/OSGeo/shapelib/ (`product`)

## Affected packages

- `shapelib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+shapelib+in%3Atitle))
  - 1.6.3@master
  - 1.6.3@release-26.05

## Affected package maintainers

@sikmir, @nh2, @autra, @nialov, @willcohen, @imincik, @l0b0

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591295
