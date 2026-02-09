From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] solaar: 1.1.16 -> 1.1.19
Date: Mon, 09 Feb 2026 05:55:53 +0000
Message-ID: <488603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488603
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump solaar from 1.1.16 to 1.1.19
- Fix `preConfigure` substituteInPlace: upstream changed `getfacl` from absolute path `/usr/bin/getfacl` to bare command `"getfacl"` in a subprocess call list

Closes #486880

## Test plan
- [x] `nix-build -A solaar` succeeds
- [x] All 630 tests pass (30 skipped)
- [x] `solaar --version` outputs `solaar 1.1.19`
- [x] `nixfmt` passes

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488603
base-commit: 9db7a797bfc208c0b0a97cb652f14217a89ef09c
