From: "hendrikheil" <hendrikheil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.bertopic: init at 0.17.3 + pyqtree, pylabeladjust, datamapplot
Date: Wed, 06 Aug 2025 09:55:31 +0000
Message-ID: <431406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431406
X-GitHub-Login: hendrikheil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR primarily aims to init [bertopic](https://github.com/MaartenGr/BERTopic) at 0.17.3. Bertopic itself as an optional dependency on datamapplot, which itself had two unpackaged python packages, both of which I added in this PR as well.

BERTopic is a topic modeling technique that leverages transformers and c-TF-IDF to create dense clusters allowing for easily interpretable topics whilst keeping important words in the topic descriptions.

There are two sets of optional dependency extras that I did not opt to add, as the dependencies are rather large and probably deserves their own PRs. Both dependencies being for for embedding backends, [flair](https://github.com/flairNLP/flair) and use, which depends on tensorflow_hub and tensorflow_text.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `fbe8125a3fcc8d80330f795b96a3957548ed52a6`

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python312Packages.bertopic
- python312Packages.bertopic.dist
- python312Packages.datamapplot
- python312Packages.datamapplot.dist
- python312Packages.pylabeladjust
- python312Packages.pylabeladjust.dist
- python312Packages.pyqtree
- python312Packages.pyqtree.dist
- python313Packages.bertopic
- python313Packages.bertopic.dist
- python313Packages.datamapplot
- python313Packages.datamapplot.dist
- python313Packages.pylabeladjust
- python313Packages.pylabeladjust.dist
- python313Packages.pyqtree
- python313Packages.pyqtree.dist

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/431406
base-commit: 77664c146ca7b4d9ab77697a8a0c39d42a499df2
