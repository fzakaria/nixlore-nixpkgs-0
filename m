From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypdf: Possible long runtimes for wrong size values in incremental mode
Date: Thu, 23 Apr 2026 09:34:45 +0000
Message-ID: <512719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512719
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41313](https://nvd.nist.gov/vuln/detail/CVE-2026-41313)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1248)
- affected package maintainers: cc @javaes

## Description

pypdf is a free and open-source pure-python PDF library. An attacker who uses a vulnerability present in versions prior to 6.10.2 can craft a PDF which leads to long runtimes. This requires loading a PDF with a large trailer `/Size` value in incremental mode. This has been fixed in pypdf 6.10.2. As a workaround, one may apply the changes from the patch manually.

## References

- [https://github.com/py-pdf/pypdf/security/advisories/GHSA-4pxv-j86v-mhcw](https://github.com/py-pdf/pypdf/security/advisories/GHSA-4pxv-j86v-mhcw) (`x_refsource_CONFIRM`)
- [https://github.com/py-pdf/pypdf/pull/3735](https://github.com/py-pdf/pypdf/pull/3735) (`x_refsource_MISC`)
- [https://github.com/py-pdf/pypdf/commit/c50a0104cf083356f7c7f5d61410466a57f5c88a](https://github.com/py-pdf/pypdf/commit/c50a0104cf083356f7c7f5d61410466a57f5c88a) (`x_refsource_MISC`)

Affected packages
- `python312Packages.pypdf` (6.10.0@nixos-25.11)
- `python313Packages.pypdf` (6.10.0@nixos-25.11, 6.10.0@nixos-unstable)
- `python314Packages.pypdf` (6.10.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512719
