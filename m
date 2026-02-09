From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] linux_xanmod, linux_xanmod_latest: 2026-02-11
Date: Mon, 09 Feb 2026 07:19:01 +0000
Message-ID: <488629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488629
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/pull/490202
Closes https://github.com/NixOS/nixpkgs/pull/489866

## Changes

2026-02-08

- **linux_xanmod:** 6.12.68 -> 6.12.69
  - Changelog: https://dl.xanmod.org/changelog/6.12/ChangeLog-6.12.69-xanmod1.gz
  - Diff: https://gitlab.com/xanmod/linux/-/compare/6.12.68-xanmod1..6.12.69-xanmod1?from_project_id=51590166

- **linux_xanmod_latest:** 6.18.8 -> 6.18.9
  - Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.9-xanmod1.gz
  - Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.8-xanmod1..6.18.9-xanmod1?from_project_id=51590166

2026-02-11

- **linux_xanmod**: 6.12.69 -> 6.12.70
  - Changelog: https://dl.xanmod.org/changelog/6.12/ChangeLog-6.12.70-xanmod1.gz
  - Diff: https://gitlab.com/xanmod/linux/-/compare/6.12.69-xanmod1..6.12.70-xanmod1?from_project_id=51590166

- **linux_xanmod_latest**: 6.18.9 -> 6.18.10
  - Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.10-xanmod1.gz
  - Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.9-xanmod1..6.18.10-xanmod1?from_project_id=51590166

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
GitHub: https://github.com/NixOS/nixpkgs/pull/488629
base-commit: 586ad12c4d9372fdf702c1f5a2e2f60d93d5bc10
