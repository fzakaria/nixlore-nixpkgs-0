From: "voidhartt" <voidhartt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixpeek: init at 0.1.0
Date: Sat, 30 May 2026 09:05:33 +0000
Message-ID: <525885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525885
X-GitHub-Login: voidhartt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add `nixpeek`, a terminal UI for searching Nix packages with an attrPath-first workflow.

## What changed

- Added `pkgs/by-name/ni/nixpeek/package.nix`
- Added maintainer entry `voidhartt` in `maintainers/maintainer-list.nix`
- Package source points to upstream release tag `v0.1.0`

## Source and version

- Upstream repository: https://github.com/voidhartt/NixPeek
- Upstream release: `v0.1.0`
- Packaged version: `0.1.0`

## Testing

Validated package build with:
```bash
nix build --impure --expr 'let pkgs = import <nixpkgs> {}; in pkgs.callPackage ./pkgs/by-name/ni/nixpeek/package.nix {}' --no-link
```
And runtime smoke check:
```bash
result/bin/nixpeek --help
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525885
base-commit: 12e9dc845f62465dd720ed6e3d6e102284e4073f
