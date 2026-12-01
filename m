From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CCExtractor MP4 AVC track parser mp4.c process_avc_sample out-of-bounds
Date: Tue, 01 Dec 2026 20:07:32 +0000
Message-ID: <596236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596236
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3733)

## [CVE-2026-138211](https://tracker.security.nixos.org/suggestions/by-id/80649) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-138211))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**CCExtractor MP4 AVC track parser mp4.c process_avc_sample out-of-bounds**
A vulnerability was identified in CCExtractor up to 0.96.6. This affects the function process_avc_sample of the file src/lib_ccx/mp4.c of the component MP4 AVC track parser. The manipulation leads to out-of-bounds read. It is possible to initiate the attack remotely. The exploit is publicly available and might be used. The identifier of the patch is 967feda5933c7b7587904df37d6ad99908a168e3. It is recommended to apply a patch to fix this issue.

### References

- [VDB-445080 | CCExtractor MP4 AVC track parser mp4.c process_avc_sample out-of-bounds](https://vuldb.com/vuln/445080) (`technical-description`, `vdb-entry`)
- [Submit #1071164 | CCExtractor 0.96.5, master commit d7eb132e15f4d1e2c40f4655349596b2b8f708de Out-of-bounds Read](https://vuldb.com/submit/1071164) (`third-party-advisory`)
- [VDB-445080 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/445080/cti) (`permissions-required`, `signature`)
- [CVE-2026-138211 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-138211) (`third-party-advisory`)
- https://github.com/CCExtractor/ccextractor/ (`product`)
- https://github.com/CCExtractor/ccextractor/pull/2453 (`issue-tracking`, `patch`)
- https://github.com/CCExtractor/ccextractor/issues/2449 (`issue-tracking`, `exploit`)
- https://github.com/CCExtractor/ccextractor/commit/967feda5933c7b7587904df37d6ad99908a168e3 (`patch`)

## Affected packages

- `ccextractor` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ccextractor+in%3Atitle))
  - 0.96.6@master
  - 0.94-unstable-2025-05-20@release-26.05
  - 0.96.6@release-26.11

## Affected package maintainers

@emilazy

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596236
