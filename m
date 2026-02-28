From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2026-02-28
Date: Sat, 28 Feb 2026 19:25:30 +0000
Message-ID: <495284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495284
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes

> [!NOTE]
> - LTS and main variant bumps are major
> - [`CONFIG_ATH9K_AHB`](https://cateee.net/lkddb/web-lkddb/ATH9K_AHB.html) has been removed in [6.18.13 .. 6.18.15](https://gitlab.com/xanmod/linux/-/compare/6.18.13-xanmod1..6.18.15-xanmod1?from_project_id=51590166)

- **linux_xanmod:** 6.12.74 -> 6.18.15
  - Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.15-xanmod1.gz
  - Diff: https://gitlab.com/xanmod/linux/-/compare/6.12.74-xanmod1..6.18.15-xanmod1?from_project_id=51590166

- **linux_xanmod_latest:** 6.18.13 -> 6.19.5
  - Changelog: https://dl.xanmod.org/changelog/6.19/ChangeLog-6.19.5-xanmod1.gz
  - Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.13-xanmod1..6.19.5-xanmod1?from_project_id=51590166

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
GitHub: https://github.com/NixOS/nixpkgs/pull/495284
base-commit: 457378d5f35a52ad2cbae0950cef32b7d521e264
