From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?KDE_Kleopatra_before_26.08.0_on_Windows_allows_local_users_to_?= =?utf-8?q?=E2=80=A6?=
Date: Wed, 22 Apr 2026 14:51:25 +0000
Message-ID: <512412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512412
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41527](https://nvd.nist.gov/vuln/detail/CVE-2026-41527)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1209)
- affected package maintainers: cc @nyanloutre, @K900, @ttuegel, @FRidh, @LunNova, @mjm, @NickCao, @ilya-fedin, @SuperSandro2000, @peterhoeg, @bkchr

## Description

KDE Kleopatra before 26.08.0 on Windows allows local users to obtain the privileges of a Kleopatra user, because there is an error in the mechanism (KUniqueService) for ensuring that only one instance is running.

## References

- https://commits.kde.org/kleopatra/73471abb92d99c56354adb582bfaec2764c22b79
- https://kde.org/info/security/advisory-20260408-1.txt

**6.9 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)

Affected packages
- `kdePackages.kleopatra` (25.08.3@nixos-25.11, 26.04.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512412
