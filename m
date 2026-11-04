From: "Linker9565" <Linker9565@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: anytype:hash mismatch in anytype-node_modules-0.57.4
Date: Wed, 04 Nov 2026 23:35:33 +0000
Message-ID: <583383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583383
X-GitHub-Login: Linker9565
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Launched a flake rebuild/update and got this:
`error: hash mismatch in fixed-output derivation '/nix/store/cql5bn0z1l4z1zc778hdwic4yb6icfaz-anytype-node_modules-0.57.4.drv':
         specified: sha256-ryGxMV8Rr1EbLJuIJf9ZXYj5jsIXueF53DS315DY/yQ=
            got:    sha256-/rHV3hmqAGGhp+x56u49+ZYm8YiV4ie0R5FIHlSguz4=
error: Cannot build '/nix/store/gxfxwq8id9b28y5alibgm81sdslp577a-anytype-0.57.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7wf6z97qi06s7f4d3bb4raaa8aabchck-anytype-0.57.4
error: Cannot build '/nix/store/jxr13nlq282vrf6p76id4cs67r8m1d43-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4bkam4wpdcnjikwyaz54rifmhk70b952-home-manager-path
error: Cannot build '/nix/store/ddpab79sb74mlalrv41zkk65wlx7a94a-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s0fj2z5pji1wnzhvwqfhlrgq3m49lkak-home-manager-generation
error: Cannot build '/nix/store/fx4r9qb95ixvf6bsa8whdcrlkni28v83-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zv05jim453b266b5lbwipga2mjaj1f83-user-environment
error: Cannot build '/nix/store/jpmb8404vxww78n6anzfs6l6x4g0kp2y-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z9hm4bijvq2xjlrcf4d51m144qx0vr33-etc
error: Cannot build '/nix/store/k48gmn6gyng98fglskf22xgsacb37iss-nixos-system-nixos-26.11.20261103.1d06008.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9qcbqjzadfqg09qqci3bm1nr2jncv5c8-nixos-system-nixos-26.11.20261103.1d06008
┏━ 7 Errors:
 ⋮
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/z9hm4bijvq2xjlrcf4d51m144qx0vr33-etc
┃ error: Cannot build '/nix/store/fx4r9qb95ixvf6bsa8whdcrlkni28v83-user-environment.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/zv05jim453b266b5lbwipga2mjaj1f83-user-environment
┃ error: Cannot build '/nix/store/ddpab79sb74mlalrv41zkk65wlx7a94a-home-manager-generation.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/s0fj2z5pji1wnzhvwqfhlrgq3m49lkak-home-manager-generation
┃ error: Cannot build '/nix/store/jxr13nlq282vrf6p76id4cs67r8m1d43-home-manager-path.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/4bkam4wpdcnjikwyaz54rifmhk70b952-home-manager-path
┃ error: Cannot build '/nix/store/gxfxwq8id9b28y5alibgm81sdslp577a-anytype-0.57.4.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/7wf6z97qi06s7f4d3bb4raaa8aabchck-anytype-0.57.4
┃ error: hash mismatch in fixed-output derivation '/nix/store/cql5bn0z1l4z1zc778hdwic4yb6icfaz-anytype-node_modules-0.57.4.drv':
┃          specified: sha256-ryGxMV8Rr1EbLJuIJf9ZXYj5jsIXueF53DS315DY/yQ=
┃             got:    sha256-/rHV3hmqAGGhp+x56u49+ZYm8YiV4ie0R5FIHlSguz4=`

Maybe a slip with the versions?
 
Should not be a double hopefully.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
`error: hash mismatch in fixed-output derivation '/nix/store/cql5bn0z1l4z1zc778hdwic4yb6icfaz-anytype-node_modules-0.57.4.drv':
         specified: sha256-ryGxMV8Rr1EbLJuIJf9ZXYj5jsIXueF53DS315DY/yQ=
            got:    sha256-/rHV3hmqAGGhp+x56u49+ZYm8YiV4ie0R5FIHlSguz4=
error: Cannot build '/nix/store/gxfxwq8id9b28y5alibgm81sdslp577a-anytype-0.57.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7wf6z97qi06s7f4d3bb4raaa8aabchck-anytype-0.57.4
error: Cannot build '/nix/store/jxr13nlq282vrf6p76id4cs67r8m1d43-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4bkam4wpdcnjikwyaz54rifmhk70b952-home-manager-path
error: Cannot build '/nix/store/ddpab79sb74mlalrv41zkk65wlx7a94a-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s0fj2z5pji1wnzhvwqfhlrgq3m49lkak-home-manager-generation
error: Cannot build '/nix/store/fx4r9qb95ixvf6bsa8whdcrlkni28v83-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zv05jim453b266b5lbwipga2mjaj1f83-user-environment
error: Cannot build '/nix/store/jpmb8404vxww78n6anzfs6l6x4g0kp2y-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z9hm4bijvq2xjlrcf4d51m144qx0vr33-etc
error: Cannot build '/nix/store/k48gmn6gyng98fglskf22xgsacb37iss-nixos-system-nixos-26.11.20261103.1d06008.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9qcbqjzadfqg09qqci3bm1nr2jncv5c8-nixos-system-nixos-26.11.20261103.1d06008
┏━ 7 Errors:
 ⋮
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/z9hm4bijvq2xjlrcf4d51m144qx0vr33-etc
┃ error: Cannot build '/nix/store/fx4r9qb95ixvf6bsa8whdcrlkni28v83-user-environment.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/zv05jim453b266b5lbwipga2mjaj1f83-user-environment
┃ error: Cannot build '/nix/store/ddpab79sb74mlalrv41zkk65wlx7a94a-home-manager-generation.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/s0fj2z5pji1wnzhvwqfhlrgq3m49lkak-home-manager-generation
┃ error: Cannot build '/nix/store/jxr13nlq282vrf6p76id4cs67r8m1d43-home-manager-path.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/4bkam4wpdcnjikwyaz54rifmhk70b952-home-manager-path
┃ error: Cannot build '/nix/store/gxfxwq8id9b28y5alibgm81sdslp577a-anytype-0.57.4.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/7wf6z97qi06s7f4d3bb4raaa8aabchck-anytype-0.57.4
┃ error: hash mismatch in fixed-output derivation '/nix/store/cql5bn0z1l4z1zc778hdwic4yb6icfaz-anytype-node_modules-0.57.4.drv':
┃          specified: sha256-ryGxMV8Rr1EbLJuIJf9ZXYj5jsIXueF53DS315DY/yQ=
┃             got:    sha256-/rHV3hmqAGGhp+x56u49+ZYm8YiV4ie0R5FIHlSguz4=`
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261030.1c89083`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/cm5m4hjjh37s6z82rwa0vhkbcga3m8bq-source`

### Notify maintainers

@autrimpo @xmnlz @Adda0 @kira-bruneau 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583383
