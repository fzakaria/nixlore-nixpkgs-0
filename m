From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] [Backport release-25.11] open-webui: 0.6.38 -> 0.8.3
Date: Mon, 23 Feb 2026 10:05:55 +0000
Message-ID: <493262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493262
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Backport open-webui updates from 0.6.38 to 0.8.3 for the 25.11 release. Fixes #492399, #492400.

Cherry-picked commits from master:
- `df3b8143dfe5` open-webui: 0.6.38 -> 0.6.40
- `3589d5b94c2c` open-webui: 0.6.40 -> 0.6.41
- `1f7e22722dae` open-webui: 0.6.41 -> 0.6.42
- `a929e0bc44a8` open-webui: 0.6.42 -> 0.6.43
- `3e852a247f7c` open-webui: remove redundant dependencies to fix build failure
- `ed181980c2a8` open-webui: 0.6.43 -> 0.7.1
- `45a4ff4922bc` open-webui: 0.7.1 -> 0.7.2
- `462faa51af7e` open-webui: 0.7.2 -> 0.8.1
- `280357551bb4` open-webui: 0.8.1 -> 0.8.2
- `3416bbb5188f` open-webui: 0.8.2 -> 0.8.3

Related master PRs:
- #492340 (0.8.2 -> 0.8.3)
- #491066 (0.8.1 -> 0.8.2)
- #490410 (0.7.2 -> 0.8.1)
- #478916 (0.7.1 -> 0.7.2)
- #478751 (0.6.43 -> 0.7.1)

Changelog: https://github.com/open-webui/open-webui/blob/v0.8.3/CHANGELOG.md

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/493262
base-commit: 16b59d46e961bd3d52c3f93c472e8773c2f15f49
