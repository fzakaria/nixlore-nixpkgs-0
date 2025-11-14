From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskell.packages.ghc984.haskell-language-server
Date: Fri, 14 Nov 2025 09:47:17 +0000
Message-ID: <461522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461522
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
nix-shell -p haskell.packages.ghc984.haskell-language-server -I nixpkgs=channel:nixos-unstable
```

> [!NOTE]
> - https://github.com/NixOS/nixpkgs/pull/458029 has already landing within nixos-unstable: https://nixpkgs-tracker.ocfox.me/?pr=458029

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313334488

### Relevant log output

```console
Using haddock version 2.30.0 found on system at:
/nix/store/q1jvlnj4shim0k399iq7fm35zi2blz26-ghc-9.8.4/bin/haddock-ghc-9.8.4
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.69 found on system at:
/nix/store/q1jvlnj4shim0k399iq7fm35zi2blz26-ghc-9.8.4/bin/hpc-ghc-9.8.4
Using hsc2hs version 0.68.10 found on system at:
/nix/store/q1jvlnj4shim0k399iq7fm35zi2blz26-ghc-9.8.4/bin/hsc2hs-ghc-9.8.4
Using hscolour version 1.25 found on system at:
/nix/store/lrqdga4ypyi17hv75bnlpmgnck5i3zf6-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/1rrjjyl7davy8znlykxzxwrsxkmxbvbq-binutils-wrapper-2.44/bin/ld.gold
No pkg-config found
Using runghc version 9.8.4 found on system at:
/nix/store/q1jvlnj4shim0k399iq7fm35zi2blz26-ghc-9.8.4/bin/runghc-9.8.4
Using strip version 2.44 found on system at:
/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/strip
Using tar found on system at:
/nix/store/5n1c49bsywrikgz3qs11rk8c34ibfj36-gnutar-1.35/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`

### Notify maintainers

@maralorn 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461522
