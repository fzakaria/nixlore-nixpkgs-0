From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tandoor-recipes: 2.6.0 -> 2.6.4
Date: Mon, 30 Mar 2026 18:38:16 +0000
Message-ID: <505070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505070
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TandoorRecipes/recipes/releases/tag/2.6.4
Diff: https://github.com/TandoorRecipes/recipes/compare/2.6.0...2.6.4

Fixes:
[GHSA-x636-4jx6-xc4w](https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-x636-4jx6-xc4w)
[GHSA-8w8h-3pv2-3554](https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-8w8h-3pv2-3554)
[GHSA-xvmf-cfrq-4j8f](https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-xvmf-cfrq-4j8f)
[GHSA-9hhh-g2fc-r8x2](https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-9hhh-g2fc-r8x2)
[GHSA-v8x3-w674-55p5](https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-v8x3-w674-55p5)

ALLOWED_HOSTS must now be set to the hostname of the server inside of `services.tandoor-recipes.extraConfig`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/505070
base-commit: fd925917b825c58ac1b7afe92347a9741e6ad5f3
