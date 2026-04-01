From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby LSP has arbitrary code execution through branch setting
Date: Wed, 01 Apr 2026 06:56:29 +0000
Message-ID: <505599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505599
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34060](https://nvd.nist.gov/vuln/detail/CVE-2026-34060)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0914)

## Description

Ruby LSP is an implementation of the language server protocol for Ruby. Prior to Shopify.ruby-lsp version 0.10.2 and ruby-lsp version 0.26.9, the rubyLsp.branch VS Code workspace setting was interpolated without sanitization into a generated Gemfile, allowing arbitrary Ruby code execution when a user opens a project containing a malicious .vscode/settings.json. This issue has been patched in Shopify.ruby-lsp version 0.10.2 and ruby-lsp version 0.26.9.

Affected packages
- `ruby-lsp` (0.26.3@nixos-25.11, 0.26.3@nixos-unstable)
- `rubyPackages.ruby-lsp` (0.26.3@nixos-25.11, 0.26.3@nixos-unstable)
- `rubyPackages_3_1.ruby-lsp`
- `rubyPackages_3_2.ruby-lsp`
- `rubyPackages_3_3.ruby-lsp` (0.26.3@nixos-25.11, 0.26.3@nixos-unstable)
- `rubyPackages_3_4.ruby-lsp` (0.26.3@nixos-25.11, 0.26.3@nixos-unstable)
- `rubyPackages_4_0.ruby-lsp` (0.26.3@nixos-25.11, 0.26.3@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/Shopify/ruby-lsp/security/advisories/GHSA-c4r5-fxqw-vh93
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505599
