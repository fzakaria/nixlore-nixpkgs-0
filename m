From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] icloudpd: 1.32.3 -> 1.34.0
Date: Fri, 20 Nov 2026 22:30:20 +0000
Message-ID: <591045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591045
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream changelogs:

- https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/tag/v1.33.0
- https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/tag/v1.33.1
- https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/tag/v1.34.0

done:

- update to python314
- remove redundant wheel from dependencies, `pyproject = true;` should take care of that already
- add new dependencies tzdata, fido2
- remove dependencies unused since August 2025
  - click: https://github.com/icloud-photos-downloader/icloud_photos_downloader/commit/19f6925ab3c53698f2a94a0c1bf8328318f2d645
  - six: https://github.com/icloud-photos-downloader/icloud_photos_downloader/commit/b93c1440bcabee487272be757de68ee0da8e1c26
  - python-dateutil: https://github.com/icloud-photos-downloader/icloud_photos_downloader/commit/c0323ac91fff42dc47a6687b309450924760cf32
- re-enabled all tests because things build just fine
- updated pyproject substitutions for wheel/setuptools

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/591045
base-commit: c9f84a5b1369ebb80fbf2ccfae971416596a8551
