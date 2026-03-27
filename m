From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libretro-fbalpha2012
Date: Fri, 27 Mar 2026 08:38:21 +0000
Message-ID: <503990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503990
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

export NIXPKGS_ALLOW_UNFREE=1

nix build nixpkgs#retroarch-full --impure

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/dlwbnfmd9klmwbskswg0dr2a6qyn55ir-libretro-fbalpha2012-0-unstable-2025-12-12.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/lx5xzc7i9bkdyxzc0mvx421rm45hg9wg-libretro-fbalpha2012-0-unstable-2025-12-12
       Last 25 log lines:
       >    74 | #include "ints.h"
       >       |          ^~~~~~~~
       > compilation terminated.
       > make: *** [makefile.libretro:812: src/burner/ioapi.o] Error 1
       > make: *** Waiting for unfinished jobs....
       > make: *** [makefile.libretro:812: src/burner/unzip.o] Error 1
       > src/burn/snd/ay8910.c: In function 'AY8910Scan':
       > src/burn/snd/ay8910.c:806:42: warning: '%d' directive writing between 1 and 11 bytes into a region of size 8 [-Wformat-overflow=]
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9-cachyos, NixOS, 26.05 (Yarara), 26.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/z998fw1in6x3g7rixdbg8gcsfnxmylpb-nixpkgs-patched`


### Notify maintainers

@aanderse @thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503990
