From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/README: Use one set of guidelines for `pname`s, attribute names and filenames
Date: Mon, 06 Apr 2026 13:35:27 +0000
Message-ID: <507275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507275
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal of this change is to hopefully make it easier for contributors to follow Nixpkgs’s guidelines for naming packages. It was inspired by [this NixOS Discourse thread](https://discourse.nixos.org/t/are-spaces-and-dots-supposed-to-be-allowed-in-pname-values/76661?u=jasonyundt) where I was confused about Nixpkgs’s guidelines for naming packages.

Guidelines for naming packages were first added to Nixpkgs in 2009. At the time, each package had three different names: the value of the `name` attribute, the attribute name, and the filename. A different set of guidelines was added for each of the different names that packages had. It made sense to have different guidelines for each of the different names because each of the different types of names had different limitations. It’s now 2026. We still have different guidelines for three different different types of package names, but we’re no longer constrained by the same limitations that we were in 2009. At this point, there are very few technical limitations for each of the three different types of names. Additionally, the current sets of guidelines for each of the different types of names are all almost identical. As a result, I don’t think that it makes sense for use to have three different sets of guidelines for each of the three different types of names anymore.

See the commit message for details.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `9aac5dfe5a561ca3750683516e13b4d8626bc4e4`

---
### `x86_64-linux`

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/507275
base-commit: 678fd2430e5b502b5dce2fa779136396a9696b78
