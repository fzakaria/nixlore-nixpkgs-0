From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] claude-code: 2.1.156 -> 2.1.158
Date: Sat, 30 May 2026 10:46:11 +0000
Message-ID: <525909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525909
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update claude-code and vscode-extensions.anthropic.claude-code to 2.1.158.

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

> [!NOTE]
> Prepared with the assistance of Claude Code (Claude Opus 4.8). The `claude-code` manifest was refreshed from the official release manifest (the same source `pkgs/by-name/cl/claude-code/update.sh` uses); the four `vscode-extensions.anthropic.claude-code` marketplace hashes were obtained via `nix store prefetch-file`. Both packages were built and ran on aarch64-darwin (`claude --version` -> 2.1.158, and the extension's `passthru.tests.bundled-claude-runs` version check); the Linux hashes come directly from the official release/marketplace sources but were not built locally (no Linux builder available), so a maintainer running `nixpkgs-review` across all arches before merge would be appreciated.

## Things done

- Built on platform(s):
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [x] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests` (`bundled-claude-runs`, on aarch64-darwin).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. (The standard `maintainers/scripts/update.nix` flow could not run in my environment; changes were produced and validated manually.)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` (`claude --version` -> 2.1.158).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525909
base-commit: 2e0d4a0cc8deed5d119f1ca499539a4987770a23
