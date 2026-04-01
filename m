From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] various: use installFonts hook
Date: Wed, 01 Apr 2026 19:31:35 +0000
Message-ID: <505780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505780
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking #495640

**ferrum**
\- use `installFonts`

**wqy_microhei**
\- use `installFonts`
\- `rec` -> `finalAttrs`

**mph_2b_damase** *(note: this package does not have a `meta`)*
\- use `installFonts`

**jigmo**
\- adopt by @pancaek (https://github.com/NixOS/nixpkgs/issues/495640#issuecomment-3981346307)
\- use `installFonts`
\- `rec` -> `finalAttrs`

**behdad-fonts**
\- adopt by @pancaek (https://github.com/NixOS/nixpkgs/issues/495640#issuecomment-3981346307)
\- use `installFonts`
	(the `otf` wasn't in the outputs before)
\- `rec` -> `finalAttrs`

**besley**
\- use `installFonts` (the `otf` weren't in the outputs before)

**sniglet**
\- use `installFonts`
	(removed `Sniglet-webfont.ttf` that tried to get into `$out` output)
	(the original repo also had a webfont, added to the outputs)

**bront_fonts**
\- adopt by @pancaek (https://github.com/NixOS/nixpkgs/issues/495640#issuecomment-3981346307)
\- use `installFonts`
	(removed `{DejaVuSansMono,UbuntuMono}.ttf` that tried to get into `$out` output)

**merriweather{,-sans}**
\- update from `2.005` to `2.200` (for non `-sans`)
	(updating `-sans` causes `.woff*` files to be missing)
\- use `installFonts`
	(there's a TODO comment mentionning packaging it with python and building from source, but the repo is pretty annoying to package)

**melete**
\- use `installFonts`

**meslo-lgs-nf**
\- use `installFonts`

**sudo-font**
\- adopt by @pancaek (https://github.com/NixOS/nixpkgs/issues/495640#issuecomment-3981346307)
\- use `installFonts`
\- `rec` -> `finalAttrs`

**jost**
\- use `installFonts` (the `ttf` weren't in the outputs before)
\- `rec` -> `finalAttrs`

**xits-math**
\- use `installFonts` (the need to disable `make install` with custom installPhase)

**lora**
\- use `installFonts`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/505780
base-commit: 68d8aa3d661f0e6bd5862291b5bb263b2a6595c9
