From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ghostfolio: Time-Based Blind SQL Injection in Manual Asset Import
Date: Sat, 07 Mar 2026 15:34:45 +0000
Message-ID: <497597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497597
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28785](https://nvd.nist.gov/vuln/detail/CVE-2026-28785)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0539)
- affected package maintainers: cc @Moraxyc

## Description

Ghostfolio is an open source wealth management software. Prior to version 2.244.0, by bypassing symbol validation, an attacker can execute arbitrary SQL commands via the getHistorical() method, potentially allowing them to read, modify, or delete sensitive financial data for all users in the database. This issue has been patched in version 2.244.0.

Affected packages
- `ghostfolio` (2.218.0@nixos-25.11, 2.246.0@nixos-unstable)

## Additional comment
```
NixOS Unstable fixed in https://github.com/NixOS/nixpkgs/pull/496350
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497597
