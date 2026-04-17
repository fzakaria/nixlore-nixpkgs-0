From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypdf: Manipulated XMP metadata entity declarations can exhaust RAM
Date: Fri, 17 Apr 2026 12:17:19 +0000
Message-ID: <510880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510880
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40260](https://nvd.nist.gov/vuln/detail/CVE-2026-40260)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1149)
- affected package maintainers: cc @javaes

## Description

pypdf is a free and open-source pure-python PDF library. In versions prior to 6.10.0, manipulated XMP metadata entity declarations can exhaust RAM. An attacker who exploits this vulnerability can craft a PDF which leads to large memory usage. This requires parsing the XMP metadata. This issue has been fixed in version 6.10.0.

## References

- [https://github.com/py-pdf/pypdf/security/advisories/GHSA-3crg-w4f6-42mx](https://github.com/py-pdf/pypdf/security/advisories/GHSA-3crg-w4f6-42mx) (`x_refsource_CONFIRM`)
- [https://github.com/py-pdf/pypdf/pull/3724](https://github.com/py-pdf/pypdf/pull/3724) (`x_refsource_MISC`)
- [https://github.com/py-pdf/pypdf/commit/b15a374e5ca648d4878e57c3b2c0551e7f8cc7f8](https://github.com/py-pdf/pypdf/commit/b15a374e5ca648d4878e57c3b2c0551e7f8cc7f8) (`x_refsource_MISC`)

Affected packages
- `python312Packages.pypdf` (6.9.2@nixos-25.11)
- `python313Packages.pypdf` (6.9.2@nixos-25.11, 6.9.2@nixos-unstable)
- `python314Packages.pypdf` (6.9.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510880
