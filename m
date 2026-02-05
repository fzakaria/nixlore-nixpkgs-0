From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?mw.message(=E2=80=A6).parse()_doesn't_output_safe_HTML,_but_it'?= =?utf-8?q?s_being_used_as_if_it_does?=
Date: Thu, 05 Feb 2026 16:17:54 +0000
Message-ID: <487323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487323
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-67481](https://nvd.nist.gov/vuln/detail/CVE-2025-67481)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0130)
- affected package maintainers: cc @SuperSandro2000, @gshipunov, @tanneberger, @astro

## Description

Improper Neutralization of Input During Web Page Generation (XSS or 'Cross-site Scripting') vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files resources/src/mediawiki.JqueryMsg/mediawiki.JqueryMsg.Js.

This issue affects MediaWiki: from * before 1.39.16, 1.43.6, 1.44.3, 1.45.1.

Affected packages
- `mediawiki` (1.43.5@nixos-25.05, 1.45.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487323
