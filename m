From: "rydwhelchel" <rydwhelchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flow-control: 0.6.0 -> 0.7.2
Date: Sat, 14 Feb 2026 16:14:51 +0000
Message-ID: <490432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490432
X-GitHub-Login: rydwhelchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/neurocyte/flow/releases/tag/v0.7.2
Diff: https://github.com/neurocyte/flow/compare/v0.6.0...v0.7.2

Switch to --system flag for Zig dependencies to fix an issue with build-time code generation, apparently with uucode.

This flag seems to be the standard for Zig packages in nixpkgs. Ex. [Ghostty](https://github.com/NixOS/nixpkgs/blob/94dedf533c5c80c746268cfdd9909ca52666f489/pkgs/by-name/gh/ghostty/package.nix#L102-L104), [zf](https://github.com/NixOS/nixpkgs/blob/94dedf533c5c80c746268cfdd9909ca52666f489/pkgs/by-name/zf/zf/package.nix#L35-L37), [zig-zlint](https://github.com/NixOS/nixpkgs/blob/94dedf533c5c80c746268cfdd9909ca52666f489/pkgs/by-name/zi/zig-zlint/package.nix#L26-L29)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/490432
base-commit: 29c88d4dea1e56f5628d66430a4f1333520882fa
