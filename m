From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsndfile WAV Parsing wavlike.c wavlike_subchunk_parse uninitialized variable
Date: Thu, 15 Oct 2026 07:01:39 +0000
Message-ID: <574302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574302
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3033)

## [CVE-2026-109828](https://tracker.security.nixos.org/suggestions/by-id/53655) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-109828))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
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
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**libsndfile WAV Parsing wavlike.c wavlike_subchunk_parse uninitialized variable**
A vulnerability was found in libsndfile up to 1.2.2. This issue affects the function wavlike_subchunk_parse of the file src/wavlike.c of the component WAV Parsing. Performing a manipulation results in use of uninitialized variable. Remote exploitation of the attack is possible. The exploit has been made public and could be used. The project was informed of the problem early through an issue report but has not responded yet.

### References

- [VDB-417466 | libsndfile WAV Parsing wavlike.c wavlike_subchunk_parse uninitialized variable](https://vuldb.com/vuln/417466) (`technical-description`, `vdb-entry`)
- [VDB-417466 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/417466/cti) (`permissions-required`, `signature`)
- [CVE-2026-109828 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-109828) (`third-party-advisory`)
- [Submit #1002209 | libsndfile b9103bd48b6c8fb517ae737fe3baee0c718b804c Use of Uninitialized Resource](https://vuldb.com/submit/1002209) (`third-party-advisory`)
- https://github.com/libsndfile/libsndfile/issues/1169 (`issue-tracking`, `exploit`)
- https://github.com/libsndfile/libsndfile/ (`product`)

## Affected packages

- `libsndfile` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsndfile+in%3Atitle+-%3E+in%3Atitle))
  - 1.2.2@master
  - 1.2.2@release-25.11
  - 1.2.2@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574302
