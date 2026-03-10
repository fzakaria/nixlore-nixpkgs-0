From: "lveneris" <lveneris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] helium: init at 0.20.3
Date: Tue, 10 Mar 2026 15:58:06 +0000
Message-ID: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572
X-GitHub-Login: lveneris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picking up the torch from @AsterisMono in #450560 :)

> This PR experiments with building the Helium browser from source, leveraging the existing Nixpkgs infrastructure used for ungoogled-chromium.

Extra thanks to @dumbmoron for advice on builds and the user data directory, and to @ashisgreat22 for contributing the `update.mjs` modifications and the `helium-linux` patch additions.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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

## Extras

- [x] uses a different user data directory to chromium's (`net.imput.helium`)
- [x] version number aligns with helium's
- [x] update scripts modified to include helium

A [binary cache](https://app.cachix.org/cache/nix-helium) is available for this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498572
base-commit: 43e02651c2eebe73662cb69cc2ecd65d7c1c44a5
