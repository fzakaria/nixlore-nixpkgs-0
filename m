From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: legends-of-equestria
Date: Tue, 30 Dec 2025 05:11:56 +0000
Message-ID: <475222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475222
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

build the src attribute with substituters ""

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯ nix build .#legends-of-equestria.src --substituters ""

error: Cannot build '/nix/store/rmdyvdgjbzsc09g08clbdli1daj73m6n-mega-loe.drv'.
       Reason: builder failed with exit code 9.
       Output paths:
         /nix/store/5gp95358sa5aik2ncz6fksqfmlw66ag8-mega-loe
       Last 2 log lines:
       > [Initiating MEGAcmd server in background. Log: /build/tmp.8FXsxE83fy/.megaCmd/megacmdserver.log]
       > [err: 05:07:39] Failed to get public node: Not found
       For full logs, run:
         nix log /nix/store/rmdyvdgjbzsc09g08clbdli1daj73m6n-mega-loe.drv
```

### Additional context


More complete build logs: https://instance-20251227-2125.tail5ca7.ts.net/srcbot/logs/473846/legends-of-equestria.src.log

_No response_

### System metadata

✦ ❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 26.05 (Yarara), 26.05.20251204.4c25e2d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.0`
 - nixpkgs: `not found`

### Notify maintainers

@UlyssesZh 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475222
