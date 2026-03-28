From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre has Server-Side Request Forgery in ebook viewer backend
Date: Sat, 28 Mar 2026 19:09:01 +0000
Message-ID: <504457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504457
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33205](https://nvd.nist.gov/vuln/detail/CVE-2026-33205)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0824)
- affected package maintainers: cc @pSub, @sempiternal-aurora

## Description

calibre is a cross-platform e-book manager for viewing, converting, editing, and cataloging e-books. Prior to version 9.6.0, a Server-Side Request Forgery vulnerability in the background-image endpoint of calibre e-book reader's web view allows an attacker to perform blind GET requests to arbitrary URLs and exfiltrate information out from the ebook sandbox. Version 9.6.0 patches the issue.

Affected packages
- `calibre` (8.14.0@nixos-25.11, 9.5.0@nixos-unstable)
- `pkgsRocm.calibre` (8.14.0@nixos-25.11, 9.5.0@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/kovidgoyal/calibre/security/advisories/GHSA-4926-v9px-wv7v
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504457
