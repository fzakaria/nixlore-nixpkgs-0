From: "3nln" <3nln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spelling-bee: init at 0.1.5
Date: Sat, 16 May 2026 11:51:44 +0000
Message-ID: <520874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520874
X-GitHub-Login: 3nln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Spelling Bee](https://github.com/josephmawa/SpellingBee), a GJS/GTK4/libadwaita word puzzle game where players create words from a set of given letters to build their English vocabulary. It is published on Flathub as `io.github.josephmawa.SpellingBee`.

Upstream: https://github.com/josephmawa/SpellingBee
Release: https://github.com/josephmawa/SpellingBee/releases/tag/v0.1.5
Flathub: https://flathub.org/apps/io.github.josephmawa.SpellingBee

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of the binary (`./result/bin/io.github.josephmawa.SpellingBee` launches under xvfb without runtime errors).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520874
base-commit: af454b4128c35ab150eb2a492797f77789c32273
