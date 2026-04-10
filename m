From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CVE-2026-3029
Date: Fri, 10 Apr 2026 15:44:05 +0000
Message-ID: <508654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508654
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-3029](https://nvd.nist.gov/vuln/detail/CVE-2026-3029)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1036)
- affected package maintainers: cc @sarahec

## Description

A path traversal and arbitrary file write vulnerability exist in the embedded get function in '_main_.py' in PyMuPDF version, 1.26.5.

## References

- http://github.com/pymupdf/PyMuPDF
- http://github.com/pymupdf/PyMuPDF/commit/603cafe38a183b8bab34f16d05043b4185d8d40a
- https://www.kb.cert.org/vuls/id/504749

Affected packages
- `python312Packages.pymupdf` (1.26.6@nixos-25.11)
- `python313Packages.pymupdf` (1.26.6@nixos-25.11, 1.27.1@nixos-unstable)
- `python314Packages.pymupdf` (1.27.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508654
