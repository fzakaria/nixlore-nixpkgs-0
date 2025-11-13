From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] textlint-rule-diacritics: unbreak
Date: Thu, 13 Nov 2025 13:21:52 +0000
Message-ID: <461245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461245
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #457852
```console
> hydra-check textlint-rule-diacritics
Build Status for nixpkgs.textlint-rule-diacritics.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.textlint-rule-diacritics.x86_64-linux
✖ (Failed)  textlint-rule-diacritics-1.0.0-unstable-2023-01-05  2025-11-13  https://hydra.nixos.org/build/313265330
✖ (Failed)  textlint-rule-diacritics-1.0.0-unstable-2023-01-05  2025-11-11  https://hydra.nixos.org/build/310491606
✖ (Failed)  textlint-rule-diacritics-1.0.0-unstable-2023-01-05  2025-10-10  https://hydra.nixos.org/build/308931917
✖ (Failed)  textlint-rule-diacritics-1.0.0-unstable-2023-01-05  2025-09-11  https://hydra.nixos.org/build/307011227
✖ (Failed)  textlint-rule-diacritics-1.0.0-unstable-2023-01-05  2025-08-25  https://hydra.nixos.org/build/305692259
✖ (Failed)  textlint-rule-diacritics-1.0.0-unstable-2023-01-05  2025-07-27  https://hydra.nixos.org/build/303467467
✖ (Failed)  textlint-rule-diacritics-1.0.0-unstable-2023-01-05  2025-07-14  https://hydra.nixos.org/build/302494677
✖ (Failed)  textlint-rule-diacritics-1.0.0-unstable-2023-01-05  2025-06-19  https://hydra.nixos.org/build/300689596
✖ (Failed)  textlint-rule-diacritics-1.0.0-unstable-2023-01-05  2025-05-16  https://hydra.nixos.org/build/297249902
✖ (Failed)  textlint-rule-diacritics-1.0.0-unstable-2023-01-05  2025-05-06  https://hydra.nixos.org/build/296254461
```
## Things done

After this change
```console
> nix-build --attr pkgs.textlint-rule-diacritics.passthru.tests
/nix/store/b7fk6anrap4zhmsfzrlkv79i008k6m73-textlint-rule-diacritics-test
```
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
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

cc: @natsukium

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/461245
base-commit: 2feff92fed1582bfce56ddcaa61fefa003ddd310
