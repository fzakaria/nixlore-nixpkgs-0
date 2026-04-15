From: "handy-sun" <handy-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: beszel
Date: Wed, 15 Apr 2026 08:26:46 +0000
Message-ID: <510220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510220
X-GitHub-Login: handy-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```
nix flake update
sudo darwin-rebuild switch --flake .
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/g2nffgjhgyi1nkzf95si2424zpnxx9sj-beszel-0.18.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7fzhcdi5lnqcd0yqbi563w5nwh7y0yvk-beszel-0.18.6
       Last 25 log lines:
       > 2026/04/15 08:17:28 WARN Data directory not found
       > 2026/04/15 08:17:28 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
       > 2026/04/15 08:17:28 INFO Starting SSH server addr=:45987 network=tcp
       > 2026/04/15 08:17:28 INFO SSH connected addr=127.0.0.1:52053
       > 2026/04/15 08:17:28 WARN Data directory not found
       > 2026/04/15 08:17:28 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
       > 2026/04/15 08:17:28 WARN Data directory not found
       > 2026/04/15 08:17:28 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
       > 2026/04/15 08:17:28 WARN Data directory not found
       > 2026/04/15 08:17:28 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
       > 2026/04/15 08:17:28 WARN Data directory not found
       > 2026/04/15 08:17:28 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
       > 2026/04/15 08:17:28 WARN Data directory not found
       > 2026/04/15 08:17:28 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
       > 2026/04/15 08:17:28 WARN Data directory not found
       > 2026/04/15 08:17:28 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
       > 2026/04/15 08:17:28 WARN Data directory not found
       > 2026/04/15 08:17:28 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
       > 2026/04/15 08:17:28 INFO SMART_DEVICES value=/dev/sda:jmb39x-q,0|/dev/nvme0:nvme
       > 2026/04/15 08:17:28 INFO SMART_DEVICES value="/dev/sda:sat, /dev/nvme0:nvme"
       > 2026/04/15 08:17:28 INFO SMART_DEVICES value=:sat
       > 2026/04/15 08:17:28 INFO SMART_DEVICES value="   "
       > FAIL
       > FAIL        github.com/henrygd/beszel/agent 2.869s
       > FAIL
       For full logs, run:
         nix log /nix/store/g2nffgjhgyi1nkzf95si2424zpnxx9sj-beszel-0.18.6.drv
error: Cannot build '/nix/store/3wrydb4gb943ln298l5wyxn3rrr7r9lw-beszel-0.18.6-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fcdw6mvlchlxlcjcl8fm5cz4pg3d0w4d-beszel-0.18.6-fish-completions
error: Cannot build '/nix/store/35fyiv1zcdpxaggd99jhiy6yww51basq-beszel-agent-start.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/m3vmy87526vxp2fgq4rxqqn6xddgikmk-beszel-agent-start
error: Cannot build '/nix/store/mlwis4pd329wwwcbz44paip04p4712rk-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dhrrdn6abc4pz9hjs256rhgma90jlf41-home-manager-applications
error: Cannot build '/nix/store/19dhs6gmn9bnsbg8fxr02yc6lmqqjd5k-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8qvvx12d1pm3skyb3jwa9wy5iwsagiir-home-manager-fonts
error: Cannot build '/nix/store/sch95410pkwa8gzgv96dry4ngh0vnv1j-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wrkyw6ah0i9ys9sfpj75l3i43xl6659j-home-manager-path
error: Cannot build '/nix/store/y6fyfqfks6sgla9lzhry6n6swy8ippwj-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1n9nmnci506gqpsm2yrj5qrl213ws18r-man-paths
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/mjkhcfc9mlyn7d0s5gd1xqqna0s4i66l-activation-script.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y8s9kd91zcqs1y6dixr9502306j561rx-activation-script
error: Cannot build '/nix/store/c7r4ysb3jvv4pfiqv78jj70p7kshrffr-hm_LibraryFonts.homemanagerfontsversion.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8asp0hl5dmbp09zv26901ncx7lwww6ms-hm_LibraryFonts.homemanagerfontsversion
error: Cannot build '/nix/store/a030x9v42431pskycjqj5c5nrmbnifps-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/13iqi41zx62539q13bnkbfn97bp7hsb1-home-manager-generation
error: Cannot build '/nix/store/4k43c8d8gsgzwm2cpd9avb7mfv52nw6j-man-cache.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7w47bvais5cb0gb32chk0gvsb9y460f8-man-cache
error: Cannot build '/nix/store/96pmli9c3gv4dimw8ahmlqd8xlj593bk-nixdwn.qi.beszel-agent.plist.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0v1nymh8xg3r5qfzi56gqfn4gvy8hrql-nixdwn.qi.beszel-agent.plist
error: Cannot build '/nix/store/40mk82zw67brd3h9i4j2hm6k3035qjhh-qi-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pwsnfvzhs644q1mfz3f0mq06d79crzj3-qi-fish-completions
error: Cannot build '/nix/store/7nqls61w6mpy3ny1dfhv1qwhrihpkw3j-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6d8ph96ix1ssrdyd6nyhp5773d0igqx6-user-environment
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/ripj9kwspwl6dv8b6905b481mg5m21si-activation-qi.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j9smxaiq2cfkg5zsdb3wmdy67cfn4d34-activation-qi
error: Cannot build '/nix/store/2zxh5n8m6dhd26a9a0l0l8h57ncnpmxr-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/smqqjm7kmdi9zzm9r7yykwabq6d0ab94-etc
error: Cannot build '/nix/store/d2psi5g52ylb0sxl4lv32zfidpga2hcp-launchd.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3qd5hgwpy7s4r3ckayqj5fry88r9m8ir-launchd
error: Build failed due to failed dependency
error: Cannot build '/nix/store/h7pzgsfg4c28r0zszm1hsn1m9cvpqs52-darwin-system-26.05.06648f4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kasvvbclj95zzpx26l8zq9skf8y9icn3-darwin-system-26.05.06648f4
```

### Additional context

version: `0.18.4` build success on this machine

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.17.0) 2.33.3`
 - nixpkgs: `/nix/store/f9zw9nsp96n5zlfr2cwl8msrd1mfbzm1-source`
```

### Notify maintainers


@Bot-wxt1221 @arunoruto @BonusPlay 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/510220
