From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] warp-terminal: 0.2025.09.24.08.11.stable_01 -> 0.2025.10.01.08.12.stable_02
Date: Sat, 04 Oct 2025 21:27:18 +0000
Message-ID: <448638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448638
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update warp-terminal to the latest stable release.

This PR updates the warp-terminal package to use the latest version available from the official releases.

**Depends on**: This PR is based on #448384 which migrates the maintainer handle from `realsnick` to `logger` for Ido Samuelson. This PR should be merged after #448384 is merged.

## Changes Made

- Updated from version `0.2025.09.24.08.11.stable_01` to `0.2025.10.01.08.12.stable_02`
- Added `logger` as maintainer (based on the maintainer migration from #448384)
- Updated all platform hashes (darwin, linux_x86_64, linux_aarch64)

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

## Testing Results

- **Build**: ✅ Successfully built on x86_64-linux
- **treefmt**: ✅ All files properly formatted (0 changes needed)
- **Update script**: ✅ Used official update script to fetch latest versions and hashes
- **Binary functionality**: ✅ Package builds and installs correctly

## Context

This is a routine update to the latest stable release of Warp terminal. The package uses the official update script which automatically fetches the latest version and calculates the correct hashes for all supported platforms. The maintainer addition is part of the broader maintainer handle migration described in #448384.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/448638
base-commit: f86361a4ddd8a5c00ea95152b3ffa55e6f0112c1
