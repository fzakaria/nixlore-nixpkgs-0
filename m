From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak affected by arbitrary file deletion on the host filesystem
Date: Wed, 08 Apr 2026 11:46:11 +0000
Message-ID: <507872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507872
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34079](https://nvd.nist.gov/vuln/detail/CVE-2026-34079)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0955)

## Description

Flatpak is a Linux application sandboxing and distribution framework. Prior to 1.16.4, the caching for ld.so removes outdated cache files without properly checking that the app controlled path to the outdated cache is in the cache directory. This allows Flatpak apps  to delete arbitrary files on the host. This vulnerability is fixed in 1.16.4.

## References

- [https://github.com/flatpak/flatpak/security/advisories/GHSA-p29x-r292-46pp](https://github.com/flatpak/flatpak/security/advisories/GHSA-p29x-r292-46pp) (`x_refsource_CONFIRM`)

Affected packages
- `flatpak` (1.16.2@nixos-25.11, 1.16.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507872
