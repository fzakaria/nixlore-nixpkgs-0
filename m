From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NULL Pointer Dereference in Wireshark
Date: Thu, 28 May 2026 18:10:09 +0000
Message-ID: <525293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525293
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-9759](https://nvd.nist.gov/vuln/detail/CVE-2026-9759)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1757)
- affected package maintainers: cc @fpletz, @bjornfor

## Description

ROHC protocol dissector crash in Wireshark 4.6.0 to 4.6.5 and 4.4.0 to 4.4.15 allows denial of service

## References

- https://www.wireshark.org/security/wnpa-sec-2026-51.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21243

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

Affected packages
- `tshark` (4.6.5@nixos-25.11, 4.6.5@nixos-unstable)
- `wireshark` (4.6.5@nixos-25.11, 4.6.5@nixos-unstable)
- `wireshark-qt` (4.6.5@nixos-25.11, 4.6.5@nixos-unstable)
- `wireshark-cli` (4.6.5@nixos-25.11, 4.6.5@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525293
