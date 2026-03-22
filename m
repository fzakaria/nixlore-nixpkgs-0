From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] emacs: bump elisp packages
Date: Sun, 22 Mar 2026 01:07:01 +0000
Message-ID: <502084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502084
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- emacs-overlay commit: 2f30afcd2ca141e1cf9745439fffcf5fb044dfc8
- build failures
  - [X] emacs-kubernetes-evil-20220625.534: its dependency kubernetes [was removed from MELPA][1] for now
  - [X] emacs-lichess-20260203.1027: fixed by bumping package-build in #502085
  - [ ] emacs-mew-20260310.511: [upstream PR][2]
  - [ ] emacs-php-fill-1.1.1: [upstream PR][3]
  - [ ] emacs-poly-R-20250502.1525: [upstream report][4]
  - [ ] emacs-gptel-forge-prs-20251216.923: [upstream report][5]
  - [ ] emacs-edit-metadata-20260210.2022: sent a patch to the author of emacs.pkgs.exiftool
- previous bump: #494565

[5]: https://github.com/magit/forge/issues/828
[4]: https://github.com/polymode/polymode/pull/359#issuecomment-3991121833
[1]: https://github.com/kubernetes-el/kubernetes-el/issues/383
[2]: https://github.com/kazu-yamamoto/Mew/pull/216
[3]: https://github.com/arielenter/php-fill.el/pull/1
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
GitHub: https://github.com/NixOS/nixpkgs/pull/502084
base-commit: 6f57233eb278a6aacc76e9659735df925b80ae29
