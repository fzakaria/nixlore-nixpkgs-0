From: "Jademalo" <Jademalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openrct2: add overrides for rct1/2 installation paths
Date: Fri, 03 Apr 2026 16:31:25 +0000
Message-ID: <506337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506337
X-GitHub-Login: Jademalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds two override options to set paths to an RCT1 and an RCT2 installation.

At present, a fresh install of `openrct2` requires manually setting `game_path = ""` in `config.ini`. This isn't particularly user friendly, and creates some reproducibility issues with configs. `home-manager` can't easily be used either since the config file needs to be modifiable by the game.

`openrct2` has a convenient pair of available flags, `--rct1-data-path=<str>` and `--rct2-data-path=<str>`. This pr adds a wrapper and options to set the paths to both an RCT and RCT2 install, allowing for them to be easily added to a configuration without needing to overwrite `config.ini`.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/506337
base-commit: 3c2717fdfa31c8ebc2ba16c74debec2992e15d52
