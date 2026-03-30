From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] imgui: 1.91.4 -> 1.92.7
Date: Mon, 30 Mar 2026 19:51:40 +0000
Message-ID: <505089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505089
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ocornut/imgui/releases
Diff: https://github.com/ocornut/imgui/compare/v1.91.4..v1.92.7

Update imgui to v1.92.7 and fix any breakage caused by it. Included patch for dartsim is [merged](https://github.com/dartsim/dart/pull/2526) by upstream but still unreleased, patch for imtui is _not_ merged and so far **unreviewed**. Maybe someone from nixpkgs can take a quick look there: https://github.com/ggerganov/imtui/pull/62

Supersedes:
* https://github.com/NixOS/nixpkgs/pull/444588

Depends on (wait for merge):
* https://github.com/NixOS/nixpkgs/pull/504172
* https://github.com/NixOS/nixpkgs/pull/472954
* https://github.com/NixOS/nixpkgs/pull/505138

ignore my branch name, 1.92.7 came out while I was waiting for other things to settle / get merged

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
GitHub: https://github.com/NixOS/nixpkgs/pull/505089
base-commit: 869a1ca61141917c4e430c4e4bd4fca61e6a7bc6
