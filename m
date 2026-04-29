From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Wed, 29 Apr 2026 22:19:19 +0000
Message-ID: <514876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `TOPCOM`, `MemTailor`, `cohomCalg`, `Frobby`, `Mathic`, `Mathicgb`, and `Macaulay2`.  These are all tools for commutative algebra and algebraic geometry, and are all required to build `Macaulay2` in the "nix way".  All of these packages (except for `MemTailor`) are standalone units that are used by, but also outside of, Macaulay2.  `MemTailor` is a dependency for `cohomCalg`, `Mathic`, `Mathicgb`, and `Macaulay2`, so it makes sense for it to exist on its own.

All of these packages have been updated within the past year, and there is no indication any of them will stop being maintained anytime soon.  This PR is an attempt to make it easier for Nix-using amateurs and professionals to do research in algebraic geometry and commutative algebra.  A quick Google search will show you how many people have written their own `Macaulay2` derivations over the years, which goes to show that having these basic tools ready for use on nixpkgs would definitely be very nice for mathematicians who want to focus on math and not building math software.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514876
base-commit: a8c0fcdac45521bbc802e2cfac81f349e7e241a2
