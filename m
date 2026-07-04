From: "Riventh" <Riventh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] teleport_18: 18.9.1 -> 18.9.2
Date: Sat, 04 Jul 2026 10:22:02 +0000
Message-ID: <538338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538338
X-GitHub-Login: Riventh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Update `teleport_18` from 18.9.1 to 18.9.2 (latest stable release, changelog: https://github.com/gravitational/teleport/releases/tag/v18.9.2).
- Add a new pinned `wasm-bindgen-cli_0_2_122` package, required because teleport 18.9.2's `Cargo.lock` pins `wasm-bindgen` to 0.2.122, and `wasm-pack` requires the CLI version to exactly match the crate version used in the build.

Closes #525751

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. (`nixosTests.teleport.minimal_18` and `nixosTests.teleport.basic_18` both pass)
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (`teleport version` reports `Teleport v18.9.2`)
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

Assisted-by: Claude Code (claude-sonnet-5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538338
base-commit: b626dd994a3ec6e5d621df0db22cda867135f8e8
