From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ibm-plex: 0-unstable-2026-07-30 -> 0-unstable-2026-11-18, update update script
Date: Fri, 20 Nov 2026 10:00:46 +0000
Message-ID: <590790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590790
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `ibm-plex`: 0-unstable-2026-07-30 -> 0-unstable-2026-11-18

PR: https://github.com/IBM/plex/pull/730

ibm-plex.sans: 1.1.0 -> 1.3.6
Release: https://github.com/IBM/plex/releases/tag/%40ibm%2Fplex-sans%401.3.6

ibm-plex.sans-variable: 0.2.0 -> 0.3.1
Release: https://github.com/IBM/plex/releases/tag/%40ibm%2Fplex-sans-condensed%400.3.1

ibm-plex.sans-condensed: 2.0.0 -> 2.3.1
Release: https://github.com/IBM/plex/releases/tag/%40ibm%2Fplex-sans-condensed%402.3.1

### Update `update.py`

- Now we check the tag and name of the font when looking for the latest version, not just the tag. The recent release of `ibm/plex-sans-variable@0.3.1` was released with the tag `ibm/plex-sans-condensed`, so we need to check the name and tag to accurately pick up the update.

- Use an absolute path for the directory containing the fonts, not a relative one. The update bot runs the script from a directory different to the package directory and the resolution of "fonts.nix" fails.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590790
base-commit: 36ad934e04618c3bb99de39d04043851bbe48d24
