From: "MrAbhi19" <MrAbhi19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] netgen-vlsi: add MrAbhi19 as maintainer
Date: Mon, 12 Oct 2026 15:54:52 +0000
Message-ID: <573259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573259
X-GitHub-Login: MrAbhi19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adding myself (`@MrAbhi19`) as a co-maintainer of `netgen-vlsi`.

I maintain [open-eda-appimage](https://github.com/OpenSiliconHub/open-eda-appimage),
which builds and distributes AppImages for several open-source EDA tools,
including netgen and I want the nixpkgs version of `netgen-vlsi` to stay current so Nix users
get new releases promptly. I'm happy to take on the routine version-bump
maintenance — reviewing r-ryantm PRs, verifying the build and that the
`netgen` binary still works, and merging them via
`@NixOS/nixpkgs-merge-bot`.

For anything that turns into a non-trivial build failure (toolchain
regressions, upstream build-system changes, etc.), I'll coordinate with
@gonsolo rather than trying to fix it blind.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [X] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573259
base-commit: f82af84d64e72ffafbaf116935d416dea81700a6
