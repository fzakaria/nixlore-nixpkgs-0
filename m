From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnome-control-center
Date: Wed, 17 Jun 2026 23:34:36 +0000
Message-ID: <532819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532819
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build a NixOS unstable (small) system with anything that depends on having `gnome-control-center` (50.2.drv) installed. Failure to build ensues.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/331637946

### Relevant log output
```console
gnome-control-center> [784/786] Merging translations for tests/interactive-panels/applications/gnome-static-init-panel.desktop
gnome-control-center> ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/6bryl83249ibzsbs3krqzr58p30ndc2p-gnome-control-center-50.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5gq5r4b9hhchyk2l1367n9rwikji4rvv-gnome-control-center-50.2-debug
         /nix/store/z3cq5wq40dznlx766jz2y2zfm0431ml0-gnome-control-center-50.2
error: Cannot build '/nix/store/j46mcz8xlbbx435pfdp9vq6514xbhqml-gdm-launch-environment-env-conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0if97dh6p4k90p5d41flphym17ykjj5p-gdm-launch-environment-env-conf
error: Cannot build '/nix/store/kxzaxswvnlpp7r3i3jpck6bk9mfgdr73-unit-display-manager.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x4m4pi2ljwi42jjzf3aprmz2jh02299i-unit-display-manager.service
error: Build failed due to failed dependency
error: Cannot build '/nix/store/8rw267srsq3ffvzyf0llj8z7d0hi0pr2-gdm-launch-environment.pam.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fz399mys84d6ikznsixs297pwpjsrags-gdm-launch-environment.pam
error: Cannot build '/nix/store/q2nirr2mf0s1mvr8njc54bmlcf3c9bgr-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bk8n0zz6r2j4cwvpgqyay80qviihczg6-system-units
error: Cannot build '/nix/store/j561drx5q48n9rycpibdq1wmw7z712h1-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/47myjrp34lnhlsp5sza748bci50wj84v-etc
error: Cannot build '/nix/store/9902vxbbx3rh1cgcxj1cazh1vn25yml8-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jdx89fcs3q3by3i967yz406qyb7gik28-activate
error: Cannot build '/nix/store/7cpcr0phjvdr38rknxsrhbkr0ka2pf5p-nixos-system-R7-PC-26.11pre1018031.8cf9f7fff142.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ab0y1fgki8gf2pwsnxal98nf0n8ajzsc-nixos-system-R7-PC-26.11pre1018031.8cf9f7fff142
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link --log-format internal-json' returned non-zero exit status 100.
```
### Additional context

My NixOS configuration: https://github.com/Atemo-C/NixOS-configuration/

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12-zen1, NixOS, 26.11 (Zokor), 26.11pre1017597.c190319055bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/j2wb0p6x9gd907amln93d7xy91liml41-nixos/nixos`

### Notify maintainers

@jtojnar @bobby285271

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
GitHub: https://github.com/NixOS/nixpkgs/issues/532819
