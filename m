From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Postfix_before_3.8.16,_3.9_before_3.9.10,_and_3.10_before_3.10.?= =?utf-8?q?9_=E2=80=A6?=
Date: Wed, 06 May 2026 07:50:09 +0000
Message-ID: <517189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517189
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-43964](https://nvd.nist.gov/vuln/detail/CVE-2026-43964)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1400)
- affected package maintainers: cc @dotlambda, @nlewo

## Description

Postfix before 3.8.16, 3.9 before 3.9.10, and 3.10 before 3.10.9 sometimes allows a buffer over-read and process crash via an enhanced status code that lacks text after the third number.

## References

- https://www.mail-archive.com/postfix-announce@postfix.org/msg00110.html
- http://www.openwall.com/lists/oss-security/2026/05/04/30

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `postfix` (3.10.7@nixos-25.11, 3.11.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517189
