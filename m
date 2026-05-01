From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Buffer Over-read in Wireshark
Date: Fri, 01 May 2026 12:27:57 +0000
Message-ID: <515433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515433
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-6532](https://nvd.nist.gov/vuln/detail/CVE-2026-6532)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1325)

## Description

Kismet protocol dissector crash in Wireshark 4.6.0 to 4.6.4 and 4.4.0 to 4.4.14 allows denial of service

## References

- https://www.wireshark.org/security/wnpa-sec-2026-29.html
- [GitLab Issue #21129](https://gitlab.com/wireshark/wireshark/-/issues/21129) (`issue-tracking`, `permissions-required`)
- [GitLab Issue #21128](https://gitlab.com/wireshark/wireshark/-/issues/21128) (`issue-tracking`, `permissions-required`)
- https://gitlab.com/wireshark/wireshark/-/work_items/21129 (`exploit`)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `tshark` (4.6.4@nixos-25.11, 4.6.4@nixos-unstable)
- `wireshark` (4.6.4@nixos-25.11, 4.6.4@nixos-unstable)
- `wireshark-qt` (4.6.4@nixos-25.11, 4.6.4@nixos-unstable)
- `wireshark-cli` (4.6.4@nixos-25.11, 4.6.4@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515433
