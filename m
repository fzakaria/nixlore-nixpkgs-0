From: "Redster1" <Redster1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] claude-code: 2.0.10 -> 2.0.13
Date: Thu, 09 Oct 2025 18:31:32 +0000
Message-ID: <450387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450387
X-GitHub-Login: Redster1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
Update claude-code CLI and VSCode extension from version 2.0.10 to 2.0.13

### Changes
- Updated CLI package (`pkgs/by-name/cl/claude-code/package.nix`)
  - Version: 2.0.10 → 2.0.13
  - Updated source hash
- Updated VSCode extension (`pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix`)
  - Version: 2.0.10 → 2.0.13
  - Updated extension hash

### Testing
- [x] Built and tested CLI package successfully
- [x] Built and tested VSCode extension successfully
- [x] Version check passed for CLI

### Changelog
See https://www.npmjs.com/package/@anthropic-ai/claude-code?activeTab=versions for release notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450387
base-commit: 6ceaeed6744367052fb4411d4a9aaf5638018dee
