From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] bashdb: 5.0-1.1.2 -> 5.2-1.1.2-unstable-2025-06-07
Date: Wed, 03 Sep 2025 12:50:37 +0000
Message-ID: <439846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439846
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Update bashdb and fix the build

related to #436622

Does still have some issues
```
$ ./result/bin/bashdb ./maintainers/scripts/eval-release.sh
bash debugger, bashdb, release 5.2-1.1.2

Copyright 2002-2004, 2006-2012, 2014, 2016-2019, 2021, 2023-2024 Rocky Bernstein
This is free software, covered by the GNU General Public License, and you are
welcome to change it and/or distribute copies of it under certain conditions.

/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/lib/processor.sh: line 45: set: emacs: invalid option name
/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/lib/help.sh: line 40: complete: command not found
/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/lib/help.sh: line 40: complete: command not found
/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/lib/help.sh: line 40: complete: command not found
/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/lib/help.sh: line 40: complete: command not found
/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/lib/help.sh: line 40: complete: command not found
/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/command/eval.sh: line 69: complete: command not found
/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/lib/help.sh: line 40: complete: command not found
/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/lib/help.sh: line 40: complete: command not found
/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/lib/help.sh: line 40: complete: command not found
/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/lib/help.sh: line 40: complete: command not found
/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/lib/help.sh: line 40: complete: command not found
/nix/store/1l796xv4qwg18109h7j22k3pgaj3g886-bashdb-5.2-1.1.2-unstable-2025-06-07/share/bashdb/lib/help.sh: line 40: complete: command not found
(/home/user/projects/personal/nixpkgs/maintainers/scripts/eval-release.sh:3):
3:	if [[ -z "$VERBOSE" ]]; then
bashdb<0>
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/439846
base-commit: 0e2261d72f0c5014e400c81cd69670d12723c43e
