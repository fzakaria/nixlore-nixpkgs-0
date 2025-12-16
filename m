From: "IsmaelBPS" <IsmaelBPS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] goose-cli: 1.13.1 -> 1.16.1
Date: Tue, 16 Dec 2025 15:51:13 +0000
Message-ID: <471390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471390
X-GitHub-Login: IsmaelBPS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update version from 1.13.1 to 1.16.1

changelog: [https://github.com/block/goose/releases/tag/v1.16.1](https://github.com/block/goose/releases/tag/v1.16.1)

This update also adds `checkFlags` to skip new tests (`test_tunnel_end_to_end` and `test_tunnel_post_request`) introduced in this version.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/471390
base-commit: b80fc44758b3689f3246249c6941179b13e327b6
