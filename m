From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Adding the `fedora-media-writer-qt` package
Date: Wed, 25 Mar 2026 21:24:33 +0000
Message-ID: <503510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503510
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the `fedora-media-writer-qt` package and myself as a maintainer of said package.
[https://github.com/FedoraQt/MediaWriter](https://github.com/FedoraQt/MediaWriter)

This package allows a user to easily and graphically write various Linux images onto removable medium such as USB flash drives. Despite its name, it can write more than just Fedora, even if it is primarily made for the former. I have found this program to be very simple to use, convenient, and nice, and would like to see it in nixpkgs. If, however, such a distribution-specific package would not fit, I would entirely understand.

This is my very first pull request for a new package here; I may make mistakes or forget/not understand how to do things properly quite yet, but I have tried reading as much as I could. I am unsure if I am fit to be a maintainer, even if it should be fine for that single package; It is very simple, after all.

Any feedback and help is appreciated!

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/503510
base-commit: 6300dbec1e58d2a28bb753c832bad1fd81c42d39
