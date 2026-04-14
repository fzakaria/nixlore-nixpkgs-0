From: "znd4" <znd4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] television: add shell init scripts
Date: Tue, 14 Apr 2026 15:08:16 +0000
Message-ID: <509998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509998
X-GitHub-Login: znd4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add shell init scripts (bash, fish, zsh) to the television package via `installShellCompletion`
- These scripts provide keybindings (`Ctrl+T` for smart autocomplete, `Ctrl+R` for shell history) and helper functions
- Uses `HOME=$TMPDIR` during postInstall to avoid read-only filesystem errors (same pattern as `_1password-cli`)

## Test plan
- [x] Built locally on aarch64-darwin
- [x] Verified `share/fish/vendor_completions.d/tv.fish`, `share/bash-completion/completions/tv.bash`, and `share/zsh/site-functions/_tv` are present and non-empty
- [x] End-to-end tested via home-manager with fish shell — completions loaded successfully

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509998
base-commit: ebc4a6af7774139ab4f746b35308781155dd9ada
