From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Heap-based Buffer Overflow in Wireshark
Date: Fri, 01 May 2026 12:27:05 +0000
Message-ID: <515407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515407
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5402](https://nvd.nist.gov/vuln/detail/CVE-2026-5402)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1299)

## Description

TLS protocol dissector heap overflow in Wireshark 4.6.0 to 4.6.4 allows denial of service and possible code execution

## References

- https://www.wireshark.org/security/wnpa-sec-2026-14.html
- [GitLab Issue #21090](https://gitlab.com/wireshark/wireshark/-/issues/21090) (`issue-tracking`, `permissions-required`)
- https://gitlab.com/wireshark/wireshark/-/work_items/21090 (`exploit`)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `tshark` (4.6.4@nixos-25.11, 4.6.4@nixos-unstable)
- `wireshark` (4.6.4@nixos-25.11, 4.6.4@nixos-unstable)
- `wireshark-qt` (4.6.4@nixos-25.11, 4.6.4@nixos-unstable)
- `wireshark-cli` (4.6.4@nixos-25.11, 4.6.4@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515407
