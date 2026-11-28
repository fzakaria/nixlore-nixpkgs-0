From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nix-run
Date: Sat, 28 Nov 2026 17:23:03 +0000
Message-ID: <594646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594646
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

build nix-run

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/355549398

### Relevant log output
```console
configureFlags: --verbose --prefix=/nix/store/5qhvqzqbjx9cjf5zj6l91dfxz7lk3kpw-nix-run-0.1.0.0-alpha.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/1xfxxih9pc68gzf4bkp7g8xpm95nyz8j-nix-run-0.1.0.0-alpha.2-doc/share/doc/nix-run-0.1.0.0-alpha.2 --with-gcc=gcc --package-db=/build/tmp.vAfH0ZVOdE/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --extra-lib-dirs=/nix/store/bqjm20hrkjmrpi41mlf3iw5rqxasmivf-ncurses-6.6/lib --extra-lib-dirs=/nix/store/sbkixlys5sf8y4lkq497bpaw0knijcdk-libffi-3.8.1/lib --extra-lib-dirs=/nix/store/y9h6fxrvng2xia7a6pj77svk51zh6hh7-elfutils-0.195/lib --extra-lib-dirs=/nix/store/lxqzn2v9c86rc5v2jjsayq4zxfbwxym5-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wv3vnclvpqlxngqvk0mh7ypz3smkyl0z-numactl-2.0.18/lib
Using Parsec parser
Configuring nix-run-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    base >=4.20.2.0 && <4.21
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-19fe:Distribution.Simple.Configure
```
### Additional context

Oh Haskell

### System metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.15, NixOS, 26.11 (Zokor), 26.11pre1125864.2786a2a72088`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.0`
 - nixpkgs: `/nix/store/47imfb2qxp4l6h0a9a5rchyw6gcp553r-nixpkgs-src-patched`
```
### Notify maintainers

@WeetHet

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

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594646
