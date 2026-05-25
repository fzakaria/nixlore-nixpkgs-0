From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] insomnia: 12.2.0 -> 12.6.0
Date: Mon, 25 May 2026 17:36:20 +0000
Message-ID: <524112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524112
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation

Version bump for Insomnia from 12.2.0 to 12.6.0

##### Changelog

**Release notes:** https://github.com/Kong/insomnia/releases/tag/core@12.6.0

- Konnect sync integration (behind a feature flag) with proxy URL/regex, expressions, and nunjucks template sanitization
- Git Sync: credential validation and UX improvements, auto-resolve non-YAML conflicts to remote during merge, canonical repository output, fix for credential migration storage path
- Custom npm registry mirror setting for plugin installation (INS-1269)
- Default user-agent for cURL imports (INS-2416)
- Open request/folder in tab with middle mouse button
- Pin/unpin support for WebSocket and Socket.IO requests
- Database refactor: move model migrate and initModel to the database layer
- Fixes for view transition errors, sentry promise errors, cookie schema expiration handling, and mock route error reporting

##### Checklist

- [x] Built on platform(s): x86_64-linux
- ~~[ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)~~ N/A (no tests exist for insomnia)
- [x] Tested compilation of all packages that depend on this change using nixpkgs-review
- [x] Tested basic functionality of all binary files (usually in ./result/bin/)
- [x] Built on sandboxed environment
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

##### Notes

- Updated hashes for all platforms (x86_64-linux, x86_64-darwin, aarch64-darwin)
- Package builds successfully and binary executes
- Application reports correct version: 12.6.0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524112
base-commit: 9a7be82c175352aa44625084827b9bdc8669bad2
