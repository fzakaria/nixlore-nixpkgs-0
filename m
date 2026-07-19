From: "runbmp" <runbmp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: netbird
Date: Sun, 19 Jul 2026 01:09:21 +0000
Message-ID: <543380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543380
X-GitHub-Login: runbmp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Both
> services.netbird.enable = true;
and
> services.netbird.clients.name = {
 ...
};
have issues.

However, using pkgs.netbird installs fine (but then the .sock is missing so this is not helpful).

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> In /nix/store/c1nag41zxy1hxx7van3g8l20h4sgw830-unit-script-netbird-nb_5600x-pre-start/bin/netbird-nb_5600x-pre-start line 13:
unit-script-netbird-nb_5600x-pre-start> NB_DAEMON_ADDR=unix:///var/run/netbird-nb_5600x/sock
unit-script-netbird-nb_5600x-pre-start> ^------------^ SC2034 (warning): NB_DAEMON_ADDR appears unused. Verify use (or export if used externally).
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> In /nix/store/c1nag41zxy1hxx7van3g8l20h4sgw830-unit-script-netbird-nb_5600x-pre-start/bin/netbird-nb_5600x-pre-start line 14:
unit-script-netbird-nb_5600x-pre-start> NB_INTERFACE_NAME=nb-nb_5600x
unit-script-netbird-nb_5600x-pre-start> ^---------------^ SC2034 (warning): NB_INTERFACE_NAME appears unused. Verify use (or export if used externally).
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> In /nix/store/c1nag41zxy1hxx7van3g8l20h4sgw830-unit-script-netbird-nb_5600x-pre-start/bin/netbird-nb_5600x-pre-start line 15:
unit-script-netbird-nb_5600x-pre-start> NB_LOG_FILE=console
unit-script-netbird-nb_5600x-pre-start> ^---------^ SC2034 (warning): NB_LOG_FILE appears unused. Verify use (or export if used externally).
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> In /nix/store/c1nag41zxy1hxx7van3g8l20h4sgw830-unit-script-netbird-nb_5600x-pre-start/bin/netbird-nb_5600x-pre-start line 16:
unit-script-netbird-nb_5600x-pre-start> NB_LOG_LEVEL=info
unit-script-netbird-nb_5600x-pre-start> ^----------^ SC2034 (warning): NB_LOG_LEVEL appears unused. Verify use (or export if used externally).
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> In /nix/store/c1nag41zxy1hxx7van3g8l20h4sgw830-unit-script-netbird-nb_5600x-pre-start/bin/netbird-nb_5600x-pre-start line 17:
unit-script-netbird-nb_5600x-pre-start> NB_MANAGEMENT_URL=https://netbird.runbmp.com
unit-script-netbird-nb_5600x-pre-start> ^---------------^ SC2034 (warning): NB_MANAGEMENT_URL appears unused. Verify use (or export if used externally).
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> In /nix/store/c1nag41zxy1hxx7van3g8l20h4sgw830-unit-script-netbird-nb_5600x-pre-start/bin/netbird-nb_5600x-pre-start line 18:
unit-script-netbird-nb_5600x-pre-start> NB_SERVICE=netbird-nb_5600x
unit-script-netbird-nb_5600x-pre-start> ^--------^ SC2034 (warning): NB_SERVICE appears unused. Verify use (or export if used externally).
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> In /nix/store/c1nag41zxy1hxx7van3g8l20h4sgw830-unit-script-netbird-nb_5600x-pre-start/bin/netbird-nb_5600x-pre-start line 19:
unit-script-netbird-nb_5600x-pre-start> NB_STATE_DIR=/var/lib/netbird-nb_5600x
unit-script-netbird-nb_5600x-pre-start> ^----------^ SC2034 (warning): NB_STATE_DIR appears unused. Verify use (or export if used externally).
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> In /nix/store/c1nag41zxy1hxx7van3g8l20h4sgw830-unit-script-netbird-nb_5600x-pre-start/bin/netbird-nb_5600x-pre-start line 20:
unit-script-netbird-nb_5600x-pre-start> NB_WIREGUARD_PORT=51820
unit-script-netbird-nb_5600x-pre-start> ^---------------^ SC2034 (warning): NB_WIREGUARD_PORT appears unused. Verify use (or export if used externally).
unit-script-netbird-nb_5600x-pre-start> 
unit-script-netbird-nb_5600x-pre-start> For more information:
unit-script-netbird-nb_5600x-pre-start>   https://www.shellcheck.net/wiki/SC2034 -- NB_DAEMON_ADDR appears unused. Ve...
error: Cannot build '/nix/store/m11fr482pg5bqd8di054wia7wks5nnl9-unit-script-netbird-nb_5600x-pre-start.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/c1nag41zxy1hxx7van3g8l20h4sgw830-unit-script-netbird-nb_5600x-pre-start
error: Cannot build '/nix/store/mj5pxrfm2s71a4b2hlgkci1hzszjv318-unit-netbird-nb_5600x.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/99gk563a4wn4ii0xs2m2lgl30rkw9v69-unit-netbird-nb_5600x.service
error: Cannot build '/nix/store/41v0ibzc8w3jcjcxa4qkaw2q85181rli-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b98s31siisrmc6dihv5iv4yka0s3rnxw-system-units
error: Cannot build '/nix/store/8z7pw7cpvinpyaqbdyi1v7ifd9mr1nmx-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vk3f16sh5kwnrp6nc1b2wnl570rrjaay-etc
error: Cannot build '/nix/store/lq9by281h12d7xgag6wxpyzqx7jrvrdf-nixos-system-5600x-26.05.20260717.293d6ab.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/iav9dvx4xwx5i30r2mbnr5zs51z68jvw-nixos-system-5600x-26.05.20260717.293d6ab
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/me/.config/home-manager/nixos/.#nixosConfigurations."5600x".config.system.build.toplevel' --no-link --print-build-logs' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260716.4382ed2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(me): `"home-manager-23.11.tar.gz"`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/l04zqfll8qf058bcdbmfq1vnlrc24p4l-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/543380
