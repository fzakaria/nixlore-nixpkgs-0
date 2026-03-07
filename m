From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypdf: Inefficient decoding of ASCIIHexDecode streams
Date: Sat, 07 Mar 2026 15:31:18 +0000
Message-ID: <497595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497595
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28804](https://nvd.nist.gov/vuln/detail/CVE-2026-28804)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0537)
- affected package maintainers: cc @javaes

## Description

pypdf is a free and open-source pure-python PDF library. Prior to version 6.7.5, an attacker who uses this vulnerability can craft a PDF which leads to long runtimes. This requires accessing a stream which uses the /ASCIIHexDecode filter. This issue has been patched in version 6.7.5.

Affected packages
- `python312Packages.pypdf` (6.6.0@nixos-25.11)
- `python313Packages.pypdf` (6.6.0@nixos-25.11, 6.7.0@nixos-unstable)
- `python314Packages.pypdf` (6.7.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497595
