From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jj-fzf: 0.34.0 -> 0.37.0
Date: Mon, 09 Feb 2026 05:55:49 +0000
Message-ID: <488602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488602
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump jj-fzf from 0.34.0 to 0.37.0
- Update nix-preflight.patch to match new upstream version strings (jj 0.34 -> 0.37, fzf 0.65.2 -> 0.67.0)

Closes #484791

## Test plan
- [x] `nix-build -A jj-fzf` succeeds
- [x] `jj-fzf --version` outputs `jj-fzf 0.37.0`
- [x] `jj-fzf --help` works
- [x] `nixfmt` passes

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488602
base-commit: 9db7a797bfc208c0b0a97cb652f14217a89ef09c
