From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cdxgen: 11.0.3 -> 11.10.0
Date: Mon, 27 Oct 2025 12:52:55 +0000
Message-ID: <456196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456196
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://github.com/CycloneDX/cdxgen/releases/tag/v11.10.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.9.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.8.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.7.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.6.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.5.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.4.4
https://github.com/CycloneDX/cdxgen/releases/tag/v11.4.3
https://github.com/CycloneDX/cdxgen/releases/tag/v11.4.2
https://github.com/CycloneDX/cdxgen/releases/tag/v11.4.1
https://github.com/CycloneDX/cdxgen/releases/tag/v11.4.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.3.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.2.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.1.0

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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456196`
Commit: `66b13829ca7093ad817cc5ed4a0bf095a7176e1b`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- cdxgen
- dep-scan
- dep-scan.dist

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/456196
base-commit: 660cd4ab706327664fdfc983f1c543bb7e520ee4
