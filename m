From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wordcraft: 0.6.1 -> 0.18.0
Date: Thu, 29 Oct 2026 10:39:05 +0000
Message-ID: <580457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580457
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
- https://github.com/storytold/wordcraft/releases/tag/v0.16.0
- https://github.com/storytold/wordcraft/releases/tag/v0.15.2
- https://github.com/storytold/wordcraft/releases/tag/v0.15.1
- https://github.com/storytold/wordcraft/releases/tag/v0.15.0
- https://github.com/storytold/wordcraft/releases/tag/v0.14.0
- https://github.com/storytold/wordcraft/releases/tag/v0.13.2
- https://github.com/storytold/wordcraft/releases/tag/v0.12.0
- https://github.com/storytold/wordcraft/releases/tag/v0.11.0
- https://github.com/storytold/wordcraft/releases/tag/v0.10.0
- https://github.com/storytold/wordcraft/releases/tag/v0.9.0
- https://github.com/storytold/wordcraft/releases/tag/v0.8.0
- https://github.com/storytold/wordcraft/releases/tag/v0.7.0
- Remove `copyDesktopItems` / `makeDesktopItem` (replaced by upstream desktop + mime)
- `craft-fonts` (`CRAFT_FONTS_DIR` / `CRAFT_FONTS_REQUIRED`)
- `craft-i18n` (`CRAFT_I18N_DIR` / `CRAFT_I18N_REQUIRED`; proofing + UI catalogs from 0.15+)
- `postPatch`: drop unused `egui` patches from `Cargo.toml` (`[[patch.unused]]`; breaks `cargo --offline` in the sandbox)
- `buildInputs = [ aws-lc ]` (`aws-lc-sys` system library override)
- `cargoTestFlags = ["--package=wordcraft-cli"]` (skip slow GPU / layout tests in CI)

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580457
base-commit: a1657eb44c00c33a1432a5fe89e77ae1924b8584
