From: "Sharparam" <Sharparam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] filen-cli: 0.0.34 -> 0.0.36
Date: Sat, 21 Mar 2026 02:54:51 +0000
Message-ID: <501828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501828
X-GitHub-Login: Sharparam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting from v0.0.35, it uses bun to build instead of node and esbuild.

Release notes:
0.0.35: https://github.com/FilenCloudDienste/filen-cli/releases/tag/v0.0.35
0.0.36: https://github.com/FilenCloudDienste/filen-cli/releases/tag/v0.0.36

The current version of the CLI is sunsetting, [as per the notice at the bottom of the readme](https://github.com/FilenCloudDienste/filen-cli/tree/main?tab=readme-ov-file#sunsetting-filen-cli), with [the rust version](https://github.com/FilenCloudDienste/filen-rs/tree/main/filen-cli) set to replace it when it's ready. So this is likely the last version to release before the Rust replacement.

I don't have any `aarch64-linux` or `x86_64-darwin` machines, so I cannot test the build on there to get the necessary hashes for `outputHash`.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/501828
base-commit: 586cc552eb269c96a9a9a708ad2e651fba0d9cc6
