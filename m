From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libhsts-0.1.0
Date: Tue, 29 Jul 2025 14:28:57 +0000
Message-ID: <429366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429366
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build [libhsts-0.1.0](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/li/libhsts/package.nix) or any package that depends on it such as [wget2](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/wg/wget2/package.nix).

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303381555

### Relevant log output

```console
error: builder for '/nix/store/vh2wf4d558b42mald77w1dgnlwgcqd5p-libhsts-0.1.0.drv' failed with exit code 1;
       last 19 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/hxy2dvl2kbmj9x82v7882khnz3bp5n6i-source
       > source root is source
       > Running phase: patchPhase
       > /build/source/tests /build/source
       > /build/source
       > patching script interpreter paths in src/hsts-make-dafsa
       > src/hsts-make-dafsa: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python"
       > Running phase: autoreconfPhase
       > autoreconf: export WARNINGS=
       > autoreconf: Entering directory '.'
       > autoreconf: running: autopoint --force
       > autopoint: *** The AM_GNU_GETTEXT_VERSION declaration in your configure.ac
       >                file requires the infrastructure from gettext-
       > 0.18.2 but this version
       >                is older. Please upgrade to gettext-
       > 0.18.2 or newer.
       > autopoint: *** Stop.
       > autoreconf: error: autopoint failed with exit status: 1
       For full logs, run:
         nix log /nix/store/vh2wf4d558b42mald77w1dgnlwgcqd5p-libhsts-0.1.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.11 (Xantusia), 25.11.20250725.7fd36ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429366
