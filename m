From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] emacs: bump elisp packages
Date: Wed, 20 Aug 2025 21:54:52 +0000
Message-ID: <435408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435408
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- emacs-overlay commit: 3b3e842cce376e332b0a4606ca18a846fbc49430
- [hydra](https://hydra.nix-community.org/eval/569073?filter=x86_64-linux.unstable.packages.)
- new failed toplevel builds:
  - [X] [emacs-euslisp-mode-20170830.1929](https://hydra.nix-community.org/build/7060240): [upstream report](https://github.com/iory/euslisp-mode/issues/5)
  - [X] [emacs-iso-date-1.0.3](https://hydra.nix-community.org/build/7061539): [upstream report](https://debbugs.gnu.org/cgi/bugreport.cgi?bug=79283)
  - [ ] [emacs-ninetyfive-20250819.2039](https://hydra.nix-community.org/build/7071648): [upstream report](https://github.com/ninetyfive-gg/ninetyfive.el/issues/19)
  - [X] [emacs-verilog-ext-20250812.1625](https://hydra.nix-community.org/build/7074363): [upstream report](https://github.com/gmlarumbe/verilog-ext/issues/32)
  - [X] [emacs-vhdl-ext-20250806.1615](https://hydra.nix-community.org/build/7074329): [upstream report](https://github.com/gmlarumbe/vhdl-ext/issues/15)
  - [X] [emacs-zim-wiki-mode-20250425.2345](https://hydra.nix-community.org/build/7074653): [upstream report](https://github.com/WillForan/zim-wiki-mode/issues/12)

## Things done

- Built on platform:
  - [X] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/435408
base-commit: 4c202d26483c5ccf3cb95e0053163facde9f047e
