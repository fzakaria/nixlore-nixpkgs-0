From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Exiv2: Out-of-bounds read in CrwMap::decode0x0805
Date: Tue, 03 Mar 2026 07:29:46 +0000
Message-ID: <496114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496114
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25884](https://nvd.nist.gov/vuln/detail/CVE-2026-25884)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0493)
- affected package maintainers: cc @wegank

## Description

Exiv2 is a C++ library and a command-line utility to read, write, delete and modify Exif, IPTC, XMP and ICC image metadata. Prior to version 0.28.8, an out-of-bounds read was found. The vulnerability is in the CRW image parser. This issue has been patched in version 0.28.8.

Affected packages
- `exiv2` (0.28.7@nixos-25.11, 0.28.7@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/Exiv2/exiv2/security/advisories/GHSA-9mxq-4j5g-5wrp
Upstream patch: https://github.com/Exiv2/exiv2/commit/cbba4d206512fe63e12d164fdd1881562f072a9d
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496114
