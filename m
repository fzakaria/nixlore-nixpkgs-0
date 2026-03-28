From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre has a path traversal vulnerability
Date: Sat, 28 Mar 2026 19:09:04 +0000
Message-ID: <504458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504458
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33206](https://nvd.nist.gov/vuln/detail/CVE-2026-33206)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0825)
- affected package maintainers: cc @pSub, @sempiternal-aurora

## Description

calibre is a cross-platform e-book manager for viewing, converting, editing, and cataloging e-books. Prior to version 9.6.0, a path traversal vulnerability exists in Calibre' handling of images in Markdown and other similar text-based files allowing an attacker to include arbitrary files from the file system into the converted book. Additionally, missing authentication and server-side request forgery in the background-image endpoint in the ebook reader web view allow the files to be exfiltrated without additional interaction. Version 9.6.0 contains a fix.

Affected packages
- `calibre` (8.14.0@nixos-25.11, 9.5.0@nixos-unstable)
- `pkgsRocm.calibre` (8.14.0@nixos-25.11, 9.5.0@nixos-unstable)
- `calibre-no-speech` (9.5.0@nixos-unstable)
- `pkgsRocm.calibre-no-speech` (9.5.0@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/kovidgoyal/calibre/security/advisories/GHSA-h3p4-m74f-43g6
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504458
