From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: eli
Date: Wed, 31 Dec 2025 15:40:32 +0000
Message-ID: <475633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475633
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build -A eli`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314161198/nixlog/2

### Relevant log output
```console
Making pkg/burg/burg
make[4]: Entering directory '/build/eli-4.8.1/Eli/pkg/burg/burg'
gcc    -c -o burs.o burs.c
gcc    -c -o closure.o closure.c
gcc    -c -o delta.o delta.c
gcc    -c -o item.o item.c
gcc    -c -o list.o list.c
gcc    -c -o map.o map.c
gcc    -c -o nonterminal.o nonterminal.c
gcc    -c -o operator.o operator.c
gcc    -c -o pattern.o pattern.c
gcc    -c -o queue.o queue.c
gcc    -c -o rule.o rule.c
gcc    -c -o table.o table.c
gcc    -c -o trim.o trim.c
gcc    -c -o zalloc.o zalloc.c
gcc    -c -o be.o be.c
be.c: In function 'seminal':
be.c:335:12: error: type of 'from' defaults to 'int' [-Wimplicit-int]
  335 | static int seminal(from, to)
      |            ^~~~~~~
be.c:335:12: error: type of 'to' defaults to 'int' [-Wimplicit-int]
make[4]: *** [<builtin>: be.o] Error 1
make[4]: Leaving directory '/build/eli-4.8.1/Eli/pkg/burg/burg'
make[3]: *** [Makefile:135: alldir] Error 1
make[3]: Leaving directory '/build/eli-4.8.1/Eli/pkg/burg'
make[2]: *** [Makefile:143: alldir] Error 1
make[2]: Leaving directory '/build/eli-4.8.1/Eli/pkg'
make[1]: *** [Makefile:24: notest] Error 2
make[1]: Leaving directory '/build/eli-4.8.1/Eli'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 26.05 (Yarara), 26.05.20251127.2fad6ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/fqyqwsw82v7jr6ncgrrg7cama5sl577r-source`

### Notify maintainers

@timokau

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475633
