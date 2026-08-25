From: "Sh0rtRound-wq" <Sh0rtRound-wq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-easy-search: init at 1.0.0
Date: Tue, 25 Aug 2026 18:49:14 +0000
Message-ID: <556490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556490
X-GitHub-Login: Sh0rtRound-wq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `nix-easy-search` (`nes`), a fast NixOS package search CLI that
  queries
  the official package index and displays clean, human-readable output.
  Zero
  external dependencies (pure stdlib Go), caches locally at
  `~/.cache/nes/`.

  Homepage: https://github.com/Sh0rtRound-wq/NixEasySearch

  ## Things done

  - Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] aarch64-darwin
  - Tested, as applicable:
    - [ ] [NixOS tests] in [nixos/tests].
    - [ ] [Package tests] at `passthru.tests`.
    - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core"
  functionality.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] Tested basic functionality of all binary files, usually in
  `./result/bin/`.
  - Nixpkgs Release Notes
    - [ ] Package update: when the change is major or breaking.
  - NixOS Release Notes
    - [ ] Module addition: when adding a new NixOS module.
    - [ ] Module update: when the change is significant.
  - [x] Fits [CONTRIBUTING.md], [pkgs/README.md],
  [maintainers/README.md] and other READMEs.
  - [x] Follows the [automation/AI policy].

  [NixOS tests]:
  https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
  [Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/REA
  DME.md#package-tests
  [nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
  [CONTRIBUTING.md]:
  https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
  [automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/C
  ONTRIBUTING.md#automationai-policy
  [lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
  [maintainers/README.md]:
  https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
  [nixos/tests]:
  https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
  [pkgs/README.md]:
  https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
  [pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556490
base-commit: 2cbbdd28ae6aec8dafbe7e00bf452efb21c6db64
