From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tet: drop
Date: Wed, 10 Sep 2025 21:30:13 +0000
Message-ID: <441896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441896
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although this builds, it is in a miserable state and hasn't been touched in ~10 years.
```
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patching script interpreter paths in /nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/scripts/vres: interpreter directive changed from "#!/usr/bin/awk -f" to "/nix/store/03nvbw411p097h6yxjghc33rbcrjfb9d-gawk-5.3.2/bin/awk -f"
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/api/src/build_fail_tool: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/api/src/exectool: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/api/src/stest8: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/api/src/cleantool: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/api/src/stest7: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/api/src/buildtool: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/SHELL-API/ts/chmod/chmod-tc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/SHELL-API/ts/uname/uname-tc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/SHELL-API/bin/cleantool: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/SHELL-API/bin/install: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/SHELL-API/bin/buildtool: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/contrib/capi/Setup: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/lib /nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/bin
/nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8
```
```
In file included from tcc.c:81:
tcc.c: In function 'main':
../inc/dtmac.h:489:33: error: implicit declaration of function 'getopt' [-Wimplicit-function-declaration]
  489 | #  define GETOPT(A, B, C)       getopt((A), (B), (C))
      |                                 ^~~~~~
tcc.c:204:21: note: in expansion of macro 'GETOPT'
```
```
zsh: /nix/store/k58l5wv7f6wrihv65bb3n1vsvaxnl464-tet-3.8/bin/tet_start: bad interpreter: /bin/ksh: no such file or directory
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/441896
base-commit: d7646760bab4922c2d94b0c34413e8c6a4a37ab9
