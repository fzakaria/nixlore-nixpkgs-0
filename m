From: "twicefoldampersands" <twicefoldampersands@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qss-m: init at 1.6.5
Date: Fri, 06 Mar 2026 04:46:37 +0000
Message-ID: <497090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090
X-GitHub-Login: twicefoldampersands
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Add QSS-M (Quakespasm Spiked Multiplayer), a source port for id Software's Quake that is, as is suggested in the name, focused on multiplayer, providing unique client-side and server-side features that make it the preferred client for NetQuake multiplayer (content downloading from the server, native map rotation configuration, simpler graphics options for high visibility, etc...).

The package provided follows the features enabled by default in the `Makefile`, as well as creating a desktop entry with the included 512x512 icon for easy usage with an application launcher.

I have added myself as a maintainer in the `maintainer-list.nix`, and have also defined myself as the maintainer of the package in `qss-m/package.nix`.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/497090
base-commit: 6a8a6f7ee38cbf7ed50d1e6e2b50d94c96bb2d15
