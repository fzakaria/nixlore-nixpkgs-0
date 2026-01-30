From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] codex: 0.89.0 -> 0.92.0
Date: Fri, 30 Jan 2026 10:24:36 +0000
Message-ID: <485283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485283
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Update codex from 0.89.0 to 0.92.0.

### Changes
- Add build dependencies for `rama-boring-sys` which builds BoringSSL from source: `clang`, `cmake`, `gitMinimal`, `libclang`, `rustPlatform.bindgenHook`
- Add `NIX_CFLAGS_COMPILE` to suppress GCC `stringop-overflow` false positives in BoringSSL's `a_bitstr.cc`
- Add clang `character-conversion` warning suppression for darwin

### Testing
- [x] Built on x86_64-linux
- [x] Verified `codex --version` outputs `codex-cli 0.92.0`

### Related
- Supersedes/addresses issues in #483705

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

🤖 Generated with [Claude Code](https://claude.ai/code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485283
base-commit: ecfbbe0306b77bee58ecef3e621c53843308817f
