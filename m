From: "karpfediem" <karpfediem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mgmt: unstable-2022-10-24 -> 1.0.1
Date: Wed, 29 Oct 2025 16:47:58 +0000
Message-ID: <456777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456777
X-GitHub-Login: karpfediem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves https://github.com/NixOS/nixpkgs/issues/453975

Updated mgmt from unstable-2022-10-24 -> 1.0.1

Release Notes for 1.0.0
https://github.com/purpleidea/mgmt/blob/master/docs/release-notes/1.0.0
https://github.com/purpleidea/mgmt/releases/tag/1.0.0

Release Notes for 1.0.1
https://github.com/purpleidea/mgmt/blob/master/docs/release-notes/1.0.1
https://github.com/purpleidea/mgmt/releases/tag/1.0.1

Release 1.0.1 contains a fix so `mgmt` compiles under go1.25 (https://github.com/purpleidea/mgmt/commit/307660e9bceebe4c6b6bb9676e8f7e6427e24c36) .
This fix addresses the same build failure as seen in https://github.com/NixOS/nixpkgs/issues/453975.

I've also added myself to the package's maintainer list since i am contributor to mgmt and personally have interest keeping it up to date here in the future.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/456777
base-commit: 19cd8adce027b9d495bba3ea7941a8c7d4ce5de5
