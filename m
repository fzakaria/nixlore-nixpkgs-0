From: "anntnzrb" <anntnzrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] just: 1.43.1 -> 1.44.1
Date: Tue, 09 Dec 2025 20:31:26 +0000
Message-ID: <469392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469392
X-GitHub-Login: anntnzrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Updates `just` command runner from version 1.43.1 to 1.44.1.

Also fixes the mdbook documentation build output path which changed in recent versions - the build directory no longer has an `html` subdirectory.

## Changes

- Version bump: 1.43.1 → 1.44.1
- Updated source hash and cargoHash
- Fixed documentation install path in postInstall

## Testing

- [x] Built package locally (`nix-build -A just`)
- [x] Verified binary works (`./result/bin/just --version` → 1.44.1)
- [x] Ran `nixpkgs-review wip` (building dependent packages)

## Links

- Upstream release: https://github.com/casey/just/releases/tag/1.44.1
- Changelog: https://github.com/casey/just/blob/1.44.1/CHANGELOG.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/469392
base-commit: 09ecae25ff3978940a1a21d1e097778449ca7661
