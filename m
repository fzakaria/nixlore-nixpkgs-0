From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CVE-2026-3308
Date: Wed, 01 Apr 2026 06:56:33 +0000
Message-ID: <505601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505601
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-3308](https://nvd.nist.gov/vuln/detail/CVE-2026-3308)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0916)
- affected package maintainers: cc @fpletz

## Description

An integer overflow vulnerability in 'pdf-image.c' in Artifex's MuPDF version 1.27.0 allows an attacker to maliciously craft a PDF that can trigger an integer overflow within the 'pdf_load_image_imp' function. This allows a heap out-of-bounds write that could be exploited for arbitrary code execution.

Affected packages
- `mupdf` (1.26.10@nixos-25.11, 1.27.0@nixos-unstable)
- `mupdf-headless` (1.26.10@nixos-25.11, 1.27.0@nixos-unstable)

## Additional comment
```
Patch: https://cgit.ghostscript.com/cgi-bin/cgit.cgi/mupdf.git/commit/?id=a26f0142e7d390d4a82c6e5ae0e312e07cc4ec85
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505601
