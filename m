From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Artifex MuPDF Signature Locking pdf-xref.c free_char_list double free
Date: Thu, 22 Oct 2026 11:39:33 +0000
Message-ID: <577319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577319
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3132)

## [CVE-2026-112036](https://tracker.security.nixos.org/suggestions/by-id/57451) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-112036))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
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

**Artifex MuPDF Signature Locking pdf-xref.c free_char_list double free**
A vulnerability was detected in Artifex MuPDF up to 1.28.5. This impacts the function free_char_list of the file source/pdf/pdf-xref.c of the component Signature Locking. Performing a manipulation results in double free. The attack may be initiated remotely. The exploit is now public and may be used. The patch is named 3984925b660afb8a781ddf504021e91be1bc671e. To fix this issue, it is recommended to deploy a patch.

### References

- [VDB-421684 | Artifex MuPDF Signature Locking pdf-xref.c free_char_list double free](https://vuldb.com/vuln/421684) (`technical-description`, `vdb-entry`)
- [VDB-421684 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/421684/cti) (`signature`, `permissions-required`)
- [CVE-2026-112036 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-112036) (`third-party-advisory`)
- [Submit #1008495 | MuPDF 1.28.5 Double Free](https://vuldb.com/submit/1008495) (`third-party-advisory`)
- https://bugs.ghostscript.com/show_bug.cgi?id=709768 (`issue-tracking`)
- https://bugs.ghostscript.com/attachment.cgi?id=28609 (`exploit`)
- http://www.ghostscript.com/cgi-bin/findgit.cgi?3984925b660afb8a781ddf504021e91be1bc671e (`patch`, `broken-link`)
- https://artifex.com/ (`product`)

## Affected packages

- `mupdf` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mupdf+in%3Atitle+-%3E+in%3Atitle))
  - 1.27.2@master
  - 1.25.3@release-25.05
  - 1.27.2@release-25.11
  - 1.27.2@release-26.05
- `mupdf-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mupdf-headless+in%3Atitle+-%3E+in%3Atitle))
  - 1.27.2@master
  - 1.25.3@release-25.05
  - 1.27.2@release-25.11
  - 1.27.2@release-26.05

## Affected package maintainers

@fpletz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577319
