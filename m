From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SOGo before 5.12.7, when PostgreSQL is used, allows SQL injection.
Date: Fri, 15 May 2026 13:52:28 +0000
Message-ID: <520458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520458
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-46445](https://nvd.nist.gov/vuln/detail/CVE-2026-46445)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1565)
- affected package maintainers: cc @jceb

## Description

SOGo before 5.12.7, when PostgreSQL is used, allows SQL injection.

## References

- https://www.sogo.nu/news/2026/sogo-v5127-released.html
- https://github.com/Alinto/sogo/pull/379/changes/1f7e5d2b2c2047c44a6a9e05f73c36491cb96d21
- https://www.mail-archive.com/debian-bugs-dist%40lists.debian.org/msg2100131.html

**7.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

Affected packages
- `sogo` (5.12.4@nixos-25.11, 5.12.7@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520458
