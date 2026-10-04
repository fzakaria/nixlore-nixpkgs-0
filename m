From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] indilib: 2.2.4.2 -> 2.2.5; indi-3rdparty: 2.2.4 -> 2.2.5
Date: Sun, 04 Oct 2026 15:19:55 +0000
Message-ID: <570189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570189
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest version, tested with kstars

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570189`
Commit: `0a3492142e9b9ece73eeda48184b1bb5628fdbd5`

---
### `x86_64-linux`

  ✅ 56 packages built:

- indi-3rdparty.indi-aagcloudwatcher-ng
- indi-3rdparty.indi-beefocus
- indi-3rdparty.indi-aok
- indi-3rdparty.indi-astarbox
- indi-3rdparty.indi-apogee
- indi-3rdparty.indi-armadillo-platypus
- indi-3rdparty.indi-avalon
- indi-3rdparty.indi-asi
- indi-3rdparty.indi-astroasis
- indi-3rdparty.indi-celestronaux
- indi-3rdparty.indi-eqmod
- indi-3rdparty.indi-dsi
- indi-3rdparty.indi-bresserexos2
- indi-3rdparty.indi-fishcamp
- indi-3rdparty.indi-duino
- indi-3rdparty.indi-fli
- indi-3rdparty.indi-gpsnmea
- indi-3rdparty.indi-inovaplx
- indi-3rdparty.indi-maxdomeii
- indi-3rdparty.indi-gpio
- indi-3rdparty.indi-ffmv
- indi-3rdparty.indi-nexdome
- indi-3rdparty.indi-ocs
- indi-3rdparty.indi-orion-ssg3
- indi-3rdparty.indi-mi
- indi-3rdparty.indi-qhy
- indi-3rdparty.indi-avalonud
- indi-3rdparty.indi-rolloffino
- indi-3rdparty.indi-rtklib
- indi-3rdparty.indi-sbig
- indi-3rdparty.indi-shelyak
- indi-3rdparty.indi-starbook
- indi-3rdparty.indi-starbook-ten
- indi-3rdparty.indi-svbony
- indi-3rdparty.indi-sx
- indi-3rdparty.indi-talon6
- indi-3rdparty.indi-toupbase
- indi-3rdparty.indi-pentax
- indi-3rdparty.indi-weewx-json
- indi-3rdparty.indi-atik
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-nightscape
- indi-3rdparty.indi-qsi
- indilib
- indi-3rdparty.indi-limesdr
- indi-3rdparty.indi-gphoto
- indi-with-drivers
- indi-3rdparty.indi-webcam
- indi-3rdparty.indi-playerone
- indi-3rdparty.indi-gpsd
- indi-3rdparty.indi-nut
- indi-3rdparty.indi-gige
- indi-full
- stellarium
- kstars
- indi-full-nonfree

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570189
base-commit: 4b49caca0a16a6d2851af4da599f32e1aaace3f4
