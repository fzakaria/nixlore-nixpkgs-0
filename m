From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spnavcfg
Date: Mon, 31 Aug 2026 16:11:16 +0000
Message-ID: <558459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558459
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build github:nixos/nixpkgs/01244f0f5d1973cb30d5ebb4818d6622acd5e9e1#spnavcfg`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343710864/step/2/log

### Relevant log output
```console
Running phase: buildPhase
build flags: SHELL=/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/bash
clang++ -pedantic -Wall -g -O3 -I. -I/nix/store/kjl3y83ph1sd5hvpg4jnfi7gjd2qsqp7-spnavcfg-1.3/include -fPIC -std=c++17 -F/nix/store/rl369sq0ygrmzrxaqj81wli3z2g8ff50-qtbase-6.11.2/lib -DQT_WIDGETS_LIB -F/nix/store/rl369sq0ygrmzrxaqj81wli3z2g8ff50-qtbase-6.11.2/lib -DQT_GUI_LIB -F/nix/store/rl369sq0ygrmzrxaqj81wli3z2g8ff50-qtbase-6.11.2/lib -DQT_CORE_LIB -I/nix/store/rl369sq0ygrmzrxaqj81wli3z2g8ff50-qtbase-6.11.2/lib/QtWidgets.framework/Headers -I/nix/store/rl369sq0ygrmzrxaqj81wli3z2g8ff50-qtbase-6.11.2/lib/QtWidgets.framework -I/nix/store/rl369sq0ygrmzrxaqj81wli3z2g8ff50-qtbase-6.11.2/lib/QtGui.framework/Headers -I/nix/store/rl369sq0ygrmzrxaqj81wli3z2g8ff50-qtbase-6.11.2/lib/QtGui.framework -I/nix/store/rl369sq0ygrmzrxaqj81wli3z2g8ff50-qtbase-6.11.2/lib/QtCore.framework/Headers -I/nix/store/rl369sq0ygrmzrxaqj81wli3z2g8ff50-qtbase-6.11.2/lib/QtCore.framework -I/nix/store/rl369sq0ygrmzrxaqj81wli3z2g8ff50-qtbase-6.11.2/mkspecs/macx-clang -I/nix/store/rl369sq0ygrmzrxaqj81wli3z2g8ff50-qtbase-6.11.2/include  -MMD   -c -o src/main.o src/main.cc
clang -pedantic -Wall -g -O3 -I. -I/nix/store/kjl3y83ph1sd5hvpg4jnfi7gjd2qsqp7-spnavcfg-1.3/include -fPIC  -MMD   -c -o src/spnavcfg.o src/spnavcfg.c
In file included from src/spnavcfg.c:20:
/nix/store/5hz1qvydwa0b3i462hr03nqzq5i1ppd0-libspnav-1.2/include/spnav.h:33:10: fatal error: 'X11/Xlib.h' file not found
   33 | #include <X11/Xlib.h>
      |          ^~~~~~~~~~~~
1 error generated.
make: *** [<builtin>: src/spnavcfg.o] Error 1
```
### Additional context

only fails on darwin systems

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/p9br0y2kmil5j5k85jczva3kdqy6hmnj-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558459
