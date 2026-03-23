From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discourse Allows Unauthorized Access to Deleted Posts Index via Group Membership
Date: Mon, 23 Mar 2026 12:54:44 +0000
Message-ID: <502607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502607
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33428](https://nvd.nist.gov/vuln/detail/CVE-2026-33428)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0716)
- affected package maintainers: cc @talyz

## Description

Discourse is an open-source discussion platform. Prior to versions 2026.3.0-latest.1, 2026.2.1, and 2026.1.2, a non-staff user with elevated group membership could access deleted posts belonging to any user due to an overly broad authorization check on the deleted posts index endpoint. Versions 2026.3.0-latest.1, 2026.2.1, and 2026.1.2 contain a patch. No known workarounds are available.

Affected packages
- `discourse` (2025.12.2@nixos-25.11, 2025.12.2@nixos-unstable)
- `discourseAllPlugins` (2025.12.2@nixos-25.11, 2025.12.2@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/discourse/discourse/security/advisories/GHSA-frcw-p4mc-x6mp
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502607
