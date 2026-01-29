From: "takeokunn" <takeokunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] textlint-rule-preset-japanese: init at 10.0.4
Date: Thu, 29 Jan 2026 20:14:37 +0000
Message-ID: <485125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485125
X-GitHub-Login: takeokunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [textlint-rule-preset-japanese](https://github.com/textlint-ja/textlint-rule-preset-japanese), a textlint rule preset for Japanese text linting.

This preset includes 12 rules for general Japanese document writing:
- max-ten (comma limit)
- no-doubled-conjunctive-particle-ga
- no-doubled-conjunction
- no-double-negative-ja
- no-doubled-joshi
- sentence-length
- no-dropping-the-ra
- no-mix-dearu-desumasu
- no-nfd
- no-invalid-control-character
- no-zero-width-spaces
- no-kangxi-radicals

cc: @natsukium

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/485125
base-commit: 80a18658b880a7a4351d32b2fc71261e2f23cf34
