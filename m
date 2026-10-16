From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: netbsd.getent
Date: Fri, 16 Oct 2026 13:47:05 +0000
Message-ID: <574851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574851
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build -A getent`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/unstable/netbsd.getent.aarch64-darwin

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/y6ilpnx0yx169872sicyzg1zh60q5y45-getent-netbsd-filtered-src
source root is getent-netbsd-filtered-src
Running phase: patchPhase
applying patch /nix/store/qzj95i91h4y95q84wcavsdc0n6qnhgl7-getent.patch
patching file usr.bin/getent/getent.c
Hunk #8 FAILED at 361.
Hunk #9 FAILED at 623.
2 out of 9 hunks FAILED -- saving rejects to file usr.bin/getent/getent.c.rej
```

### Additional context

Patch failure, so fails on all arches

Broken in https://github.com/NixOS/nixpkgs/pull/573715 cc @Ericson2314 

### System metadata

hydra

### Notify maintainers

@alyssais 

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

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574851
