From: "ozwaldorf" <ozwaldorf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lutgen-studio: 0.3.0 -> 0.4.0
Date: Thu, 14 May 2026 19:37:06 +0000
Message-ID: <520181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520181
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Lutgen Studio v0.4.0

### New default algorithm: Gaussian Blur

Gaussian Blur replaces Gaussian RBF as the default, matching the CLI. Returning users keep their previously selected algorithm; new sessions start on the faster default.

### Other improvements

- Export submenu with format selection on web
- Icons in menus and docs button in top bar
- Tooltips for remapper settings
- Zoom percentage display in statusline
- Visual feedback with dimmed image and spinner during processing
- Fallback to re-encode without transparency if encoding fails
- Sliders dynamically size based on drag value width, accounting for item spacing
- Fixed image panning behavior

### Bundled palettes:

- Added Evergarden palettes (fall, spring, summer, winter)
- Updated Evergarden palettes with newest colors

**Full Changelog**: https://github.com/ozwaldorf/lutgen-rs/compare/lutgen-studio-v0.3.0...lutgen-studio-v0.4.0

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
GitHub: https://github.com/NixOS/nixpkgs/pull/520181
base-commit: 6e8ee92bef60952cafa5043b5a13c1a496895671
