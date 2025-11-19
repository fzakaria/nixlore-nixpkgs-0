From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: at-spi2-atk/at-spi2-core on staging-next
Date: Wed, 19 Nov 2025 10:48:17 +0000
Message-ID: <463151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463151
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

git checkout staging-next

build the package

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/fjwsagyhj341k0bc9msr7192krz0iwhf-at-spi2-core-2.58.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2nrcjz3v4qlfi4gv7iab36gqbk6skbyg-at-spi2-core-2.58.1-dev
         /nix/store/xjp2jaxlbxl3jm7s75vlh1x26fzysc4y-at-spi2-core-2.58.1
       Last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7w24q7ach15pv9qd0c7jjx2i0bww40lv-at-spi2-core-2.58.1.tar.xz
       > source root is at-spi2-core-2.58.1
       > setting SOURCE_DATE_EPOCH to timestamp 1760129187 of file "at-spi2-core-2.58.1/xml/meson.build"
       > Running phase: patchPhase
       > applying patch /nix/store/zd9mjaqf835hvm6p80gkynxpk61lxbf5-timersub.patch
       > patching file meson.build
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file meson.build.rej
       For full logs, run:
         nix log /nix/store/fjwsagyhj341k0bc9msr7192krz0iwhf-at-spi2-core-2.58.1.drv
```

### Additional context

_No response_

### System metadata

darwin aarch64 github actions https://github.com/mio-19/nurpkgs/actions/runs/19473732115/job/55727885277

### Notify maintainers

@7c6f434c @bobby285271 @dasj19 @hedning @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463151
