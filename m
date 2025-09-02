From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beammp-launcher: init at 2.7.0
Date: Tue, 02 Sep 2025 13:38:58 +0000
Message-ID: <439559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439559
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created derivation for [**BeamMP Launcher**](https://github.com/BeamMP/BeamMP-Launcher), a launcher for the BeamMP mod for BeamNG.drive.

Based on previous work of:
- @invertedEcho, at PR #413940
- @the-furry-hubofeverything, at https://github.com/the-furry-hubofeverything/hubble-systems/commit/9b3d4585f2b4cc2bb0bef99c50cf65da4d76641a
- @Andy3153 (me), at https://github.com/Andy3153/my-nixpkgs/commit/1243bc018538b67056b951d52adda6993375b7ce

BeamMP currently has some problems with their SSL certificates (https://github.com/BeamMP/BeamMP-Launcher/issues/186), so, until things are fixed on their side, in order to test this program, you have to resort to a hack. The way I test is like this: https://github.com/Andy3153/nixos-rice/commit/78eddffc7ddb76d112ce3a2f23ea7f0436d51566. Hashes might change for that cert.

I already tested/played with this setup for hours, so I can say it works.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/439559
base-commit: b48fdaf267b0231e1a601c8f2e596ed110c1fce5
