From: "karitham" <karitham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] genqlient: init at 0.8.1-unstable-2026-08-25
Date: Sat, 03 Oct 2026 20:51:41 +0000
Message-ID: <569959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569959
X-GitHub-Login: karitham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds [genqlient](https://github.com/Khan/genqlient), a GraphQL client generator for Go.

The package pins upstream `main` at `8d029a3` as `0.8.1-unstable-2026-08-25` instead of the latest release `v0.8.1`, because the commits after the release include a deadlock fix I need. I will move it to a tagged release once upstream cuts one.

Built and tested on x86_64-linux:

- `nix-build -A genqlient`
- `nix-build lib/tests/maintainers.nix`
- ran the built binary on upstream's `example/` directory

The package expression and this PR description were prepared with OpenCode (DeepSeek V4.1 Flash) assistance, including automated review passes. Both commits carry an `Assisted-by:` trailer. I reviewed the changes, built the package, and tested the binary.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569959
base-commit: e4ee16e596bfe68c0681e1087323a4c9dde37ff9
