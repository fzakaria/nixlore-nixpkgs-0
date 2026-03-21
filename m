From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mole-cleaner: init at 1.31.0
Date: Sat, 21 Mar 2026 21:27:52 +0000
Message-ID: <502042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502042
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add `mole-cleaner` (https://github.com/tw93/Mole), a CLI tool to clean and optimize macOS systems.
- Package with `buildGoModule`, install runtime shell assets under `libexec`, wrap `mole`/`mo`, and place Go helpers as `analyze-go` and `status-go` to match upstream runtime layout.
- Add `lib.maintainers.IanHollow` and set `mole-cleaner` maintainer.
- Add auto-update support via `gitUpdater { rev-prefix = \"V\"; }` to follow upstream uppercase tags.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at `passthru.tests`
  - [x] Tests in `lib/tests` or `pkgs/test` for functions and core functionality (`nix-build lib/tests/maintainers.nix`)
- [ ] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` (`mole --help`, `mo --help`)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module
  - [ ] Module update: when the change is significant
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/502042
base-commit: 2128c6d78493aaadae7d93ea8ea1c2d65fc350b0
