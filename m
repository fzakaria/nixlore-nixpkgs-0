From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_JetBrains_YouTrack_before_2025.3.119033_access_tokens_could_?= =?utf-8?q?be_exposed_=E2=80=A6?=
Date: Tue, 10 Feb 2026 09:39:53 +0000
Message-ID: <489020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489020
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25846](https://nvd.nist.gov/vuln/detail/CVE-2026-25846)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0216)
- affected package maintainers: cc @leona-ya, @balsoft

## Description

In JetBrains YouTrack before 2025.3.119033 access tokens could be exposed in Mailbox logs

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `youtrack` (2025.1.86199@nixos-25.11, 2025.1.86199@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489020
