From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improperly Controlled Sequential Memory Allocation in Wireshark
Date: Fri, 27 Feb 2026 09:06:15 +0000
Message-ID: <494650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494650
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-3201](https://nvd.nist.gov/vuln/detail/CVE-2026-3201)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0346)

## Description

USB HID protocol dissector memory exhaustion in Wireshark 4.6.0 to 4.6.3 and 4.4.0 to 4.4.13 allows denial of service

CVSS CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `tshark` (4.6.3@nixos-25.11, 4.6.3@nixos-unstable)
- `wireshark` (4.6.3@nixos-25.11, 4.6.3@nixos-unstable)
- `wireshark-qt` (4.6.3@nixos-25.11, 4.6.3@nixos-unstable)
- `wireshark-cli` (4.6.3@nixos-25.11, 4.6.3@nixos-unstable)

## Additional comment
```
Upstream advisory: https://www.wireshark.org/security/wnpa-sec-2026-05.html
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494650
