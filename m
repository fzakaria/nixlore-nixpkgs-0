From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireshark: security issues < 4.6.7
Date: Thu, 09 Jul 2026 08:54:10 +0000
Message-ID: <539868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539868
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2098)

## [CVE-2026-15165](https://nvd.nist.gov/vuln/detail/CVE-2026-15165)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Heap-based Buffer Overflow in Wireshark**
TLS ECH decryptor crash in Wireshark 4.6.0 to 4.6.6 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-56.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21390

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
Affected package maintainers: cc @bjornfor, @fpletz

## [CVE-2026-15174](https://nvd.nist.gov/vuln/detail/CVE-2026-15174)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Heap-based Buffer Overflow in Wireshark**
Catapult DCT2000 protocol dissector crash in Wireshark 4.6.0 to 4.6.6 and 4.4.0 to 4.4.16 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-52.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21270

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
Affected package maintainers: cc @bjornfor, @fpletz

## [CVE-2026-15163](https://nvd.nist.gov/vuln/detail/CVE-2026-15163)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Loop with Unreachable Exit Condition ('Infinite Loop') in Wireshark**
Multiple protocol dissector infinite loops in Wireshark 4.6.0 to 4.6.6 and 4.4.0 to 4.4.16 allow denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-61.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21275
- https://gitlab.com/wireshark/wireshark/-/work_items/21277
- https://gitlab.com/wireshark/wireshark/-/work_items/21330
- https://gitlab.com/wireshark/wireshark/-/work_items/21383

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
Affected package maintainers: cc @bjornfor, @fpletz

## [CVE-2026-15169](https://nvd.nist.gov/vuln/detail/CVE-2026-15169)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Heap-based Buffer Overflow in Wireshark**
UMTS FP protocol dissector crash in Wireshark 4.6.0 to 4.6.6 and 4.4.0 to 4.4.16 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-59.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21398

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
Affected package maintainers: cc @bjornfor, @fpletz

## [CVE-2026-15166](https://nvd.nist.gov/vuln/detail/CVE-2026-15166)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Stack-based Buffer Overflow in Wireshark**
IEEE 802.11 protocol dissector crash in Wireshark 4.6.0 to 4.6.6 and 4.4.0 to 4.4.16 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-57.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21391

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
Affected package maintainers: cc @bjornfor, @fpletz

## [CVE-2026-15172](https://nvd.nist.gov/vuln/detail/CVE-2026-15172)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Unchecked Input for Loop Condition in Wireshark**
FMP/NOTIFY protocol dissector crash in Wireshark 4.6.0 to 4.6.6 and 4.4.0 to 4.4.16 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-54.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21347

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
Affected package maintainers: cc @bjornfor, @fpletz

## [CVE-2026-15167](https://nvd.nist.gov/vuln/detail/CVE-2026-15167)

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

**Stack-based Buffer Overflow in Wireshark**
DBS Etherwatch file parser crash in Wireshark 4.6.0 to 4.6.6 and 4.4.0 to 4.4.16 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-62.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21352

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
Affected package maintainers: cc @bjornfor, @fpletz

## [CVE-2026-15170](https://nvd.nist.gov/vuln/detail/CVE-2026-15170)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Heap-based Buffer Overflow in Wireshark**
Z39.50 protocol dissector crash in Wireshark 4.6.0 to 4.6.6 and 4.4.0 to 4.4.16 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-58.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21397

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
Affected package maintainers: cc @bjornfor, @fpletz

## [CVE-2026-15168](https://nvd.nist.gov/vuln/detail/CVE-2026-15168)

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Use of Uninitialized Variable in Wireshark**
BLF file parser in Wireshark 4.6.0 to 4.6.6 and 4.4.0 to 4.4.16 allows possible information disclosure

### References

- https://www.wireshark.org/security/wnpa-sec-2026-60.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21361

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
Affected package maintainers: cc @bjornfor, @fpletz

## [CVE-2026-15171](https://nvd.nist.gov/vuln/detail/CVE-2026-15171)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**NULL Pointer Dereference in Wireshark**
SSH protocol dissector crash in Wireshark 4.6.0 to 4.6.6 and 4.4.0 to 4.4.16 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-55.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21378

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
Affected package maintainers: cc @bjornfor, @fpletz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539868
