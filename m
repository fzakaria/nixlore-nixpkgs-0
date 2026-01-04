From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nix on aarch64-darwin (all nix versions probably)
Date: Sun, 04 Jan 2026 07:45:45 +0000
Message-ID: <476794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476794
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- master branch (26.05)

### Steps to reproduce

Actually, for me it succeeds locally.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318351731#tabs-buildsteps

### Relevant log output

```console
137/197 nix-functional-tests:ca / nix-shell                                 FAIL            4.30s   exit status 1
193/197 nix-functional-tests:flakes / shebang                               FAIL            4.31s   exit status 1
```
Details: https://cache.nixos.org/log/w34am3jyv3hpycrkfv6nzs6hx519m3yg-nix-2.28.5.drv


### Additional context

This started with PR #476256.  Maybe triggered by the mdbook changes (/cc @roberth) but maybe it's something else or an impurity.

### System metadata

_Not very relevant; I'm not able to reproduce the issue._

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476794
