From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] p7zip{,-rar}: swap build with symlinks to _7zz{,-rar}
Date: Mon, 20 Apr 2026 18:54:10 +0000
Message-ID: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up to #433137

- **p7zip{,-rar}: swap build with symlinks to _7zz{,-rar}**
- **p7zip{,-rar}: add release note**
- **_7zz: add 7z unpack hook to setup-hook**
- **pianoteq: switch to `_7zz` and auto unpack**
- **sweethome3d: switch to `_7zz`**
- **balatro: switch to `_7zz`**
- **bink-player: switch to `_7zz` and auto unpack**
- **binwalk: switch to `_7zz`**
- **briar-desktop: switch to `_7zz`**
- **dsq: switch to `_7zz`**
- **exactaudiocopy: switch to `_7zz`**
- **far2l: switch to `_7zz`**
- **kinect-audio-setup: switch to `_7zz`**
- **lightburn: switch to `_7zz` and auto unpack**
- **losslesscut-bin: switch to `_7zz`**
- **rounded-mgenplus: switch to `_7zz`**
- **sabnzbd: switch to `_7zz`**
- **shanggu-fonts: switch to `_7zz`**
- **snap7: switch to `fetchurl` and `_7zz` with unpack in build**
- **svp: switch to `_7zz`**
- **vk-cli: switch to `_7zz` and auto unpack**
- **wargus: switch to `_7zz`**
- **webex: switch to `_7zz` and auto unpack**
- **win-spice: switch to `_7zz`**
- **xarchiver: remove `p7zip`**
- **python314Packages.extractcode-7z: switch to `_7zz`**
- **python314Packages.patool: switch to `_7zz`**
- **linuxPackages.ply: switch to `_7zz`**
- **linuxPackages.prl-tools: switch to `_7zz`**

This is a rebase of some older work around the time of #433137 minus a few changes for dropped packages

I'll leave this as draft to get thoughts and do a full build of changed packages.
I might also have to shift this to staging depending on the amount of affected packages.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/511832
base-commit: 1b56a8f68bf6608571162f957d5db1187b84876f
