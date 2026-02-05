From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediawiki: Stored i18n XSS exposed by security patch for T402077
Date: Thu, 05 Feb 2026 15:37:09 +0000
Message-ID: <487303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487303
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-11261](https://nvd.nist.gov/vuln/detail/CVE-2025-11261)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0122)
- affected package maintainers: cc @SuperSandro2000, @gshipunov, @tanneberger, @astro

## Description

Improper Neutralization of Input During Web Page Generation (XSS or 'Cross-site Scripting') vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files resources/src/mediawiki.Language/mediawiki.Language.Js.

This issue affects MediaWiki: from * before 1.39.15, 1.43.5, 1.44.2.

Affected packages
- `mediawiki` (1.43.5@nixos-25.05, 1.45.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487303
