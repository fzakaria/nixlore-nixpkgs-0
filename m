From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freeipmi: security issues < 1.6.19 (backport needed)
Date: Sat, 05 Sep 2026 11:11:50 +0000
Message-ID: <560166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560166
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2509)

## [CVE-2026-85505](https://nvd.nist.gov/vuln/detail/CVE-2026-85505)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**ipmi-oem in FreeIPMI before 1.6.19 has a stack-based buffer over-read …**
ipmi-oem in FreeIPMI before 1.6.19 has a stack-based buffer over-read in ipmi_oem_fujitsu_get_sel_entry_long_text in ipmi-oem/ipmi-oem-fujitsu.c when a BMC provides a short response, a different vulnerability than CVE-2026-50031 (which has different affected versions).

### References

- https://www.openwall.com/lists/oss-security/2026/08/28/5
- https://www.gnu.org/software/freeipmi/
- https://ftp.gnu.org/gnu/freeipmi/freeipmi-1.6.19.tar.gz

### Affected packages

- `freeipmi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeipmi+in%3Atitle+-%3E+in%3Atitle))
  - 1.6.17@nixos-26.05
  - 1.6.18@nixos-unstable
Affected package maintainers: cc @7c6f434c

## [CVE-2026-85508](https://nvd.nist.gov/vuln/detail/CVE-2026-85508)

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**ipmi-oem in FreeIPMI before 1.6.19 has a stack-based buffer overflow …**
ipmi-oem in FreeIPMI before 1.6.19 has a stack-based buffer overflow in _output_dell_system_info_cmc_ipv6_info in ipmi-oem/ipmi-oem-dell.c (cmc-ipv6-info subcommand to dell get-system-info).

### References

- https://www.openwall.com/lists/oss-security/2026/08/28/5
- https://www.gnu.org/software/freeipmi/
- https://ftp.gnu.org/gnu/freeipmi/freeipmi-1.6.19.tar.gz

### Affected packages

- `freeipmi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeipmi+in%3Atitle+-%3E+in%3Atitle))
  - 1.6.17@nixos-26.05
  - 1.6.18@nixos-unstable
Affected package maintainers: cc @7c6f434c

## [CVE-2026-85504](https://nvd.nist.gov/vuln/detail/CVE-2026-85504)

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**FreeIPMI before 1.6.19 has a stack-based buffer overflow in _ipmi_sel_oem_fujitsu_get_sel_entry_long_text …**
FreeIPMI before 1.6.19 has a stack-based buffer overflow in _ipmi_sel_oem_fujitsu_get_sel_entry_long_text in libfreeipmi/sel/ipmi-sel-string-fujitsu-irmc-common.c via malformed Fujitsu SEL long-text responses.

### References

- https://www.openwall.com/lists/oss-security/2026/08/28/5
- https://www.gnu.org/software/freeipmi/
- https://ftp.gnu.org/gnu/freeipmi/freeipmi-1.6.19.tar.gz

### Affected packages

- `freeipmi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeipmi+in%3Atitle+-%3E+in%3Atitle))
  - 1.6.17@nixos-26.05
  - 1.6.18@nixos-unstable
Affected package maintainers: cc @7c6f434c

## [CVE-2026-85509](https://nvd.nist.gov/vuln/detail/CVE-2026-85509)

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**FreeIPMI before 1.6.19 has a stack-based buffer overflow in _read_fru_data …**
FreeIPMI before 1.6.19 has a stack-based buffer overflow in _read_fru_data in libfreeipmi/fru/ipmi-fru.c when a BMC returns more bytes than requested.

### References

- https://www.openwall.com/lists/oss-security/2026/08/28/5
- https://www.gnu.org/software/freeipmi/
- https://ftp.gnu.org/gnu/freeipmi/freeipmi-1.6.19.tar.gz

### Affected packages

- `freeipmi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeipmi+in%3Atitle+-%3E+in%3Atitle))
  - 1.6.17@nixos-26.05
  - 1.6.18@nixos-unstable
Affected package maintainers: cc @7c6f434c

## [CVE-2026-85506](https://nvd.nist.gov/vuln/detail/CVE-2026-85506)

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**ipmi-oem in FreeIPMI before 1.6.19 has a stack-based buffer overflow …**
ipmi-oem in FreeIPMI before 1.6.19 has a stack-based buffer overflow in _get_dell_system_info_idrac_info in ipmi-oem/ipmi-oem-dell.c (idrac-info subcommand to dell get-system-info).

### References

- https://www.openwall.com/lists/oss-security/2026/08/28/5
- https://www.gnu.org/software/freeipmi/
- https://ftp.gnu.org/gnu/freeipmi/freeipmi-1.6.19.tar.gz

### Affected packages

- `freeipmi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeipmi+in%3Atitle+-%3E+in%3Atitle))
  - 1.6.17@nixos-26.05
  - 1.6.18@nixos-unstable
Affected package maintainers: cc @7c6f434c

## [CVE-2026-85507](https://nvd.nist.gov/vuln/detail/CVE-2026-85507)

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**ipmi-oem in FreeIPMI before 1.6.19 has a stack-based buffer overflow …**
ipmi-oem in FreeIPMI before 1.6.19 has a stack-based buffer overflow in _output_dell_system_info_cmc_info in ipmi-oem/ipmi-oem-dell.c (cmc-info subcommand to dell get-system-info).

### References

- https://www.openwall.com/lists/oss-security/2026/08/28/5
- https://www.gnu.org/software/freeipmi/
- https://ftp.gnu.org/gnu/freeipmi/freeipmi-1.6.19.tar.gz

### Affected packages

- `freeipmi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeipmi+in%3Atitle+-%3E+in%3Atitle))
  - 1.6.17@nixos-26.05
  - 1.6.18@nixos-unstable
Affected package maintainers: cc @7c6f434c

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560166
