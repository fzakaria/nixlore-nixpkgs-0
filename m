From: "azizsayfiddin" <azizsayfiddin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: winboat
Date: Mon, 17 Nov 2025 08:12:51 +0000
Message-ID: <462513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462513
X-GitHub-Login: azizsayfiddin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

winboat fails to build.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313973710

### Relevant log output
```console
<details>
<summary>Error debug logs of winboat not building</summary>

[K[31;1merror:[0m Cannot build '[35;1m/nix/store/a17hzbl5m73l5lnyvhdjq02iaj96ckpi-winboat-0.8.7.drv[0m'.
       Reason: [31;1mbuilder failed with exit code 1[0m.
       Output paths:
         [35;1m/nix/store/1nhlcaa836hfmxjpz7xwif4s6jmb5l4w-winboat-0.8.7[0m
       Last 25 log lines:
       > [1mnpm[22m [31merror[39m
       > [1mnpm[22m [31merror[39m Usage:
       > [1mnpm[22m [31merror[39m npm ci
       > [1mnpm[22m [31merror[39m
       > [1mnpm[22m [31merror[39m Options:
       > [1mnpm[22m [31merror[39m [--install-strategy <hoisted|nested|shallow|linked>] [--legacy-bundling]
       > [1mnpm[22m [31merror[39m [--global-style] [--omit <dev|optional|peer> [--omit <dev|optional|peer> ...]]
       > [1mnpm[22m [31merror[39m [--include <prod|dev|optional|peer> [--include <prod|dev|optional|peer> ...]]
       > [1mnpm[22m [31merror[39m [--strict-peer-deps] [--foreground-scripts] [--ignore-scripts] [--no-audit]
       > [1mnpm[22m [31merror[39m [--no-bin-links] [--no-fund] [--dry-run]
       > [1mnpm[22m [31merror[39m [-w|--workspace <workspace-name> [-w|--workspace <workspace-name> ...]]
       > [1mnpm[22m [31merror[39m [--workspaces] [--include-workspace-root] [--install-links]
       > [1mnpm[22m [31merror[39m
       > [1mnpm[22m [31merror[39m aliases: clean-install, ic, install-clean, isntall-clean
       > [1mnpm[22m [31merror[39m
       > [1mnpm[22m [31merror[39m Run "npm help ci" for more info
       > [1mnpm[22m [31merror[39m A complete log of this run can be found in: /build/cache/_logs/2025-11-17T07_52_13_513Z-debug-0.log
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
       For full logs, run:
         [1mnix log /nix/store/a17hzbl5m73l5lnyvhdjq02iaj96ckpi-winboat-0.8.7.drv[0m[0m

[[34;1m1[0m/[32;1m39[0m/63 built ([31;1m1 failed[0m), [34;1m1[0m/[32;1m77[0m/89 copied ([32;1m2772.7[0m/2960.5 MiB), [32;1m670.2[0m/699.3 MiB DL] building [1msource[0m:           [0m[K
[K[31;1merror:[0m Cannot build '[35;1m/nix/store/9qcyk1y4drqv33l5z9z4j4m8mng1z2xl-system-path.drv[0m'.
       Reason: [31;1m1 dependency failed[0m.
       Output paths:
         [35;1m/nix/store/6kcas9xrjlba0nmpvyf2sc53mn60xzhg-system-path[0m[0m

[[34;1m1[0m/[32;1m39[0m/62 built ([31;1m1 failed[0m), [34;1m1[0m/[32;1m77[0m/89 copied ([32;1m2772.7[0m/2960.5 MiB), [32;1m670.2[0m/699.3 MiB DL] building [1msource[0m:           [0m[K
[K[31;1merror:[0m Cannot build '[35;1m/nix/store/dal187qkgandrb3p5g6rhp0vp3nff18y-winboat-0.8.7_fish-completions.drv[0m'.
       Reason: [31;1m1 dependency failed[0m.
       Output paths:
         [35;1m/nix/store/6i05sirlswak55112amd66ld3ph4gpda-winboat-0.8.7_fish-completions[0m[0m

</details>
```
### Additional context

_No response_

### System metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251116.50a96ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11, nixpkgs"`
 - nixpkgs: `/nix/store/qjg5hnnkydk3mri5k6rydhj08x9s7xya-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/462513
