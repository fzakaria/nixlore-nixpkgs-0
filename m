From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] atuin-desktop: 0.2.11 -> 0.2.19
Date: Tue, 13 Jan 2026 06:52:29 +0000
Message-ID: <479590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479590
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates atuin-desktop to 0.2.14. [Changelog 0.2.12](https://github.com/atuinsh/desktop/releases/tag/v0.2.12), [changelog 0.2.13](https://github.com/atuinsh/desktop/releases/tag/v0.2.13), [changelog 0.2.14](https://github.com/atuinsh/desktop/releases/tag/v0.2.14), [changelog 0.2.15](https://github.com/atuinsh/desktop/releases/tag/v0.2.15), [changelog 0.2.16](https://github.com/atuinsh/desktop/releases/tag/v0.2.16), [changelog 0.2.17](https://github.com/atuinsh/desktop/releases/tag/v0.2.17), [changelog 0.2.18](https://github.com/atuinsh/desktop/releases/tag/v0.2.18), [changelog 0.2.19](https://github.com/atuinsh/desktop/releases/tag/v0.2.19).

The project has switched from `pnpm` to `bun` for the compilation of the dependencies. `bun` applications must be packaged manually until #376299 is merged.

The project contains duplicate entries for `tauri-build` dependency in its `Cargo.lock`. An issue has been filed upstream (https://github.com/atuinsh/desktop/issues/364). Until it is resolved, a temporary patch has been added to the derivation.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479590
base-commit: dff624a8c888d98be1a7648651f0fa8e0cc43acf
