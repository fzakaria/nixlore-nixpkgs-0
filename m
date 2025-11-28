From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.wxpython: 4.2.3 -> 4.2.4
Date: Fri, 28 Nov 2025 13:09:08 +0000
Message-ID: <465935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465935
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wxWidgets/Phoenix/blob/refs/tags/wxPython-4.2.4/CHANGES.rst
https://github.com/wxWidgets/Phoenix/compare/refs/tags/wxPython-4.2.3...refs/tags/wxPython-4.2.4

This enables tests on `x86_64-linux`.  Tests on `aarch64-linux` work locally, but are disabled as they seem to cause random failures on OfBorg.

This also corrects the following issues regarding references to libraries in `wx_pycairo.py`:
+ libpangocairo was referencing the library in an incorrect package output
+ the substitution for libcairo was not having the desired effect
+ the used library extensions were not correct on all platforms

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `48a473ee86cf6eee66cf64e69d0e72702d18986b`

---
### `x86_64-linux`

  :white_check_mark: 68 packages built:

- asn1editor
- asn1editor.dist
- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- chirp
- chirp.dist
- displaycal
- displaycal.dist
- easyabc
- grass
- inkscape-extensions.inkstitch
- inkscape-extensions.silhouette
- inkscape-extensions.silhouette.dist
- interactive-html-bom
- interactive-html-bom.dist
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- loxodo
- loxodo.dist
- mavproxy
- mavproxy.dist
- meerk40t
- meerk40t.dist
- metamorphose2
- mymcplus
- mymcplus.dist
- pixelflasher
- playonlinux
- printrun
- printrun.dist
- pyfa
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.humblewx
- python312Packages.humblewx.dist
- python312Packages.kicad
- python312Packages.kicadcliwrapper
- python312Packages.kicadcliwrapper.dist
- python312Packages.pcbnewtransition
- python312Packages.pcbnewtransition.dist
- python312Packages.wxpython
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.humblewx
- python313Packages.humblewx.dist
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python313Packages.wxpython
- quisk
- quisk.dist
- timeline
- trelby
- trelby.dist
- woeusb-ng
- woeusb-ng.dist
- yt-dlg
- yt-dlg.dist

---
### `x86_64-darwin`

  :fast_forward: 24 packages marked as broken and skipped:

- atopile
- atopile.dist
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- python312Packages.kicad
- python312Packages.kicadcliwrapper
- python312Packages.kicadcliwrapper.dist
- python312Packages.pcbnewtransition
- python312Packages.pcbnewtransition.dist
- python313Packages.atopile
- python313Packages.atopile.dist
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist

  :white_check_mark: 23 packages built:

- asn1editor
- asn1editor.dist
- chirp
- chirp.dist
- grass
- inkscape-extensions.inkstitch
- mavproxy
- mavproxy.dist
- meerk40t
- meerk40t.dist
- mymcplus
- mymcplus.dist
- printrun
- printrun.dist
- python312Packages.humblewx
- python312Packages.humblewx.dist
- python312Packages.wxpython
- python313Packages.humblewx
- python313Packages.humblewx.dist
- python313Packages.wxpython
- timeline
- yt-dlg
- yt-dlg.dist

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/465935
base-commit: 6d397bcb5b1f1b87d9e485075372ba9c37645a03
