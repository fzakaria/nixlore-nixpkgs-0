From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: stdenv/linux on powerpc64le
Date: Fri, 20 Mar 2026 20:01:13 +0000
Message-ID: <501737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501737
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

https://github.com/NixOS/nixpkgs/pull/473648 landing on master (6980bafab2c1) also broke building on powerpc64le-linux, where the bootstrap compiler is `gcc (GCC) 10.4.0`.  Presumably, following https://github.com/NixOS/nixpkgs/pull/473648#issuecomment-3892861640, the fix is a delta analogous to https://github.com/NixOS/nixpkgs/pull/489675 for this architecture?

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Attempting to build an updated gnum4 stops with its config.log containing


configure:6775: checking for C compiler version
configure:6784: gcc --version >&5
gcc (GCC) 10.4.0
Copyright (C) 2020 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

gcc: error: unrecognized command-line option '-fstrict-flex-arrays=1'
```

### Additional context

_No response_

### System metadata

 - system: `"powerpc64le-linux"`
 - host os: `Linux 6.12.17-powerpc64le-64k, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `not found`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/501737
