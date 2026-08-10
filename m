From: "phluxjr" <phluxjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] confy-tui: 3.0.0 -> 3.1.0
Date: Mon, 10 Aug 2026 13:10:44 +0000
Message-ID: <551139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551139
X-GitHub-Login: phluxjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update the package.nix to build for rust rather than python and build the v3.1.0 version

redone because i messed up the commit message

## Things done

- Built on platform:

  - [x] x86_64-linux

  - [ ] aarch64-linux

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

- [x] Follows the [automation/AI policy].



[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage



[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests

[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests

[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551139
base-commit: d52df7df3d5238269ee6a7a01761a8b0e0c517d1
