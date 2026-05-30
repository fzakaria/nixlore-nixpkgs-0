From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] codex: 0.134.0 -> 0.135.0
Date: Sat, 30 May 2026 14:31:37 +0000
Message-ID: <525977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525977
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update codex to 0.135.0 (latest stable `rust-v` release).

https://github.com/openai/codex/blob/main/CHANGELOG.md

> [!NOTE]
> Prepared with the assistance of Claude Code (Claude Opus 4.8). Version, `src` hash and `cargoHash` were produced by `nix-update`. Built and run on **aarch64-darwin** (`codex --version` -> `codex-cli 0.135.0`) and independently built from source and run on **aarch64-linux** (deployed to a personal NixOS host). The x86_64 variants were not built locally, so a maintainer running `nixpkgs-review` across all four arches before merge would be appreciated.

## Things done

- Built on platform(s):
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. (Built the package directly on aarch64-darwin and aarch64-linux instead.)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` (`codex --version` -> `codex-cli 0.135.0`).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525977
base-commit: 0578ce5efe2122710777fd8bc27c51bdfa03eb3f
