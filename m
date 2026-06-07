From: "ztefn" <ztefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haguichi: Changelog URL fix and post install cleanup
Date: Sun, 07 Jun 2026 13:35:50 +0000
Message-ID: <529134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529134
X-GitHub-Login: ztefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This contains two fixes:
- Removed obsolete `meson_post_install.py` script call and `python3` package dependency:
The `meson_post_install.py` script was dropped in version 1.5.0 in favor of the builtin Meson [`gnome.post_install`](https://mesonbuild.com/Gnome-module.html#gnomepost_install) module.
Therefore the latest [build log](https://hydra.nixos.org/build/328948702/nixlog/1) reports `find: 'meson_post_install.py': No such file or directory`.
- Added missing trailing forward slash to changelog URL to prevent 301 redirect response.

Disclaimer: I'm the upstream developer, not a NixOS user or maintainer. So I have not tested these patches. Feel free to modify if I done something stupid.

cc maintainer: @OPNA2608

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529134
base-commit: 593107e4c664e8b4841c73c49f2353ac8f7b3682
