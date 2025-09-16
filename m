From: "NikSneMC" <NikSneMC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spotifywm
Date: Tue, 16 Sep 2025 06:37:05 +0000
Message-ID: <443348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443348
X-GitHub-Login: NikSneMC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Run `NIXPKGS_ALLOW_UNFREE=1 nix build .#spotifywm --impure` in the repo
2. Get the error

### Can Hydra reproduce this build failure?

https://github.com/user-attachments/assets/96cab677-3018-4bc1-9e42-55c06fe305fc

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/hb9d3d03vmdalrbs0xcyg9irjmwffyl4-spotifywm-0-unstable-2022-10-25.drv' failed with exit code 2;
       last 15 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/9m6wlhrdmas4czlhm5wbya70br20s1d3-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash
       > g++ -Wall -Wextra -O3 -shared -fPIC -static-libgcc -lX11 -DSONAME="spotifywm.so" -o spotifywm.so spotifywm.cpp
       > spotifywm.cpp:12:10: fatal error: xcb/xproto.h: No such file or directory
       >    12 | #include <xcb/xproto.h>
       >       |          ^~~~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:10: spotifywm.so] Error 1
       For full logs, run:
         nix log /nix/store/hb9d3d03vmdalrbs0xcyg9irjmwffyl4-spotifywm-0-unstable-2022-10-25.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250812.005433b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/2fyl9bwhakvmp7gykgv3dhnpvwp9j8mn-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443348
