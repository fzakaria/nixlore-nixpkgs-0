From: "programmerHaaks" <programmerHaaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oh-my-zsh: 2026-08-16 -> 2026-11-02
Date: Wed, 28 Oct 2026 14:54:20 +0000
Message-ID: <580084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580084
X-GitHub-Login: programmerHaaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping oh-my-zsh just like @r-ryantm would do, only it's number 9563 in the queue and hasn't been bumped since August.

## Things done

Updated oh-my-zsh to latest commit (they don't have versions, so the version is just the date of the last commit)

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580084
base-commit: f823edce2736d48a2f12d59d8b3a191b8ff63abe
