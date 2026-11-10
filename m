From: "Yolo-TM" <Yolo-TM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] googleearth-pro: 7.3.7.1155 -> 7.3.7.1327
Date: Tue, 10 Nov 2026 14:31:19 +0000
Message-ID: <586151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586151
X-GitHub-Login: Yolo-TM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update googleearth-pro version and sha256 checksum

There is no official changelog. Diffs in the deb package showed lang updates.

Also fixes the desktop entry (separate commit):
- `Name=Google Earth Pro` (was `Google Earth`, so searching "google earth pro" / "earth pro" in app launchers found nothing)
- add `Keywords=google;earth;pro;globe;maps;map;satellite;planet;`
- `Categories=Education;Geography;` (was `Application;Network`; `Application` is not a registered category)
- drop the non-standard `MultipleArgs` key

`desktop-file-validate` passes on the installed `google-earth-pro.desktop`.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586151
base-commit: 04f284f2438e68a53e71742c96b26c8cd23d5a8b
