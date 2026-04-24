From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xr-chaperone: init at 0-unstable-2026-05-20
Date: Fri, 24 Apr 2026 15:56:06 +0000
Message-ID: <513111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513111
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a package for https://github.com/FrostyCoolSlug/xr-chaperone

For line 35-37 i took the "Wrapping an Appimage" documentation as inspiration. Let me know if something is sub optimal or wrong.

For line 33 i took https://github.com/merrkry/nixpkgs/blob/f2a1154c651c5bf9ffc9efe3edaff45bbd9bc18b/pkgs/by-name/as/asusctl/package.nix#L94 as the inspiration. Neither adding libxkbcommon to nativeBuildInputs or buildInputs worked to fix the error, and when looking for the exact same runtime error message i got i found the PR that added this line to the asusctl package, done by notable established people not too long ago. This does fix the issue just like it did for asusctl, but if there is a cleaner or better way, let me know and im happy to change it.

There are no releases for this program yet, so i had to go with the unstable version naming, let me know if thats OK the way it is. Its unclear if there ever will be a proper release from upstream, so i decided waiting for one would be silly.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/513111
base-commit: 6771dfe620f25b4882646c6e3b93cad3af6e0bbd
