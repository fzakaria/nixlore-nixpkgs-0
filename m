From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] happy-coder: 0.11.2 -> 0.13.0
Date: Mon, 09 Feb 2026 04:47:30 +0000
Message-ID: <488591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488591
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump happy-coder from 0.11.2 to 0.13.0
- Update source and yarn dependency hashes

## Notable upstream changes
- Gemini backend support via ACP integration
- Session hook tracking for `--continue`/`--resume` support
- New `--claude-env` flag for custom environment variables

## Test plan
- [x] `nix-build -A happy-coder` succeeds
- [x] `happy --version` outputs `0.13.0`
- [x] `happy --help` works
- [x] `happy-mcp --help` works
- [x] `nixfmt` passes with no changes

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488591
base-commit: 7bd6073f45a843f92459a50d6cbbe72bcd94610a
