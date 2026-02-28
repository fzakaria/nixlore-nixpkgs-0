From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pihole-ftl
Date: Sat, 28 Feb 2026 23:12:10 +0000
Message-ID: <495341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495341
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build .#pihole-ftl

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/323001047/nixlog/1

### Relevant log output

```console
┏━ 1 Errors:
┃ error: Cannot build '/nix/store/iw58d47mpc0mzwczrm7kh7j787xcv19c-pihole-ftl-6.4.1.drv'.
┃        Reason: builder failed with exit code 1.
┃        Output paths:
┃          /nix/store/2i9xdn9hmm84b3sh2gbn80dagf9nrdnz-pihole-ftl-6.4.1
┃        Last 8 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/ccbhm04f500v9qdnx3b991bg5cnfyynm-source
┃        > source root is source
┃        > Running phase: patchPhase
┃        > applying patch /nix/store/qzxrp2x72h6vbfx1rmidyrrr853lf67h-disable-redirect-root.patch
┃        > patching file src/webserver/webserver.c
┃        > Hunk #1 FAILED at 720.
┃        > 1 out of 1 hunk FAILED -- saving rejects to file src/webserver/webserver.c.rej
┃        For full logs, run:
┃          nix log /nix/store/iw58d47mpc0mzwczrm7kh7j787xcv19c-pihole-ftl-6.4.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 26.05 (Yarara), 26.05.20260223.2fc6539`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.3`
 - nixpkgs: `/nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source`

### Notify maintainers

@averyvigolo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495341
