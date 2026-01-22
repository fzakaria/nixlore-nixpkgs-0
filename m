From: "samemrecebi" <samemrecebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Thu, 22 Jan 2026 23:14:44 +0000
Message-ID: <482846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Derivation that builds [citron-emu](https://citron-emu.org/). Citron-emu is a fork of the now archived yuzu. Compared to other forks this one is still actively maintained and also displays a strong anti-piracy stance clearly stating the software is for running Nintendo Switch Homebrew games. [See FAQ](https://citron-emu.org/docs/faq)

The derevation comes as a mix of the repos [citron.nix](https://github.com/simonwjackson/citron.nix) by @simonwjackson and [citron-flake](https://github.com/Zempashi/citron-flake) by @Zempashi. I was not able to use what they have done but after some modifications to both of their work I was able to get it running.

Unlike the 2 previous implementations, the external dependency `nx_tbdb` is fetched direcly as the original build process also direcly fetches a URL using the cmake file. [See here](https://git.citron-emu.org/Citron/Emulator/src/branch/main/externals/nx_tzdb/CMakeLists.txt)

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/482846
base-commit: db80d5f73d9c286fc2603e546f44f1620d3f3de7
