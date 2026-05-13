From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] gitea-actions-runner: 0.4.0 -> 1.0.3
Date: Wed, 13 May 2026 14:31:42 +0000
Message-ID: <519809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519809
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gitea-actions-runner: 0.4.0 -> 1.0.3`

This is a major upgrade — the upstream project was renamed from `act_runner` to `gitea-runner` in v1.0.0. The source repository moved from `gitea.com/gitea/act_runner` to `gitea.com/gitea/runner`.

Releases: 
- https://gitea.com/gitea/runner/releases/tag/v1.0.3
- https://gitea.com/gitea/runner/releases/tag/v1.0.2
- https://gitea.com/gitea/runner/releases/tag/v1.0.1
- https://gitea.com/gitea/runner/releases/tag/v1.0.0
- https://gitea.com/gitea/runner/releases/tag/v0.6.1
- https://gitea.com/gitea/runner/releases/tag/v0.6.0
- https://gitea.com/gitea/runner/releases/tag/v0.5.0
- https://gitea.com/gitea/runner/releases/tag/v0.4.1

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
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519809
base-commit: 9e80bd04b4789c9e0c5a10277244e4c48cdb0241
