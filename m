From: "MysaaJava" <MysaaJava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] sm64ap: init at 0-unstable-2026-07-27
Date: Mon, 24 Aug 2026 14:01:13 +0000
Message-ID: <556081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081
X-GitHub-Login: MysaaJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr adds three packages:
- sm64ap, a fork of sm64ex with support for archipelago
- which depends on apcpp, a library for archipelago programs
- which depends on ixwebsocket, a cpp library for web sockets

(i don't know if i should do multiple pr for every one of my commits, or if i should merge them. Tests have been conducted after each commit)

Closes #554833 

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556081
base-commit: c42e1cf4845d9b810e356b0c2bd1e6d49feb5a5a
