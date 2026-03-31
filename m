From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libarchive: libarchive: arbitrary code execution via integer overflow in iso9660 image processing
Date: Tue, 31 Mar 2026 11:53:47 +0000
Message-ID: <505329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505329
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5121](https://nvd.nist.gov/vuln/detail/CVE-2026-5121)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0888)
- affected package maintainers: cc @jcumming

## Description

A flaw was found in libarchive. On 32-bit systems, an integer overflow vulnerability exists in the zisofs block pointer allocation logic. A remote attacker can exploit this by providing a specially crafted ISO9660 image, which can lead to a heap buffer overflow. This could potentially allow for arbitrary code execution on the affected system.

Affected packages
- `libarchive` (3.8.4@nixos-25.11, 3.8.4@nixos-unstable)

## Additional comment
```
https://github.com/libarchive/libarchive/pull/2934
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505329
