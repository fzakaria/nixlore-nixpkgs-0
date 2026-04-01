From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discourse: Vulnerability in discourse-subscriptions plugin allowing users to self-grant to higher tier subscriptions
Date: Wed, 01 Apr 2026 06:30:11 +0000
Message-ID: <505581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505581
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33074](https://nvd.nist.gov/vuln/detail/CVE-2026-33074)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0901)

## Description

Discourse is an open-source discussion platform. From versions 2026.1.0-latest to before 2026.1.3, 2026.2.0-latest to before 2026.2.2, and 2026.3.0-latest to before 2026.3.0, a user may be able to purchase a lower tier subscription but grant themselves the benefits that comes along with a higher tier subscription. This issue has been patched in versions 2026.1.3, 2026.2.2, and 2026.3.0.

Affected packages
- `discourse` (2026.1.2@nixos-25.11, 2026.1.2@nixos-unstable)
- `discourseAllPlugins` (2026.1.2@nixos-25.11, 2026.1.2@nixos-unstable)

## Additional comment
```
https://github.com/discourse/discourse/security/advisories/GHSA-9vg5-mp49-xghh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505581
