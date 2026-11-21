From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: htslib: security issues < 1.22.3
Date: Sat, 21 Nov 2026 13:01:57 +0000
Message-ID: <591286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591286
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3589)

## [CVE-2026-62259](https://tracker.security.nixos.org/suggestions/by-id/76155) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-62259))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**HTSlib: Out-of-bounds read in HTSlib CRAM 4.0 reader due to improper validation of input**
HTSlib is a library for reading and writing bioinformatics file formats. Prior to 1.21.2, 1.22.3, 1.23.2, and 1.24, the experimental CRAM v4 functions cram_xpack_decode_char and cram_xrle_decode_char do not validate that attacker-controlled decode sizes remain within their expanded input arrays. Crafted CRAM data can therefore make either decoder read beyond the supplied input buffer, potentially disclosing process-state information or crashing the process through invalid memory access. This issue is fixed in versions 1.21.2, 1.22.3, 1.23.2, and 1.24.

### References

- [https://github.com/samtools/htslib/security/advisories/GHSA-hg3g-v57p-459q](https://github.com/samtools/htslib/security/advisories/GHSA-hg3g-v57p-459q) (`x_refsource_CONFIRM`)
- [https://github.com/samtools/htslib/pull/2046](https://github.com/samtools/htslib/pull/2046) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/76147edc658e5c19cbae52ececf5e3af81e8998a](https://github.com/samtools/htslib/commit/76147edc658e5c19cbae52ececf5e3af81e8998a) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/a1f929da9f207b099bfc1f5a74aee94fc0eeba6a](https://github.com/samtools/htslib/commit/a1f929da9f207b099bfc1f5a74aee94fc0eeba6a) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/a3e8dca14dcfdc6167281721ede6d6ecd3395bad](https://github.com/samtools/htslib/commit/a3e8dca14dcfdc6167281721ede6d6ecd3395bad) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.21.2](https://github.com/samtools/htslib/releases/tag/1.21.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.22.3](https://github.com/samtools/htslib/releases/tag/1.22.3) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.23.2](https://github.com/samtools/htslib/releases/tag/1.23.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.24](https://github.com/samtools/htslib/releases/tag/1.24) (`x_refsource_MISC`)

## [CVE-2026-62260](https://tracker.security.nixos.org/suggestions/by-id/75541) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-62260))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**HTSlib: Out-of-bounds read in HTSlib CRAM 3.x and 4.0 readers due to improper validation of input**
HTSlib is a library for reading and writing bioinformatics file formats. Prior to 1.21.2, 1.22.3, 1.23.2, and 1.24, the CRAM BETA decoder functions cram_beta_decode_long, cram_beta_decode_int, and cram_beta_decode_char, and the experimental CRAM v4 XPACK functions cram_xpack_decode_long and cram_xpack_decode_int, have bounds-checking flaws caused by integer overflow after a multiplication. The resulting incorrect bounds check can allow decoding to read beyond the supplied input buffer, potentially leaking process-state information or crashing the process. This issue is fixed in versions 1.21.2, 1.22.3, 1.23.2, and 1.24.

### References

- [https://github.com/samtools/htslib/security/advisories/GHSA-rjqv-xg3q-g423](https://github.com/samtools/htslib/security/advisories/GHSA-rjqv-xg3q-g423) (`x_refsource_CONFIRM`)
- [https://github.com/samtools/htslib/pull/2046](https://github.com/samtools/htslib/pull/2046) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/3eb519cd8a9be35275db46a439eb158e70fe4151](https://github.com/samtools/htslib/commit/3eb519cd8a9be35275db46a439eb158e70fe4151) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/3eef4aece30bc008b251e377085fc944d008d06a](https://github.com/samtools/htslib/commit/3eef4aece30bc008b251e377085fc944d008d06a) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/a3e8dca14dcfdc6167281721ede6d6ecd3395bad](https://github.com/samtools/htslib/commit/a3e8dca14dcfdc6167281721ede6d6ecd3395bad) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.21.2](https://github.com/samtools/htslib/releases/tag/1.21.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.22.3](https://github.com/samtools/htslib/releases/tag/1.22.3) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.23.2](https://github.com/samtools/htslib/releases/tag/1.23.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.24](https://github.com/samtools/htslib/releases/tag/1.24) (`x_refsource_MISC`)

## [CVE-2026-63390](https://tracker.security.nixos.org/suggestions/by-id/75827) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-63390))

**8.8 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**HTSlib: Heap buffer overflow in BCF reader due to improper validation of input.**
HTSlib is a library for reading and writing bioinformatics file formats. Prior to 1.21.2, 1.22.3, 1.23.2, and 1.24, the BCF reader can experience an integer overflow in a record-length check that verifies whether a record contains enough bytes for the expected number and size of stored items. A crafted BCF record can bypass this check, causing reads beyond the stored data and, in some cases, writes beyond the heap buffer when the reader sets the least significant bit of accessed bytes. Opening such a file can crash the process, corrupt data or heap structures, and may permit arbitrary code execution. This issue is fixed in versions 1.21.2, 1.22.3, 1.23.2, and 1.24.

### References

- [https://github.com/samtools/htslib/security/advisories/GHSA-2wm6-8hgm-7g92](https://github.com/samtools/htslib/security/advisories/GHSA-2wm6-8hgm-7g92) (`x_refsource_CONFIRM`)
- [https://github.com/samtools/htslib/pull/2047](https://github.com/samtools/htslib/pull/2047) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/00a30cdb8db1f5832eb58a799383a462c6b58cb3](https://github.com/samtools/htslib/commit/00a30cdb8db1f5832eb58a799383a462c6b58cb3) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/2713f39242f4afff5382aad5c1ba02abe12950cd](https://github.com/samtools/htslib/commit/2713f39242f4afff5382aad5c1ba02abe12950cd) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/3a3585dc844f7caad266bbec8d91e45c09c1dcd4](https://github.com/samtools/htslib/commit/3a3585dc844f7caad266bbec8d91e45c09c1dcd4) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.21.2](https://github.com/samtools/htslib/releases/tag/1.21.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.22.3](https://github.com/samtools/htslib/releases/tag/1.22.3) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.23.2](https://github.com/samtools/htslib/releases/tag/1.23.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.24](https://github.com/samtools/htslib/releases/tag/1.24) (`x_refsource_MISC`)

## [CVE-2026-62256](https://tracker.security.nixos.org/suggestions/by-id/75858) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-62256))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**HTSlib: Heap write overflow in HTSlib FASTA index handling**
HTSlib is a library for reading and writing bioinformatics file formats. Prior to 1.21.2, 1.22.3, 1.23.2, and 1.24, fai_retrieve does not verify that the line width recorded in a FASTA .fai index is greater than or equal to the number of bases per line. When the line width is exactly one less than the base count, retrieval allocates an undersized heap buffer and writes one byte beyond its end; larger discrepancies instead cause an allocation failure that is handled. This issue can corrupt heap memory and crash the process. This issue is fixed in versions 1.21.2, 1.22.3, 1.23.2, and 1.24.

### References

- [https://github.com/samtools/htslib/security/advisories/GHSA-4hjq-r829-8c8v](https://github.com/samtools/htslib/security/advisories/GHSA-4hjq-r829-8c8v) (`x_refsource_CONFIRM`)
- [https://github.com/samtools/htslib/pull/2008](https://github.com/samtools/htslib/pull/2008) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/4af640f9ffd7f1fac95a739df7f560e3e5557960](https://github.com/samtools/htslib/commit/4af640f9ffd7f1fac95a739df7f560e3e5557960) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/504fb841b70afb948f58089c3a4337ce875c1e52](https://github.com/samtools/htslib/commit/504fb841b70afb948f58089c3a4337ce875c1e52) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/567fd43c6ef938de53c98217f99336e3ce5a60ab](https://github.com/samtools/htslib/commit/567fd43c6ef938de53c98217f99336e3ce5a60ab) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/cdf22929aad8dde719c1b2070ad565ac9dd76c02](https://github.com/samtools/htslib/commit/cdf22929aad8dde719c1b2070ad565ac9dd76c02) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.21.2](https://github.com/samtools/htslib/releases/tag/1.21.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.22.3](https://github.com/samtools/htslib/releases/tag/1.22.3) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.23.2](https://github.com/samtools/htslib/releases/tag/1.23.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.24](https://github.com/samtools/htslib/releases/tag/1.24) (`x_refsource_MISC`)

## [CVE-2026-62258](https://tracker.security.nixos.org/suggestions/by-id/75901) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-62258))

**8.8 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**HTSlib: Stack write overflow in HTSlib CRAM decoder**
HTSlib is a library for reading and writing bioinformatics file formats. Prior to 1.21.2, 1.22.3, 1.23.2, and 1.24, the CRAM decoder validates the 254-character query-name limit only after decoding the name into a 1024-byte stack array. An attacker-controlled CRAM record can provide an overlong query name and overflow the local stack buffer before the later validation runs; all CRAM format versions are affected. Opening such a file can crash the process, corrupt stack data, and may permit arbitrary code execution. This issue is fixed in versions 1.21.2, 1.22.3, 1.23.2, and 1.24.

### References

- [https://github.com/samtools/htslib/security/advisories/GHSA-2jx2-wm7f-rv9m](https://github.com/samtools/htslib/security/advisories/GHSA-2jx2-wm7f-rv9m) (`x_refsource_CONFIRM`)
- [https://github.com/samtools/htslib/pull/2046](https://github.com/samtools/htslib/pull/2046) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/25278797c251a9af789382ecf5aa0c86f417bdf5](https://github.com/samtools/htslib/commit/25278797c251a9af789382ecf5aa0c86f417bdf5) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/df93e245f1b517aec86c69684fcb2faf5942c5c2](https://github.com/samtools/htslib/commit/df93e245f1b517aec86c69684fcb2faf5942c5c2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/f1d1bf835aaafa1e511996dcd49760c36f683b17](https://github.com/samtools/htslib/commit/f1d1bf835aaafa1e511996dcd49760c36f683b17) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.21.2](https://github.com/samtools/htslib/releases/tag/1.21.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.22.3](https://github.com/samtools/htslib/releases/tag/1.22.3) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.23.2](https://github.com/samtools/htslib/releases/tag/1.23.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.24](https://github.com/samtools/htslib/releases/tag/1.24) (`x_refsource_MISC`)

## [CVE-2026-62255](https://tracker.security.nixos.org/suggestions/by-id/76014) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-62255))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**HTSlib: Heap write overflow in HTSlib CRAM index handling**
HTSlib is a library for reading and writing bioinformatics file formats. Prior to 1.21.2, 1.22.3, 1.23.2, and 1.24, cram_index_load does not verify that the number of reference sequences in a CRAM .crai index does not exceed the CRAM header reference count. A malformed index can drive unbounded index-array allocation, and when the number of references in the index is within two of INT_MAX, the growth calculation can wrap, read beyond a heap buffer, and use the resulting value as a pointer for an unchecked memory write. Any region query can trigger the flaw, causing denial of service or memory corruption. This issue is fixed in versions 1.21.2, 1.22.3, 1.23.2, and 1.24.

### References

- [https://github.com/samtools/htslib/security/advisories/GHSA-28r7-prwc-hf5c](https://github.com/samtools/htslib/security/advisories/GHSA-28r7-prwc-hf5c) (`x_refsource_CONFIRM`)
- [https://github.com/samtools/htslib/pull/2029](https://github.com/samtools/htslib/pull/2029) (`x_refsource_MISC`, `exploit`)
- [https://github.com/samtools/htslib/commit/08fbbceefdfac073e768c1fce593181ca7379222](https://github.com/samtools/htslib/commit/08fbbceefdfac073e768c1fce593181ca7379222) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/57e1a0763c9a5f34a1d1ab9deb3a3ad2bd8fe11d](https://github.com/samtools/htslib/commit/57e1a0763c9a5f34a1d1ab9deb3a3ad2bd8fe11d) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/8a2394e63c9bdd758cc6a7de04c5e2ee7acc8e65](https://github.com/samtools/htslib/commit/8a2394e63c9bdd758cc6a7de04c5e2ee7acc8e65) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/924e21755d0b5db7a33f1920d20c0e441667d22f](https://github.com/samtools/htslib/commit/924e21755d0b5db7a33f1920d20c0e441667d22f) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.21.2](https://github.com/samtools/htslib/releases/tag/1.21.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.22.3](https://github.com/samtools/htslib/releases/tag/1.22.3) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.23.2](https://github.com/samtools/htslib/releases/tag/1.23.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.24](https://github.com/samtools/htslib/releases/tag/1.24) (`x_refsource_MISC`)

## [CVE-2026-62257](https://tracker.security.nixos.org/suggestions/by-id/76050) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-62257))

**8.8 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**HTSlib: Heap read and write overflow in HTSlib CRAM 4.0 decoder**
HTSlib is a library for reading and writing bioinformatics file formats. Prior to 1.21.2, 1.22.3, 1.23.2, and 1.24, the experimental CRAM v4 XPACK and XRLE decoders cache expanded block pointers at indexes beyond the 512-element slice->block_by_id array. An array index partially controlled by data in the input file first causes an out-of-bounds read to determine whether a block is cached; a null value then causes allocation of a block and an out-of-bounds pointer write to the same element. The invalid read may crash the process, while the write may corrupt heap state and could permit arbitrary code execution. This issue is fixed in versions 1.21.2, 1.22.3, 1.23.2, and 1.24.

### References

- [https://github.com/samtools/htslib/security/advisories/GHSA-6q7c-m967-9v37](https://github.com/samtools/htslib/security/advisories/GHSA-6q7c-m967-9v37) (`x_refsource_CONFIRM`)
- [https://github.com/samtools/htslib/pull/2020](https://github.com/samtools/htslib/pull/2020) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/pull/2046](https://github.com/samtools/htslib/pull/2046) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/a3e8dca14dcfdc6167281721ede6d6ecd3395bad](https://github.com/samtools/htslib/commit/a3e8dca14dcfdc6167281721ede6d6ecd3395bad) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/c0b50372ed133c650fa0a641607da5cde46bcd8c](https://github.com/samtools/htslib/commit/c0b50372ed133c650fa0a641607da5cde46bcd8c) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/commit/d66a77dbf8f52f7f44efd7929a28b94bbfc17f2f](https://github.com/samtools/htslib/commit/d66a77dbf8f52f7f44efd7929a28b94bbfc17f2f) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.21.2](https://github.com/samtools/htslib/releases/tag/1.21.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.22.3](https://github.com/samtools/htslib/releases/tag/1.22.3) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.23.2](https://github.com/samtools/htslib/releases/tag/1.23.2) (`x_refsource_MISC`)
- [https://github.com/samtools/htslib/releases/tag/1.24](https://github.com/samtools/htslib/releases/tag/1.24) (`x_refsource_MISC`)

## Affected packages

- `htslib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+htslib+in%3Atitle))
  - 1.24@master
  - 1.22@release-26.05

## Affected package maintainers

@mimame

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591286
