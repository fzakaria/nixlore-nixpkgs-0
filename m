From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] openttd: update, openttd-opengfx: init at 8.0, openttd-catcodec: init at 1.1, openttd-opensfx: init at 1.0.3, openttd-openmsx: init at 0.4.2
Date: Tue, 17 Nov 2026 08:36:26 +0000
Message-ID: <589395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `openttd`: update
- Removed FODs that download assets for Open{GFX,SFX,MSX} from OpenTTD's CDN server, replacing them with from source builds.
- Added `nix-update-script`.
- Updated the `src` to use GitHub instead of OpenTTD's CDN so that the automatic updater can automatically detect the latest version.
- Added myself as a maintainer.

### `openttd-opengfx`: init at 8.0
- OpenGFX provides the 8bpp Graphics Base Set for OpenTTD.
- Homepage: https://github.com/OpenTTD/OpenGFX

### `openttd-catcodec`: init at 1.1
- Catcodec is an Encoder/decoder for the OpenTTD Sound Base Sets.
- Homepage: https://github.com/OpenTTD/catcodec

### `openttd-opensfx`: init at 1.0.3
- OpenSFX provides the Sound Base Set for OpenTTD.
- Homepage: https://github.com/OpenTTD/OpenSFX

### `openttd-openmsx`: init at 0.4.2
- OpenMSX provides the Music Base Set for OpenTTD.
- Homepage: https://github.com/OpenTTD/OpenMSX

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589395
base-commit: 6b93cd12c87540c01762ba068f30928f4f916954
