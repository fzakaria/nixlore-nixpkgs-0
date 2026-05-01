From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improper Limitation of a Pathname to a Restricted Directory ('Path Traversal') in Wireshark
Date: Fri, 01 May 2026 12:27:35 +0000
Message-ID: <515421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515421
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5656](https://nvd.nist.gov/vuln/detail/CVE-2026-5656)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1313)

## Description

Profile import path traversal in Wireshark 4.6.0 to 4.6.4 and 4.4.0 to 4.4.14 allows denial of service and possible code execution

## References

- https://www.wireshark.org/security/wnpa-sec-2026-21.html
- [GitLab Issue #21115](https://gitlab.com/wireshark/wireshark/-/issues/21115) (`issue-tracking`, `permissions-required`)

**7.0 HIGH** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/515421
