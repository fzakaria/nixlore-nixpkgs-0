From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_JetBrains_YouTrack_before_2025.3.131383_high_privileged_user?= =?utf-8?q?_can_achieve_=E2=80=A6?=
Date: Sun, 19 Apr 2026 15:26:09 +0000
Message-ID: <511455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511455
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33392](https://nvd.nist.gov/vuln/detail/CVE-2026-33392)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1186)
- affected package maintainers: cc @leona-ya, @balsoft

## Description

In JetBrains YouTrack before 2025.3.131383 high privileged user can achieve RCE via sandbox bypass

## References

- https://www.jetbrains.com/privacy-security/issues-fixed/

**7.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `youtrack` (2025.1.86199@nixos-25.11, 2025.3.121962@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511455
