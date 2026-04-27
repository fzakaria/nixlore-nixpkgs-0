From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?bookserver_in_KDE_Arianna_before_26.04.1_allows_attackers_to_re?= =?utf-8?q?ad_=E2=80=A6?=
Date: Mon, 27 Apr 2026 08:36:30 +0000
Message-ID: <513913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513913
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42095](https://nvd.nist.gov/vuln/detail/CVE-2026-42095)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1260)
- affected package maintainers: cc @K900, @LunNova, @FRidh, @SuperSandro2000, @ttuegel, @peterhoeg, @mjm, @NickCao, @nyanloutre, @bkchr, @ilya-fedin

## Description

bookserver in KDE Arianna before 26.04.1 allows attackers to read files over a socket connection by guessing a URL.

## References

- https://kde.org/info/security/advisory-20260424-1.txt
- https://invent.kde.org/graphics/arianna/-/commit/485851d25de279a9d2711d3780443530e9851300
- https://invent.kde.org/graphics/arianna/-/commit/3cd56fce103ab62887c5592827d78a1197cd926a

**4.0 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `kdePackages.arianna` (25.08.3@nixos-25.11, 26.04.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513913
