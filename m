From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] udpipe1: init at version 1.4.0
Date: Wed, 05 Nov 2025 13:21:31 +0000
Message-ID: <458819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458819
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UDPipe is a trainable pipeline for natural language tokenizing, tagging, lemmatizing and parsing Universal Treebanks and other CoNLL-U files.

Upstream: https://github.com/ufal/udpipe?tab=readme-ov-file

Homepage: https://ufal.mff.cuni.cz/udpipe

(This package is named `udpipe1` because UDPipe 2 is a more or less complete rewrite; UDPipe 1 is written in C++ and runs fast on CPU, while UDPipe 2 is mostly written in Python and requires a GPU to run reasonably quick, along with model incompatibilities.)

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [X] [Package tests] at `passthru.tests`.
        - The only tests provided by udpipe itself are a build with `treat_warnings_as_errors` – which fails. Added some simple version checks. I am able to use the program from `result/bin/udpipe` and `result/bin/udpipe_server`
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
       - This command just ate all my 16G of RAM :-( – it appears [I'm not the only one](https://github.com/Mic92/nixpkgs-review/issues/103)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/458819
base-commit: a20ddbc1c43f9765ba44de028d9f3ab2599a3573
