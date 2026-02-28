From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre Vulnerable to HTTP Response Header Injection
Date: Sat, 28 Feb 2026 10:30:29 +0000
Message-ID: <495148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495148
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27810](https://nvd.nist.gov/vuln/detail/CVE-2026-27810)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0485)
- affected package maintainers: cc @pSub

## Description

calibre is a cross-platform e-book manager for viewing, converting, editing, and cataloging e-books. Prior to version 9.4.0, an HTTP Response Header Injection vulnerability in the calibre Content Server allows any authenticated user to inject arbitrary HTTP headers into server responses via an unsanitized `content_disposition` query parameter in the `/get/` and `/data-files/get/` endpoints. All users running the calibre Content Server with authentication enabled are affected. The vulnerability is exploitable by any authenticated user and can also be triggered by tricking an authenticated victim into clicking a crafted link. Version 9.4.0 contains a fix for the issue.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:L/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `calibre` (8.14.0@nixos-25.11, 8.16.2@nixos-unstable)
- `pkgsRocm.calibre` (8.14.0@nixos-25.11, 8.16.2@nixos-unstable)
- `calibre-no-speech` (8.16.2@nixos-unstable)
- `pkgsRocm.calibre-no-speech` (8.16.2@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/kovidgoyal/calibre/security/advisories/GHSA-5fpj-fxw7-8grw
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495148
