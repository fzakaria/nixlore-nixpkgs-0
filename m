From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.cyclopts: 4.10.2 -> 4.16.0
Date: Mon, 27 Apr 2026 21:01:17 +0000
Message-ID: <514199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514199
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.description: Intuitive, easy CLIs based on Python type hints
meta.homepage: https://github.com/BrianPugh/cyclopts

Aside from upgrading the package, I have also enabled tests for completions in different shells (bash, zsh, fish)

Changelogs:
- https://github.com/BrianPugh/cyclopts/releases/tag/v4.11.0
- https://github.com/BrianPugh/cyclopts/releases/tag/v4.11.1
- https://github.com/BrianPugh/cyclopts/releases/tag/v4.11.2
- https://github.com/BrianPugh/cyclopts/releases/tag/v4.12.0
- https://github.com/BrianPugh/cyclopts/releases/tag/v4.13.0
- https://github.com/BrianPugh/cyclopts/releases/tag/v4.14.0
- https://github.com/BrianPugh/cyclopts/releases/tag/v4.14.1
- https://github.com/BrianPugh/cyclopts/releases/tag/v4.15.0
- https://github.com/BrianPugh/cyclopts/releases/tag/v4.16.0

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/514199
base-commit: debc92f2055b6717652b77b54fccb14a4473b71c
