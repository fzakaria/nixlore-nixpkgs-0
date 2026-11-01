From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teams/libretro: add iedame
Date: Sun, 01 Nov 2026 21:15:58 +0000
Message-ID: <581937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581937
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to join the libretro team to help review and keep libretro, retroarch, and related packages up to date.

I'm already part of the Gaming team and regularly review and update gaming-related packages and tooling. Both areas align perfectly with my interests and often deal with similar packaging quirks.

For context, here are some recent libretro PRs I've reviewed (mostly simple version bumps, though):

- https://github.com/NixOS/nixpkgs/pull/572161
- https://github.com/NixOS/nixpkgs/pull/573068
- https://github.com/NixOS/nixpkgs/pull/573889
- https://github.com/NixOS/nixpkgs/pull/573907
- https://github.com/NixOS/nixpkgs/pull/581263
- https://github.com/NixOS/nixpkgs/pull/581556
- https://github.com/NixOS/nixpkgs/pull/581573

Some recent non-libretro PRs:

- https://github.com/NixOS/nixpkgs/pull/581753
- https://github.com/NixOS/nixpkgs/pull/576540
- https://github.com/NixOS/nixpkgs/pull/576375
- https://github.com/NixOS/nixpkgs/pull/576477
- https://github.com/NixOS/nixpkgs/pull/569852
- https://github.com/NixOS/nixpkgs/pull/567536

I reached out to @thiagokokada and we spoke briefly about this, so I'm opening this to formalize the request. Thank you! :)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581937
base-commit: c4cea9972fa06a3aade0ff07a95c53b2ded8b810
