From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WordPress Merge + Minify + Refresh plugin <= 2.14 - Cross Site Request Forgery (CSRF) vulnerability
Date: Fri, 23 Jan 2026 09:27:27 +0000
Message-ID: <482975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482975
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-24384](https://nvd.nist.gov/vuln/detail/CVE-2026-24384)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0079)

## Description

Cross-Site Request Forgery (CSRF) vulnerability in launchinteractive Merge + Minify + Refresh merge-minify-refresh allows Cross Site Request Forgery.This issue affects Merge + Minify + Refresh: from n/a through <= 2.14.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:L/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `wordpressPackages.plugins.merge-minify-refresh` (2.12@nixos-25.05, 2.12@nixos-unstable)

## Additional comment
```
Needs to be upgraded to 2.15: https://wordpress.org/plugins/merge-minify-refresh/#developers

Upstream fix: https://github.com/Launch-Interactive/Merge-Minify-Refresh/commit/653e114c01940c43c50418ae1489ad2ce23cbe04
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482975
