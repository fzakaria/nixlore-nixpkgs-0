From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SFTPGo has a Path Traversal and Permission Bypass via Path Normalization Discrepancy
Date: Sun, 15 Mar 2026 17:05:24 +0000
Message-ID: <500145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500145
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-30914](https://nvd.nist.gov/vuln/detail/CVE-2026-30914)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0653)
- affected package maintainers: cc @ryan4yin, @thenonameguy

## Description

SFTPGo is an open source, event-driven file transfer solution. In SFTPGo versions prior to 2.7.1, a path normalization discrepancy between the protocol handlers and the internal Virtual Filesystem routing can lead to an authorization bypass. An authenticated attacker can craft specific file paths to bypass folder-level permissions or escape the boundaries of a configured Virtual Folder. This vulnerability is fixed in 2.7.1.

Affected packages
- `sftpgo` (2.7.0@nixos-25.11, 2.7.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/drakkan/sftpgo/security/advisories/GHSA-x8qh-7475-c5mp
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500145
