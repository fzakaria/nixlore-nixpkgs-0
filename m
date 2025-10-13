From: "shobu13" <shobu13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add package: Fladder
Date: Mon, 13 Oct 2025 14:49:01 +0000
Message-ID: <451694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451694
X-GitHub-Login: shobu13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add fladder package to nixpkgs
* package is usable in it's current state
  * personally use it daily without noticable bugs
* licensed under gpl3
* starred by over 900 peoples, so probably a correlated user base
* Package is actively developped an show plenty meaningfull commits in last weeks
* I uses this package daily and use nixos daily, and i'm willing to maintain it.

## Things done

Added a package.nix building the application based on appimage instead of flutter framework due to lack of flutter knowledge, loosely based on finamp packaging.  
Added myself as maintainer.
Built the binary using a flake and ported the code under package.nix

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/451694
base-commit: a1a83c715e442379fb0c084f1e0a2cffe3216e23
