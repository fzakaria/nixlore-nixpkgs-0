From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: expand-response-params (on riscv64-linux)
Date: Wed, 13 May 2026 21:48:39 +0000
Message-ID: <519932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519932
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

See https://github.com/Pandapip1/nixos-linux-rt/actions/runs/25827755166/job/75885298202

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/c9gf76p92n6n4933ilifdxi2npsz6ji0-expand-response-params.drv'.
         Reason: builder failed with exit code 139.
         Output paths:
           /nix/store/pg11yjn6k2p8ciadj750vrq3nndkzlzf-expand-response-params
         Last 7 log lines:
         > Running phase: unpackPhase
         > Running phase: patchPhase
         > Running phase: updateAutotoolsGnuConfigScriptsPhase
         > Running phase: configurePhase
         > no configure script, doing nothing
         > Running phase: buildPhase
         > /nix/store/hf467shdmb2grak3wsw0nb1x8qnn0vw1-bootstrap-stage1-stdenv-linux/setup: line 1769:    30 Segmentation fault         NIX_CC_USE_RESPONSE_FILE=0 "$CC" -std=c99 -O3 -o "expand-response-params" expand-response-params.c
         For full logs, run:
           nix log /nix/store/c9gf76p92n6n4933ilifdxi2npsz6ji0-expand-response-params.drv
```

### Additional context

_No response_

### System metadata

*N.A.* (github actions, don't have local RISC-V computer to test with)

### Notify maintainers

@NixOS/exotic-platform-maintainers 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/519932
