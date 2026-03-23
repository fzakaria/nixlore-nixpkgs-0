From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discourse has Unauthorized Post Data Exposure in discourse-user-notes
Date: Mon, 23 Mar 2026 13:02:12 +0000
Message-ID: <502632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502632
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-30889](https://nvd.nist.gov/vuln/detail/CVE-2026-30889)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0737)
- affected package maintainers: cc @talyz

## Description

Discourse is an open-source discussion platform. Prior to versions 2026.3.0-latest.1, 2026.2.1, and 2026.1.2, a moderator could exploit insufficient authorization checks to access metadata of posts they should not have permission to view. Versions 2026.3.0-latest.1, 2026.2.1, and 2026.1.2 contain a patch.

Affected packages
- `discourse` (2025.12.2@nixos-25.11, 2025.12.2@nixos-unstable)
- `discourseAllPlugins` (2025.12.2@nixos-25.11, 2025.12.2@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/discourse/discourse/security/advisories/GHSA-5qm9-r98f-g4mq
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502632
