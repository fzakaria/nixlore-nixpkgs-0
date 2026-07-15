From: "Anntoin" <Anntoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] keymapper: 5.3.1 -> 5.6.0
Date: Wed, 15 Jul 2026 21:05:03 +0000
Message-ID: <542364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542364
X-GitHub-Login: Anntoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Update keymapper from 5.3.1 to 5.6.0. Add anntoin as maintainer.

Changelog: https://github.com/houmain/keymapper/blob/5.6.0/CHANGELOG.md

Notable changes across 5.3.2 → 5.6.0:
- **5.6.0**: Timeouts in input expressions with `?` prefix (#372); tray menu sync fix on Linux (#370)
- **5.5.1**: xwayland detection robustness, tray icon fixes, keymapperd reconnection fix
- **5.5.0**: Mouse support on macOS (#228); `keymapperctl --type-stdin` (#356); action limit raised to 1024
- **5.4.2**: `keymapperctl --wait` timeout fix (#355)
- **5.4.1**: `Any` expression fix, empty string comparison fixes
- **5.4.0**: (see changelog)
- **5.3.2**: Concurrent output fix, empty strings in context filters

## Checklist

- [x] Tested using sandboxing
- [x] Built on platform(s): x86_64-linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change
- [x] Tested compilation of all pkgs that depend on this change using `nixpkgs-review`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Meets Nixpkgs contribution standards

## nixpkgs-review

```
1 package built:
keymapper
```

No broken dependents (keymapper is a leaf package).

## Additional notes

- `nix-build -A keymapper` succeeds
- All three binaries (`keymapper`, `keymapperctl`, `keymapperd`) execute correctly
- `nix fmt` passes clean
- No existing NixOS tests for this package

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542364
base-commit: ad7ce0fdb67ca4a7c47aed9319c7430b70d62b03
