From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lenovo-legion-app: 0.0.20 -> 0.0.21-unstable-2025-07-11
Date: Sat, 04 Oct 2025 20:59:20 +0000
Message-ID: <448630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448630
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update lenovo-legion-app to the latest commit from 2025-07-11.

This PR updates the lenovo-legion-app package to use the latest upstream commit, which includes bug fixes and improvements. Also adds the missing pillow dependency that was causing import errors.

**Depends on**: This PR is based on #448384 which migrates the maintainer handle from `realsnick` to `logger` for Ido Samuelson. This PR should be merged after #448384 is merged.

## Changes Made

- Updated from commit `19fef88dbbb077d99052e06f3cd9a3675e7bf3aa` (2025-04-01) to `f559df04cc0705b2b181dfd0404110a4d1d6e2a9` (2025-07-11)
- Added missing `pillow` dependency to fix Python import errors that prevented both CLI and GUI from starting
- Based on the `maintainer-update-realsnick-to-logger` branch from #448384 to include the maintainer name change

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## Testing Results

- **nixpkgs-review**: ✅ 13 packages built successfully, 2 packages marked broken (expected for older kernels)
- **treefmt**: ✅ All files properly formatted (0 changes needed)
- **Binary functionality**: ✅ Both `legion_cli --help` and `legion_gui --help` work correctly without Python import errors
- **Dependencies**: ✅ Fixed missing pillow dependency that was causing `ModuleNotFoundError: No module named 'PIL'`

## Context

The lenovo-legion-app package was updated from an older commit that was missing some dependencies. The upstream project has been actively maintained and this brings the package up to the latest stable point as of July 2025. The addition of the pillow dependency ensures that both the CLI and GUI applications can start and run without Python import errors.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/448630
base-commit: 1460643a5eb4df6628903bf30717e06c48a8fc27
