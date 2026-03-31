From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tautulli: Unsanitized JSONP callback parameter allows cross-origin script injection and API key theft
Date: Tue, 31 Mar 2026 11:53:02 +0000
Message-ID: <505312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505312
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32275](https://nvd.nist.gov/vuln/detail/CVE-2026-32275)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0871)
- affected package maintainers: cc @rhoriguchi

## Description

Tautulli is a Python based monitoring and tracking tool for Plex Media Server. From version 1.3.10 to before version 2.17.0, an unsanitized JSONP callback parameter allows cross-origin script injection and API key theft. This issue has been patched in version 2.17.0.

Affected packages
- `tautulli` (2.16.0@nixos-25.11, 2.16.1@nixos-unstable)

## Additional comment
```
https://github.com/Tautulli/Tautulli/security/advisories/GHSA-95mg-wpqw-9qxh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505312
