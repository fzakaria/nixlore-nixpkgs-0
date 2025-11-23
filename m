From: "KevinEdry" <KevinEdry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] beads: init at 0.27.2
Date: Sun, 23 Nov 2025 00:23:00 +0000
Message-ID: <464143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464143
X-GitHub-Login: KevinEdry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  # beads: init at 0.24.5

  Lightweight memory system for AI coding agents with graph-based issue tracking. Enables
  agents to manage complex, multi-step tasks by tracking dependencies between issues using
  four relationship types: blocks, related, parent-child, and discovered-from connections.

  This package provides the `bd` CLI tool for managing issues with first-class dependency
  support, local SQLite storage, and Git-based synchronization.

  **Homepage**: https://github.com/steveyegge/beads

  ## Things done

  - Built on platform:
    - [ ] x86_64-linux
    - [ ] aarch64-linux
    - [x] x86_64-darwin
    - [ ] aarch64-darwin
  - Tested, as applicable:
    - [ ] [NixOS tests] in [nixos/tests].
    - [ ] [Package tests] at `passthru.tests`.
    - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Nixpkgs Release Notes
    - [x] Package update: when the change is major or breaking.
  - NixOS Release Notes
    - [ ] Module addition: when adding a new NixOS module.
    - [ ] Module update: when the change is significant.
  - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

  **Note**: Tests are disabled (`doCheck = false`) as they require the `bd` binary to be in
  PATH during the test phase.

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

  Add a :+1: [reaction] to [pull requests you find important].

  [reaction]:
  https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
  [pull requests you find important]:
  https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/464143
base-commit: 29b0b8e449beb3f365dfbc49922b9bbc3e65cf19
