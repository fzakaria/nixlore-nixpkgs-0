From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tela-icon-theme: 2025-02-10 -> 2026-07-07, add novalkun as maintainer
Date: Thu, 17 Sep 2026 10:34:21 +0000
Message-ID: <564167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564167
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `tela-icon-theme` from `2025-02-10` to `2026-07-07` and adopts it as maintainer.

The package was left without a maintainer after figsoda's removal (see #458096, the tracking issue for adopting figsoda's former packages).

Changelog: https://github.com/vinceliuice/Tela-icon-theme/releases/tag/2026-07-07

This PR description and the commit were drafted with the assistance of Claude Code (Claude Sonnet 5); I reviewed the diff and build output myself before submitting, per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy). The commit carries the corresponding `Assisted-by` trailer.

Verified on x86_64-linux: `nix-build -A tela-icon-theme` builds successfully (`tela-icon-theme-2026-07-07`), and the source hash matches the upstream `2026-07-07` tag.

## Things done

- Built on platform:
  - [x] x86_64-linux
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
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/564167
base-commit: 977be6689effded7f3c02356cbf38169e7ba09ef
