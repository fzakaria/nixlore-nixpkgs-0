From: "Walavouchey" <Walavouchey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] osu-lazer{,-bin}: 2026.119.0 -> 2026.305.0
Date: Thu, 05 Mar 2026 10:15:47 +0000
Message-ID: <496840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496840
X-GitHub-Login: Walavouchey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`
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

[compare upstream changes on GitHub](https://github.com/ppy/osu/compare/2026.119.0-lazer...2026.305.0-lazer)

the diffs were generated using [nixpkgs-update](https://github.com/nix-community/nixpkgs-update)

relevant check output (click to expand)
```
- built on NixOS
- The tests defined in `passthru.tests`, if any, passed
- found 2026.305.0 with grep in /nix/store/id92mc2wjbx8vn8lhlh7xzbyw00gxis1-osu-lazer-bin-2026.305.0
- found 2026.305.0 in filename of file in /nix/store/id92mc2wjbx8vn8lhlh7xzbyw00gxis1-osu-lazer-bin-2026.305.0

[...]

Nixpkgs review skipped

[...]

- found 2026.305.0 with grep in /nix/store/j53irn96iw9f49i6x6s2wx028rgzss6q-osu-lazer-2026.305.0
- found 2026.305.0 in filename of file in /nix/store/j53irn96iw9f49i6x6s2wx028rgzss6q-osu-lazer-2026.305.0
```
**Instructions to test osu-lazer** (click to expand)
build the derivation with:
```
nix-build -A osu-lazer https://github.com/Walavouchey/nixpkgs/archive/1795b6306e5bcf7b4b876e76d90e5e857f7db608.tar.gz
```
or
```
nix build github:Walavouchey/nixpkgs/1795b6306e5bcf7b4b876e76d90e5e857f7db608#osu-lazer
```
if it complains about unfree software, set `export NIXPKGS_ALLOW_UNFREE=1` and add `--impure` to the above command

you can then run it either from the symlink:
```
./result/bin/osu!
```
or from the store path:
```
/nix/store/j53irn96iw9f49i6x6s2wx028rgzss6q-osu-lazer-2026.305.0/bin/osu!
```
**Instructions to test osu-lazer-bin** (click to expand)
build the derivation with:
```
nix-build -A osu-lazer-bin https://github.com/Walavouchey/nixpkgs/archive/a1e7c760fb4332577e76909448966c116f7b9ade.tar.gz
```
or:
```
nix build github:Walavouchey/nixpkgs/a1e7c760fb4332577e76909448966c116f7b9ade#osu-lazer-bin
```
if it complains about unfree software, set `export NIXPKGS_ALLOW_UNFREE=1` and add `--impure` to the above command

you can then run it either from the symlink:
```
./result/bin/osu!
```
or from the store path:
```
/nix/store/id92mc2wjbx8vn8lhlh7xzbyw00gxis1-osu-lazer-bin-2026.305.0/bin/osu!
```
cc maintainers @gepbird @thiagokokada @Guanran928 @stepbrobd

nixpkgs-review:
```
--------- Report for 'x86_64-linux' ---------
2 packages built:
osu-lazer osu-lazer-bin
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/496840
base-commit: 289c8a834fbf87af1f01cb78f479537ef5219a0b
