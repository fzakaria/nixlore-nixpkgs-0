From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] octoprint.python.pkgs.octolapse: drop
Date: Mon, 29 Sep 2025 23:46:53 +0000
Message-ID: <447347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447347
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken since at least 24.11 branchoff, dropping per [RFC 180](https://github.com/NixOS/rfcs/blob/master/rfcs/0180-broken-package-removal.md).

* Package drops:
  * [ ] `pkgs/top-level/aliases.nix` entry added.
* Module drops:
  * [ ] `nixos/doc/release-notes` entry added.
  * [ ] `nixos/modules/rename.nix` entry added.
* [X] `rg ${pname}` run and verified to not contain references to this package (outside of aliases.nix, rename.nix, and release notes).
* [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

Cc @j0hax @SuperSandro2000 @illustris.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/447347
base-commit: 7d4bf21183cd428c1fe1345ead90bafd89110987
