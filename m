From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tauon: 1.14.0 -> 1.15.1
Date: Thu, 10 Dec 2026 17:48:11 +0000
Message-ID: <600440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600440
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210174811.L1fA4_8mBrywyAIO8yZuEwoc-TsTZgvHJDCl-2IIjRw@z>

Commits: https://github.com/Taiko2k/Tauon/compare/v14.0.0...v15.1.1
Includes v15, v15.1, and v15.1.1 releases:

- https://github.com/Taiko2k/Tauon/releases/tag/v15.0.0
- https://github.com/Taiko2k/Tauon/releases/tag/v15.1.0
- https://github.com/Taiko2k/Tauon/releases/tag/v15.1.1

Currently missing the new optional python dep janome, since it isn't yet packaged.
I'd like to take a look at doing so, it seems to be just raw python (plus maybe a single extra sourceforge fetch), but I'm putting this up now to more easily test the base update.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/600440
base-commit: 9922e198623d2e7da1c406851c7512b925fa689f
