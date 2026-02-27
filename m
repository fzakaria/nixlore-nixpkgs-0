From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discourse has SQL injection in PM tag filtering
Date: Fri, 27 Feb 2026 11:42:59 +0000
Message-ID: <494770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494770
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27149](https://nvd.nist.gov/vuln/detail/CVE-2026-27149)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0428)
- affected package maintainers: cc @talyz

## Description

Discourse is an open source discussion platform. Prior to versions 2025.12.2, 2026.1.1, and 2026.2.0, SQL injection in PM tag filtering (`list_private_messages_tag`) allows bypassing tag filter conditions, potentially disclosing unauthorized private message metadata. Versions 2025.12.2, 2026.1.1, and 2026.2.0 patch the issue. No known workarounds are available.

Affected packages
- `discourse` (2025.12.1@nixos-25.11, 2025.12.1@nixos-unstable)
- `discourseAllPlugins` (2025.12.1@nixos-25.11, 2025.12.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/discourse/discourse/security/advisories/GHSA-m6qf-h49w-h38w
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494770
