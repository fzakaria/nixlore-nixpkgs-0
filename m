From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tautulli: Unauthenticated Path Traversal in `/newsletter/image/images` endpoint
Date: Tue, 31 Mar 2026 11:52:25 +0000
Message-ID: <505298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505298
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-31831](https://nvd.nist.gov/vuln/detail/CVE-2026-31831)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0857)
- affected package maintainers: cc @rhoriguchi

## Description

Tautulli is a Python based monitoring and tracking tool for Plex Media Server. Prior to version 2.17.0, the /newsletter/image/images API endpoint is vulnerable to path traversal, allowing unauthenticated attackers to read arbitrary files from the application server's filesystem. This issue has been patched in version 2.17.0.

Affected packages
- `tautulli` (2.16.0@nixos-25.11, 2.16.1@nixos-unstable)

## Additional comment
```
https://github.com/Tautulli/Tautulli/security/advisories/GHSA-xp55-2pf4-fv8m
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505298
