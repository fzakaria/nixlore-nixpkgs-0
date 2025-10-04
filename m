From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: realsnick -> logger
Date: Sat, 04 Oct 2025 00:32:54 +0000
Message-ID: <448384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448384
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR renames the maintainer handle from `realsnick` to `logger` and updates all package references accordingly.

This is a simple maintainer handle migration with no functional changes to any packages. The same maintainer (Ido Samuelson) will continue maintaining all affected packages, just with a shorter, simpler handle name.

### Changes Made:
- Renamed maintainer attribute from `realsnick` to `logger` in `maintainers/maintainer-list.nix`
- Applied formatting fixes to ensure proper alphabetical ordering
- Updated all package references in:
  - `pkgs/by-name/li/libusb1/package.nix`
  - `pkgs/by-name/fx/fxload/package.nix`
  - `pkgs/development/python-modules/openaiauth/default.nix`
  - `pkgs/os-specific/linux/lenovo-legion/app.nix`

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

### Testing Done:
- [x] Verified `builtins.hasAttr "logger"` returns `true`
- [x] Verified `builtins.hasAttr "realsnick"` returns `false`
- [x] Successfully built `fxload` package to test reference resolution
- [x] All maintainer references now point to the new `logger` handle
- [x] Applied formatting fixes with treefmt to pass CI linting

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
GitHub: https://github.com/NixOS/nixpkgs/pull/448384
base-commit: 27ac93958969b5f3dccd654b402599cf3de633ac
