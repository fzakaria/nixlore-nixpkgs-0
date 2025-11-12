From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Wed, 12 Nov 2025 19:23:24 +0000
Message-ID: <461021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra: [313983934](https://hydra.nixos.org/build/313983934) on langchain-community, the rest are mostly `nixpkgs-review` cleanups.

1. `python3Packages.langchain-classic: init at 1.0.0` , adopts [CHANGELOG]()
2. `python3Packages.langchain-core: 1.0.0 -> 1.0.7` to support `langchain-community` [CHANGELOG](https://github.com/langchain-ai/langchain/releases/tag/langchain-core%3D%3D1.0.7) [DIFF](https://github.com/langchain-ai/langchain/compare/langchain-core%3D%3D1.0.0...langchain-core%3D%3D1.0.7)
3. `python3Packages.langchain-openai: 1.0.1 -> 1.0.3` that fixes a broken test [CHANGELOG](https://github.com/langchain-ai/langchain/releases/tag/langchain-openai%3D%3D1.0.3) [DIFF](https://github.com/langchain-ai/langchain/compare/langchain-openai%3D%3D1.0.1...langchain-openai%3D%3D1.0.3)
4. `python3Packages.langchain-community: 0.3.27 -> 0.4.1` and fixes test collection errors [CHANGELOG](https://github.com/langchain-ai/langchain-community/releases/tag/libs%2Fcommunity%2Fv0.4.1) [DIFF](https://github.com/langchain-ai/langchain-community/compare/libs/community/v0.3.27...libs/community/v0.4.1)
5. `python3Packages.langchain-experimental: 0.3.4 -> 0.4.0`, adopts [CHANGELOG](https://github.com/langchain-ai/langchain-experimental/releases/tag/libs%2Fexperimental%2Fv0.4.0) [DIFF](https://github.com/langchain-ai/langchain-experimental/compare/libs/experimental/v0.3.4...libs/experimental/v0.4.0)
6. `python3Packages.langchain-mongodb: 0.2.0 -> 0.8.0` [CHANGELOG]() [DIFF]()
7. `python3Packages.langgraph-store-mongodb: init at 1.0.1` [CHANGELOG](https://github.com/langchain-ai/langchain-mongodb/releases/tag/libs%2Flanggraph-store-mongodb%2Fv0.1.1)
8. `python3Packages.langchain-groq: 1.0.0 -> 1.0.1` that fixes a broken test [CHANGELOG](https://github.com/langchain-ai/langchain/releases/tag/langchain-groq%3D%3D1.0.1) [DIFF](https://github.com/langchain-ai/langchain/compare/langchain-groq%3D%3D1.0.0...langchain-groq%3D%3D1.0.1)
9. `python3Packages.langgraph-mistralai: 1.0.0 -> 1.0.1` due to broken tests [CHANGELOG](https://github.com/langchain-ai/langchain/releases/tag/langchain-mistralai%3D%3D1.0.1) [DIFF](https://github.com/langchain-ai/langchain/compare/langchain-mistralai%3D%3D1.0.0...langchain-mistralai%3D%3D1.0.1)
10. `python3Packages.langgraph-checkpoint-mongodb: init at 0.3.0`, adopt [CHANGELOG](https://github.com/langchain-ai/langchain-mongodb/releases/tag/libs%2Flanggraph-checkpoint-mongodb%2Fv0.3.0)

Fixes #461605
Supersedes #460914
ZHF: #457852

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin **requires working pyarrow**
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/461021
base-commit: 8ac50fca73b735696f129d7f4bf7d3c6ef60cc65
