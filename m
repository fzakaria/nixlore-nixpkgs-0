From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/53] [25.11] claude-code, claude-code-bin, vscode-extensions.anthropic.claude-code: backport to 2.1.80
Date: Mon, 23 Mar 2026 07:09:03 +0000
Message-ID: <502444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502444
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Backport of #501544 and all prerequisite commits to bring `claude-code`, `claude-code-bin`, and `vscode-extensions.anthropic.claude-code` up to date on `release-25.11`.

- **claude-code**: 2.1.25 -> 2.1.80
- **claude-code-bin**: introduced and updated to 2.1.80
- **vscode-extensions.anthropic.claude-code**: 2.1.25 -> 2.1.79

Includes structural changes that were missing from the release branch:
- Update script fixes
- Sandbox support (bubblewrap, socat, procps)
- Hardcoded `/bin/bash` shebang fixes
- Plugin auto-update support
- Installation check disabling

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested basic functionality of all binary files

---
GitHub: https://github.com/NixOS/nixpkgs/pull/502444
base-commit: 4590696c8693fea477850fe379a01544293ca4e2
