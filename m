From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curlMinimal: fix build (on staging) by removing duplicate patch
Date: Sun, 09 Nov 2025 23:30:37 +0000
Message-ID: <460190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460190
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the curl build which is currently broken in staging. #458808 silently conflicted with #458142 but both were accidentally merged into staging. As-is, curl fails to build because it complains the patch is already applied in its source version.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460190 --package curlMinimal --package curl`
Commit: `804bca8429aaf887cc053266361dfe7498b02b0c`

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- curl
- curl.bin (curl.bin.bin, curl.bin.debug, curl.bin.dev, curl.bin.devdoc, curl.bin.man)
- curl.debug (curl.debug.bin, curl.debug.debug, curl.debug.dev, curl.debug.devdoc, curl.debug.man)
- curl.dev (curl.dev.bin, curl.dev.debug, curl.dev.dev, curl.dev.devdoc, curl.dev.man)
- curl.devdoc (curl.devdoc.bin, curl.devdoc.debug, curl.devdoc.dev, curl.devdoc.devdoc, curl.devdoc.man)
- curl.man (curl.man.bin, curl.man.debug, curl.man.dev, curl.man.devdoc, curl.man.man)
- curlMinimal
- curlMinimal.bin (curlMinimal.bin.bin, curlMinimal.bin.debug, curlMinimal.bin.dev, curlMinimal.bin.devdoc, curlMinimal.bin.man)
- curlMinimal.debug (curlMinimal.debug.bin, curlMinimal.debug.debug, curlMinimal.debug.dev, curlMinimal.debug.devdoc, curlMinimal.debug.man)
- curlMinimal.dev (curlMinimal.dev.bin, curlMinimal.dev.debug, curlMinimal.dev.dev, curlMinimal.dev.devdoc, curlMinimal.dev.man)
- curlMinimal.devdoc (curlMinimal.devdoc.bin, curlMinimal.devdoc.debug, curlMinimal.devdoc.dev, curlMinimal.devdoc.devdoc, curlMinimal.devdoc.man)
- curlMinimal.man (curlMinimal.man.bin, curlMinimal.man.debug, curlMinimal.man.dev, curlMinimal.man.devdoc, curlMinimal.man.man)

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/460190
base-commit: 1a02cfff40a76fa50e9643a30e4c71acfaf53fdd
