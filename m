From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discourse-subscriptions plugin leaking stripe API key in multisite environment
Date: Wed, 01 Apr 2026 06:30:06 +0000
Message-ID: <505578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505578
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33073](https://nvd.nist.gov/vuln/detail/CVE-2026-33073)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0898)

## Description

Discourse is an open-source discussion platform. From versions 2026.1.0-latest to before 2026.1.3, 2026.2.0-latest to before 2026.2.2, and 2026.3.0-latest to before 2026.3.0, the discourse-subscriptions plugin leaks stripe API keys across sites in a multisite cluster resulting in the potential for stripe related information to be leaked across sites within the same multisite cluster. This issue has been patched in versions 2026.1.3, 2026.2.2, and 2026.3.0.

Affected packages
- `discourse` (2026.1.2@nixos-25.11, 2026.1.2@nixos-unstable)
- `discourseAllPlugins` (2026.1.2@nixos-25.11, 2026.1.2@nixos-unstable)

## Additional comment
```
https://github.com/discourse/discourse/security/advisories/GHSA-f866-8fcp-fgvv
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505578
