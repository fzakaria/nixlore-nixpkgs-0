From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stored XSS through a system message in Special:ApiSandbox
Date: Thu, 05 Feb 2026 15:37:13 +0000
Message-ID: <487304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487304
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-67477](https://nvd.nist.gov/vuln/detail/CVE-2025-67477)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0123)
- affected package maintainers: cc @SuperSandro2000, @gshipunov, @tanneberger, @astro

## Description

Improper Neutralization of Input During Web Page Generation (XSS or 'Cross-site Scripting') vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files resources/src/mediawiki.Special.Apisandbox/ApiSandboxLayout.Js.

This issue affects MediaWiki: from * before 1.44.3, 1.45.1.

Affected packages
- `mediawiki` (1.43.5@nixos-25.05, 1.45.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487304
