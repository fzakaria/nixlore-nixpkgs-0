From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireshark: security issues < 4.6.9
Date: Wed, 30 Sep 2026 08:49:32 +0000
Message-ID: <568539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568539
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2823)

## [CVE-2026-96417](https://nvd.nist.gov/vuln/detail/CVE-2026-96417)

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
RF4CE protocol dissector crash in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-104.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21574

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @bjornfor, @fpletz

## [CVE-2026-95393](https://nvd.nist.gov/vuln/detail/CVE-2026-95393)

**4.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Heap-based Buffer Overflow in Wireshark**
CSN.1 protocol dissector crash in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-99.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21510 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

### Additional comment
```
Backport needed
```
## [CVE-2026-96418](https://nvd.nist.gov/vuln/detail/CVE-2026-96418)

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
TIFF protocol dissector infinite loop in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-107.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21565 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-95386](https://nvd.nist.gov/vuln/detail/CVE-2026-95386)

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
TTL file parser infinite loop in 4.6.0 to 4.6.8 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-94.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21501 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-96416](https://nvd.nist.gov/vuln/detail/CVE-2026-96416)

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
IEEE 802.11 protocol dissector crash in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-109.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21564 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-95388](https://nvd.nist.gov/vuln/detail/CVE-2026-95388)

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
Sharkd utility crash in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-101.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21545 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-95387](https://nvd.nist.gov/vuln/detail/CVE-2026-95387)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Heap-based Buffer Overflow in Wireshark**
SPDY protocol dissector crash in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-97.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21487 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-95391](https://nvd.nist.gov/vuln/detail/CVE-2026-95391)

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

**Use After Free in Wireshark**
ZigBee ZCL protocol dissector crash in 4.6.0 to 4.6.8 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-92.html
- https://gitlab.com/wireshark/wireshark/-/merge_requests/26096

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-96422](https://nvd.nist.gov/vuln/detail/CVE-2026-96422)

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

**Reachable Assertion in Wireshark**
Frame protocol metadissector crash in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-102.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21525 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-96419](https://nvd.nist.gov/vuln/detail/CVE-2026-96419)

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

**Improper Limitation of a Pathname to a Restricted Directory ('Path Traversal') in Wireshark**
Profile import crash in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service and possible code execution

### References

- https://www.wireshark.org/security/wnpa-sec-2026-106.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21553 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-96421](https://nvd.nist.gov/vuln/detail/CVE-2026-96421)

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

**Improperly Controlled Sequential Memory Allocation in Wireshark**
USB HID protocol dissector infinite loop and memory leak in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-103.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21566 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-96420](https://nvd.nist.gov/vuln/detail/CVE-2026-96420)

**4.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Buffer Over-read in Wireshark**
Toshiba file parser crash in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-105.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21541

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-96415](https://nvd.nist.gov/vuln/detail/CVE-2026-96415)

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
Catapult DCT2000 protocol dissector crash in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-110.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21589 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-95394](https://nvd.nist.gov/vuln/detail/CVE-2026-95394)

**4.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Unchecked Input for Loop Condition in Wireshark**
Microsoft Network Monitor file parser large loop in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-98.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21523 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-95390](https://nvd.nist.gov/vuln/detail/CVE-2026-95390)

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
PEAK CAN TRC file parser crash in 4.6.0 to 4.6.8 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-95.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21503 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-96423](https://nvd.nist.gov/vuln/detail/CVE-2026-96423)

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
X11 protocol dissector crash in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-108.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21563 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-95389](https://nvd.nist.gov/vuln/detail/CVE-2026-95389)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Heap-based Buffer Overflow in Wireshark**
SCTP protocol dissector crash in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-93.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21481 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @bjornfor

## [CVE-2026-95392](https://nvd.nist.gov/vuln/detail/CVE-2026-95392)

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

**Buffer Over-read in Wireshark**
MBIM protocol dissector crash in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-100.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21549
- https://gitlab.com/wireshark/wireshark/-/work_items/21550 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @bjornfor, @fpletz

## [CVE-2026-95395](https://nvd.nist.gov/vuln/detail/CVE-2026-95395)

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

**Missing Release of Memory after Effective Lifetime in Wireshark**
IEEE C37.118 Synchrophasor protocol dissector memory leak in 4.6.0 to 4.6.8 and 4.4.0 to 4.4.18 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-96.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21492 (`exploit`)

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @bjornfor, @fpletz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568539
