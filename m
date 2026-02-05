From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alist vulnerable to Path Traversal in multiple file operation handlers
Date: Thu, 05 Feb 2026 15:15:52 +0000
Message-ID: <487278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487278
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25161](https://nvd.nist.gov/vuln/detail/CVE-2026-25161)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0103)
- affected package maintainers: cc @Moraxyc

## Description

Alist is a file list program that supports multiple storages, powered by Gin and Solidjs. Prior to version 3.57.0, the application contains path traversal vulnerability in multiple file operation handlers. An authenticated attacker can bypass directory-level authorisation by injecting traversal sequences into filename components, enabling unauthorised file removal, movement and copying across user boundaries within the same storage mount. This issue has been patched in version 3.57.0.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `alist` (3.45.0@nixos-25.11, 3.55.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/AlistGo/alist/security/advisories/GHSA-x4q4-7phh-42j9
Upstream patch: https://github.com/AlistGo/alist/commit/b188288525b9a35c76535139311e7c036dab057e
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487278
