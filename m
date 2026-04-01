From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discourse: Category group moderators can perform actions on topics in restricted categories without read access
Date: Wed, 01 Apr 2026 06:29:58 +0000
Message-ID: <505573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505573
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32615](https://nvd.nist.gov/vuln/detail/CVE-2026-32615)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0893)
- affected package maintainers: cc @talyz

## Description

Discourse is an open-source discussion platform. From versions 2026.1.0-latest to before 2026.1.3, 2026.2.0-latest to before 2026.2.2, and 2026.3.0-latest to before 2026.3.0, category group moderators could perform privileged actions on topics inside private categories they did not have read access to. This issue has been patched in versions 2026.1.3, 2026.2.2, and 2026.3.0.

Affected packages
- `discourse` (2026.1.2@nixos-25.11, 2026.1.2@nixos-unstable)
- `discourseAllPlugins` (2026.1.2@nixos-25.11, 2026.1.2@nixos-unstable)

## Additional comment
```
https://github.com/discourse/discourse/security/advisories/GHSA-pr9m-5hpq-wc57
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505573
