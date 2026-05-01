From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libretro.mupen64plus: 0-unstable-2026-03-03 -> 0-unstable-2026-04-02
Date: Fri, 01 May 2026 17:44:10 +0000
Message-ID: <515552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515552
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this update [fixes](https://github.com/libretro/mupen64plus-libretro-nx/commit/5be132b7857fc65f8048af4d0eccd8f923081612) a [serious bug that causes either ugly graphical glitches or even no video at all (depending on hardware capabilities)](https://github.com/libretro/mupen64plus-libretro-nx/issues/610#issuecomment-4354767059).

Notifying @thiagokokada ... I hope you don't mind, as you took care of [previous](https://github.com/NixOS/nixpkgs/pull/480669#pullrequestreview-3702257708) [updates](https://github.com/NixOS/nixpkgs/pull/497866#pullrequestreview-3912151307) of this core.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

I also did [comprehensive tests on a couple of machines with intel GFX](https://github.com/libretro/mupen64plus-libretro-nx/issues/610#issuecomment-4360713649).

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `fe3476e325dc0a6f9382a11ad6c9857bebe38e42`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.mupen64plus
- retroarch-free
- retroarch-full

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515552
base-commit: 05342ae77efddc27d5669e751829a8842ad9b9ff
