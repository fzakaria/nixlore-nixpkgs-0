From: "axunes" <axunes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] quake-shareware: init at 1.06
Date: Thu, 19 Mar 2026 00:16:24 +0000
Message-ID: <501176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501176
X-GitHub-Login: axunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Added a package that fetches from a well-established GitHub mirror the Quake shareware distribution, quake106.zip, and extracts pak0.pak from it to be added to the share/games/quake/id1 directory. pak0.pak is built as a separate derivation since unlike quake106.zip it is not redistributable, and so it can become a dependency of a source port. The version is set to 1.06 although as far as I know this is the only shareware release of Quake. quake106.zip is also available from other sources such as archive.org or any of the mirrors of ftp.idsoftware.com.

I was under the impression that quake106.zip would be cached by Hydra but now I'm not so sure. b43Firmware_\* seems to pull its src from cache.nixos.org but I don't know why. Examining the b43 firmware packages is what prompted me to make this pull request.

Also added myself as maintainer.

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/501176
base-commit: 8e4ef59f4572d402af4dca759347d1c2e7a0e1e1
