From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] {opencode,opencode-desktop}: 1.4.11 -> 1.14.19
Date: Sun, 19 Apr 2026 23:06:04 +0000
Message-ID: <511588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511588
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [opencode](https://github.com/anomalyco/opencode) and opencode-desktop from 1.4.11 to 1.14.19.

Release notes: 
- https://github.com/anomalyco/opencode/releases/tag/v1.14.17
- https://github.com/anomalyco/opencode/releases/tag/v1.14.18
- https://github.com/anomalyco/opencode/releases/tag/v1.14.19

Upstream jumped version numbering from 1.4.x directly to 1.14.x (there is no 1.5 through 1.13).

### Notable build changes

**opencode:**
- Set `BUN_INSTALL_CACHE_DIR` to a temp directory during `node_modules` fetch to avoid impure cache access
- Added `--filter ./` and `--filter ./packages/shared` to `bun install` to match updated workspace layout

**opencode-desktop:**
- Switched from gtk3 to gtk4, matching upstream's Tauri 2.x migration
- Use `libappindicator` directly instead of the gtk3-specific variant

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511588
base-commit: 0412aed99878f3a08a163c52b432fbe463b5152d
