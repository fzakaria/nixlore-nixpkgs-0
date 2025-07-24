From: "vytskalt" <vytskalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.aarch64-multiplatform.deno
Date: Thu, 24 Jul 2025 20:41:42 +0000
Message-ID: <428155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428155
X-GitHub-Login: vytskalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

run `nix build nixpkgs#pkgsCross.aarch64-multiplatform.deno -v -L`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
...
deno-aarch64-unknown-linux-gnu>    Compiling deno v2.2.12 (/build/source/cli)
deno-aarch64-unknown-linux-gnu> error: linking with `/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/cc` failed: exit status: 1
...
deno-aarch64-unknown-linux-gnu>   |
deno-aarch64-unknown-linux-gnu>   = note: /nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: /build/source/target/release/deps/libv8-375dd4fcc63e87a1.rlib(binding.o): Relocations in generic ELF (EM: 183)
deno-aarch64-unknown-linux-gnu>           /nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: /build/source/target/release/deps/libv8-375dd4fcc63e87a1.rlib(binding.o): Relocations in generic ELF (EM: 183)
deno-aarch64-unknown-linux-gnu>           /nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: /build/source/target/release/deps/libv8-375dd4fcc63e87a1.rlib(binding.o): Relocations in generic ELF (EM: 183)
deno-aarch64-unknown-linux-gnu>           /nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: /build/source/target/release/deps/libv8-375dd4fcc63e87a1.rlib(binding.o): Relocations in generic ELF (EM: 183)
deno-aarch64-unknown-linux-gnu>           /nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: /build/source/target/release/deps/libv8-375dd4fcc63e87a1.rlib(binding.o): Relocations in generic ELF (EM: 183)
deno-aarch64-unknown-linux-gnu>           /nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: /build/source/target/release/deps/libv8-375dd4fcc63e87a1.rlib(binding.o): Relocations in generic ELF (EM: 183)
...
```

### Additional context

It only doesn't work when cross compiling on a different architecture machine, not when building on a native aarch64 machine

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250523.11cb351`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/5j5y90a6m6jssvg2xybf86xgkjfa4zab-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428155
