From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux-pam: incomplete fix for cve-2025-6020
Date: Sat, 01 Nov 2025 21:20:56 +0000
Message-ID: <457637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457637
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-8941](https://nvd.nist.gov/vuln/detail/CVE-2025-8941)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2025-0009)
- affected package maintainers: cc `@jojosch`, `@sumnerevans`, `@NetaliDev`, `@sbourdeauducq`, `@mkg20001`, `@traxys`, `@dotlambda`, `@gshipunov`, `@tanneberger`, `@astro`, `@SuperSandro2000`, `@matthewbauer`, `@aanderse`, `@h7x4`, `@lockejan`, `@Samasaur1`, `@majiru`, `@wladmis`, `@mjm`, `@ttuegel`, `@LunNova`, `@ilya-fedin`, `@K900`, `@NickCao`, `@Kranzes`, `@XYenon`, `@peterhoeg`, `@philandstuff`, `@lukegb`, `@thiagokokada`, `@Flakebi`, `@Niols`, `@balsoft`, `@onny`, `@oddlama`, `@norpl`, `@Pandapip1`, `@happysalada`, `@avnik`, `@globin`, `@fpletz`, `@nlewo`, `@aneeshusa`, `@LordGrimmauld`, `@thoughtpolice`, `@ju1m`, `@ern775`, `@Guanran928`, `@lukego`, `@nagy`, `@Uthar`, `@7c6f434c`, `@hraban`, `@qknight`, `@alyssais`

## Description

A flaw was found in linux-pam. The pam_namespace module may improperly handle user-controlled paths, allowing local users to exploit symlink attacks and race conditions to elevate their privileges to root. This CVE provides a "complete" fix for CVE-2025-6020.

CVSS CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack vector (AV): LOCAL
- Attack complexity (AC): LOW
- Privileges required (PR): LOW
- User interaction (UI): NONE
- Scope (S): UNCHANGED
- Confidentiality impact (C): HIGH
- Integrity impact (I): HIGH
- Availability impact (A): HIGH

Affected packages
- `linux-pam`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457637
