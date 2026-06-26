From: "aluoty" <aluoty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bhash: init at 1.0.4
Date: Fri, 26 Jun 2026 05:38:40 +0000
Message-ID: <535490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535490
X-GitHub-Login: aluoty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds `bhash`, a lightweight hashing utility written in Zig.

Features:
- Multiple hashing algorithms
- Hash strings, files, and stdin
- Checksum verification (`--check`)
- Hex and Base64 output
- Simple command-line interface
- Contains help, version, and list

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535490
base-commit: caf2850abf0b7b2793c14a93fb09b53608e6b12c
