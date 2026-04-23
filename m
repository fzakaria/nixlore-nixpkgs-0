From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypdf has possible long runtimes for wrong size values in cross-reference and object streams
Date: Thu, 23 Apr 2026 09:33:48 +0000
Message-ID: <512706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512706
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41168](https://nvd.nist.gov/vuln/detail/CVE-2026-41168)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1235)
- affected package maintainers: cc @javaes

## Description

pypdf is a free and open-source pure-python PDF library. An attacker who uses a vulnerability present in versions prior to 6.10.1 can craft a PDF which leads to long runtimes. This requires cross-reference streams with wrong large `/Size` values or object streams with wrong large `/N` values. This has been fixed in pypdf 6.10.1. As a workaround, one may apply the changes from the patch manually.

## References

- [https://github.com/py-pdf/pypdf/security/advisories/GHSA-jj6c-8h6c-hppx](https://github.com/py-pdf/pypdf/security/advisories/GHSA-jj6c-8h6c-hppx) (`x_refsource_CONFIRM`)
- [https://github.com/py-pdf/pypdf/pull/3733](https://github.com/py-pdf/pypdf/pull/3733) (`x_refsource_MISC`)
- [https://github.com/py-pdf/pypdf/commit/62338e9d36419cf193ccec7331784f45df1d70b3](https://github.com/py-pdf/pypdf/commit/62338e9d36419cf193ccec7331784f45df1d70b3) (`x_refsource_MISC`)
- [https://github.com/py-pdf/pypdf/releases/tag/6.10.1](https://github.com/py-pdf/pypdf/releases/tag/6.10.1) (`x_refsource_MISC`)

Affected packages
- `python312Packages.pypdf` (6.10.0@nixos-25.11)
- `python313Packages.pypdf` (6.10.0@nixos-25.11, 6.10.0@nixos-unstable)
- `python314Packages.pypdf` (6.10.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512706
