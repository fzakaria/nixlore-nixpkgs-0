From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ghidra-extensions.ghidramcp: init at 1.4
Date: Sat, 28 Feb 2026 21:58:31 +0000
Message-ID: <495321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495321
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add `ghidra-extensions.ghidramcp` at upstream version `1.4`.
- Install the extension payload from the upstream release archive into Ghidra's extension directory.

Upstream release notes:
- https://github.com/LaurieWired/GhidraMCP/releases/tag/1.4

## Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test`.
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

## Testing
- `nix-shell --run treefmt`
- `nix-build -A ghidra-extensions.ghidramcp`
- `nix-build -E 'with import ./. {}; ghidra.withExtensions (p: [ p.ghidramcp ])'`

## Notes
- This package installs a Ghidra extension payload and does not expose standalone binaries in `result/bin`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/495321
base-commit: 0c3eea980910249d04642d529bf6d0db6e32cbbf
