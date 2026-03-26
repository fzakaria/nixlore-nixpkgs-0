From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] telegram-desktop: tg_owt: 0-unstable-2025-12-12 -> 0-unstable-2026-03-09
Date: Thu, 26 Mar 2026 00:35:58 +0000
Message-ID: <503544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503544
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

`tg_owt` was failing to build due to a missing `#include <cstring>`, which also made `telegram-desktop` unbuildable.
This updates `tg_owt` to `0-unstable-2026-03-09`, based on upstream [commit](https://github.com/desktop-app/tg_owt/commit/26068e29bfa8d74a9dc9c8f7f94172fafbc262b8), where the issue is already fixed.

Also [PR 165](https://github.com/desktop-app/tg_owt/pull/165) was closed and the issue was resolved in [PR 168](https://github.com/desktop-app/tg_owt/pull/168) and [PR 169](https://github.com/desktop-app/tg_owt/pull/168).

As part of the update, the downstream patches are removed because their fixes are now available upstream.

### Upstream references

- Missing include: Resolved upstream in:
  https://github.com/desktop-app/tg_owt/pull/172
- Abseil build: Discussed in:
  https://github.com/desktop-app/tg_owt/pull/165
- Abseil build: Resolved upstream in:
  https://github.com/desktop-app/tg_owt/pull/168
  https://github.com/desktop-app/tg_owt/pull/169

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
GitHub: https://github.com/NixOS/nixpkgs/pull/503544
base-commit: 6888853be89f967e466b1ce7c0e33b5a3526666a
