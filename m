From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freerdp: 3.22.0 -> 3.23.0
Date: Fri, 27 Feb 2026 12:30:13 +0000
Message-ID: <494802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494802
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.freerdp.com/2026/02/25/3_23_0-release

Fixes:
* CVE-2026-26271 / https://github.com/NixOS/nixpkgs/issues/494703
* CVE-2026-26965 / https://github.com/NixOS/nixpkgs/issues/494702
* CVE-2026-26955 / https://github.com/NixOS/nixpkgs/issues/494699
* CVE-2026-27951 / https://github.com/NixOS/nixpkgs/issues/494712
* CVE-2026-25952 / https://github.com/NixOS/nixpkgs/issues/494700
* CVE-2026-26986 / https://github.com/NixOS/nixpkgs/issues/494708
* CVE-2026-25997 / https://github.com/NixOS/nixpkgs/issues/494710
* CVE-2026-25953 / https://github.com/NixOS/nixpkgs/issues/494706
* CVE-2026-25955 / https://github.com/NixOS/nixpkgs/issues/494705
* CVE-2026-25959 / https://github.com/NixOS/nixpkgs/issues/494701
* CVE-2026-25942 / https://github.com/NixOS/nixpkgs/issues/494697
* CVE-2026-27015 / https://github.com/NixOS/nixpkgs/issues/494709
* CVE-2026-25954 / https://github.com/NixOS/nixpkgs/issues/494704
* CVE-2026-25941 / https://github.com/NixOS/nixpkgs/issues/494698
* CVE-2026-27950 / https://github.com/NixOS/nixpkgs/issues/494696

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494802`
Commit: `5b217270d64f53be6a79eae2479d38751ee52d0f`

---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- brutespray
- crowbar
- crowbar.dist
- freerdp
- gnome-connections
- gnome-control-center
- gnome-control-center.debug
- gnome-remote-desktop
- gtk-frdp
- guacamole-server
- kdePackages.krdc
- kdePackages.krdc.debug
- kdePackages.krdc.dev
- kdePackages.krdc.devtools
- kdePackages.krdp
- kdePackages.krdp.debug
- kdePackages.krdp.dev
- kdePackages.krdp.devtools
- medusa
- medusa.man
- phosh
- phosh-mobile-settings
- remmina
- weston
- winboat
- x11docker
- xwayland-run
- xwayland-run.man

</details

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
GitHub: https://github.com/NixOS/nixpkgs/pull/494802
base-commit: a7b70888cc57891f3678046a256872f68d319d2d
