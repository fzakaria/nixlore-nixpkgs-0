From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_JetBrains_YouTrack_before_2025.3.121962_apps_were_able_to_se?= =?utf-8?q?nd_=E2=80=A6?=
Date: Fri, 27 Feb 2026 11:34:55 +0000
Message-ID: <494719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494719
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28193](https://nvd.nist.gov/vuln/detail/CVE-2026-28193)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0380)
- affected package maintainers: cc @leona-ya, @balsoft

## Description

In JetBrains YouTrack before 2025.3.121962 apps were able to send requests to the app permissions endpoint

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `youtrack` (2025.1.86199@nixos-25.11, 2025.3.121962@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494719
