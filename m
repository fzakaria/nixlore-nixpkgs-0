From: "gruvw" <gruvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mornye: init at 5.3.1
Date: Tue, 17 Nov 2026 21:56:43 +0000
Message-ID: <589649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589649
X-GitHub-Login: gruvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, this is my first PR in the Nix community, I tried to follow all guidelines as closely as possible, but please let me know if there is anything I didn't do properly :)

## Summary

This PR adds Mornye version `5.3.1`, an open-source desktop music player and library manager.

It started as a very popular APK android application (with >8k stars on GitHub repo), and now has a desktop version of the app, same codebase (uses Flutter).

Packages the official upstream AppImages for `x86_64-linux` and `aarch64-linux` using `appimageTools.wrapType2`.

The package includes additional runtime libraries for multimedia playback.

- Add @gruvw (https://github.com/gruvw/) as the package maintainer.
- Install a desktop entry and application icon.

**Upstream source: https://github.com/mornyeapp/Mornye**

Official desktop releases: https://github.com/mornyeapp/Mornye-Desktop/releases

## Notes

One thing I'm not entirely sure is about the license: the original project (https://github.com/mornyeapp/Mornye) is listed as LGPL-v3, but the desktop build repository (https://github.com/mornyeapp/Mornye-Desktop) mentions MIT license in their README.
I think its correct to point to the LGPL-v3 license because its what the actual application uses.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Desktop launcher and icon.
  - [x] Music playback and folder selection.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589649
base-commit: c6dbfad2bf53741ef4442871ecb9cf7ae8e9c5dc
