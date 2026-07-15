From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imagemagick: security issues < 7.1.2-26
Date: Wed, 15 Jul 2026 06:33:46 +0000
Message-ID: <542101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542101
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2146)

## [CVE-2026-61861](https://nvd.nist.gov/vuln/detail/CVE-2026-61861)

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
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

**ImageMagick before 7.1.2-26 Use-After-Free in FormatMagickCaption**
ImageMagick before 7.1.2-26 contains a use-after-free vulnerability in the FormatMagickCaption method when memory allocation fails. Attackers can trigger memory allocation failures to cause a dangling pointer to reference freed memory, potentially enabling denial of service or code execution.

### References

- [GitHub Security Advisory (GHSA-qvxh-prvr-85w2)](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-qvxh-prvr-85w2) (`vendor-advisory`)
- [VulnCheck Advisory: ImageMagick before 7.1.2-26 Use-After-Free in FormatMagickCaption](https://www.vulncheck.com/advisories/imagemagick-before-26-use-after-free-in-formatmagickcaption) (`third-party-advisory`)

### Affected packages

- `imagemagick` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable
- `imagemagickBig` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagickBig+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable
- `imagemagick_light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick_light+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable

## [CVE-2026-56372](https://nvd.nist.gov/vuln/detail/CVE-2026-56372)

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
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
- Modified Attack Vector (MAV): Local (L)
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
- Exploit Maturity (E): Not Defined (X)

**ImageMagick - Heap Buffer Overflow Read via Unrecognized Magnify Method**
ImageMagick before 7.1.2-19 contains a heap buffer overflow vulnerability in the magnify operation that allows attackers to read out of bounds memory. An unrecognized magnify:method value triggers an out of bounds read, potentially exposing sensitive information or causing denial of service.

### References

- [GitHub Security Advisory (GHSA-8vfj-q2cp-5m5j)](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-8vfj-q2cp-5m5j) (`vendor-advisory`)
- [VulnCheck Advisory: ImageMagick - Heap Buffer Overflow Read via Unrecognized Magnify Method](https://www.vulncheck.com/advisories/imagemagick-heap-buffer-overflow-read-via-unrecognized-magnify-method) (`third-party-advisory`)

### Affected packages

- `imagemagick` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable
- `imagemagickBig` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagickBig+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable
- `imagemagick_light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick_light+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable

## [CVE-2026-61857](https://nvd.nist.gov/vuln/detail/CVE-2026-61857)

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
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

**ImageMagick before 7.1.2-26 Heap Use-After-Free via XMP**
ImageMagick before 7.1.2-26 contains a heap use-after-free vulnerability caused by missing null check when parsing XMP profiles. Attackers can craft malicious image files with specially crafted XMP data to trigger the vulnerability and cause application crashes.

### References

- [GitHub Security Advisory (GHSA-qh5g-q395-cx4j)](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-qh5g-q395-cx4j) (`vendor-advisory`)
- [VulnCheck Advisory: ImageMagick before 7.1.2-26 Heap Use-After-Free via XMP](https://www.vulncheck.com/advisories/imagemagick-before-26-heap-use-after-free-via-xmp) (`third-party-advisory`)

### Affected packages

- `imagemagick` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable
- `imagemagickBig` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagickBig+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable
- `imagemagick_light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick_light+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable

## [CVE-2026-61465](https://nvd.nist.gov/vuln/detail/CVE-2026-61465)

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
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
- Modified Attack Vector (MAV): Local (L)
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
- Exploit Maturity (E): Not Defined (X)

**ImageMagick before 7.1.2-26 Memory Allocation Policy Bypass**
ImageMagick before 7.1.2-26 and 6.9.13-51 is missing a check for the allowed memory allocation limit in matrix-backed operations such as -canny. An attacker can supply a crafted image that causes ImageMagick to allocate more memory than permitted by the configured policy, resulting in a denial of service.

### References

- [GitHub Security Advisory (GHSA-rvhp-75f6-9jqh)](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-rvhp-75f6-9jqh) (`vendor-advisory`)
- [VulnCheck Advisory: ImageMagick before 7.1.2-26 Memory Allocation Policy Bypass](https://www.vulncheck.com/advisories/imagemagick-before-26-memory-allocation-policy-bypass) (`third-party-advisory`)

### Affected packages

- `imagemagick` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable
- `imagemagickBig` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagickBig+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable
- `imagemagick_light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick_light+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable

## [CVE-2026-61858](https://nvd.nist.gov/vuln/detail/CVE-2026-61858)

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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
- Exploit Maturity (E): Not Defined (X)

**ImageMagick before 7.1.2-26 Policy Bypass via APNG encoder**
ImageMagick before 7.1.2-26 contains a policy bypass vulnerability in the APNG encoder and external delegates due to missing validation checks. Attackers can write files to disallowed paths by bypassing configured policy restrictions through the APNG encoding process.

### References

- [GitHub Security Advisory (GHSA-v3j6-27vc-7pw2)](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-v3j6-27vc-7pw2) (`vendor-advisory`)
- [VulnCheck Advisory: ImageMagick before 7.1.2-26 Policy Bypass via APNG encoder](https://www.vulncheck.com/advisories/imagemagick-before-26-policy-bypass-via-apng-encoder) (`third-party-advisory`)

### Affected packages

- `imagemagick` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable
- `imagemagickBig` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagickBig+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable
- `imagemagick_light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick_light+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable

## [CVE-2026-61870](https://nvd.nist.gov/vuln/detail/CVE-2026-61870)

**2.1 LOW** | CVSS:4.0/AV:L/AC:H/AT:P/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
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

**ImageMagick before 7.1.2-26 Memory Leak via VIFF Encoder**
ImageMagick before 7.1.2-26 contains a memory leak vulnerability in the VIFF encoder when memory allocation fails. Attackers can trigger allocation failures by processing specially crafted VIFF images to exhaust available memory and cause denial of service.

### References

- [GitHub Security Advisory (GHSA-m596-67p7-69wh)](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-m596-67p7-69wh) (`vendor-advisory`)
- [VulnCheck Advisory: ImageMagick before 7.1.2-26 Memory Leak via VIFF Encoder](https://www.vulncheck.com/advisories/imagemagick-before-26-memory-leak-via-viff-encoder) (`third-party-advisory`)

### Affected packages

- `imagemagick` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable
- `imagemagickBig` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagickBig+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable
- `imagemagick_light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick_light+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-24@nixos-26.05
  - 7.1.2-24@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542101
