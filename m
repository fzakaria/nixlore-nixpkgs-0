From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] libtas: 1.4.6 -> 1.4.7
Date: Mon, 16 Mar 2026 13:16:29 +0000
Message-ID: <500402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500402
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #500370

Updates libTAS to [1.4.7](https://github.com/clementgallet/libTAS/releases/tag/v1.4.7) ([changelog](https://github.com/clementgallet/libTAS/blob/v1.4.7/CHANGELOG.md#147---2025-10-06)).

## Things done

- c475eb18462ee831f1dbd91bd40500cd38b68524 bumps libTAS to 1.4.7
- 600f4f8e4313ef2594389986ed821e4dddebce82 adds libxcb as a new dependency
- e0038eae38f0354c2bb745b18698d8b7b2615912 adds libcap as a new dependency & removes the install hook trying to add `CAP_CHECKPOINT_RESTORE` capabilities to the binary.
  - while libTAS does still work without this capability, this is of course not ideal. I have some open questions/problems in [this review](https://github.com/NixOS/nixpkgs/pull/500402#discussion_r2940389721). Any answers/suggestions are welcome!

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
GitHub: https://github.com/NixOS/nixpkgs/pull/500402
base-commit: e330da915688c3053b01cf61963f31b893d1282e
