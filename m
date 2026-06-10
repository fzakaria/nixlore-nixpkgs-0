From: "NikoPit" <NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qq
Date: Wed, 10 Jun 2026 00:37:16 +0000
Message-ID: <530155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530155
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Add `qq` to `home.packages`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/0ja66mrcib0vqh32bf5g62amz7mmwpbi-QQ_3.2.27_260401_amd64_01.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/dyqjmyc685j5m4v5wrpd72y2hf5jyd6d-QQ_3.2.27_260401_amd64_01.deb
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying https://dldir1v6.qq.com/qqfile/qq/QQNT/Linux/QQ_3.2.27_260401_amd64_01.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download QQ_3.2.27_260401_amd64_01.deb from any mirror
       For full logs, run:
         nix log /nix/store/0ja66mrcib0vqh32bf5g62amz7mmwpbi-QQ_3.2.27_260401_amd64_01.deb.drv
error: Cannot build '/nix/store/90901g844d8gw275rvxypdk33s26ww8f-qq-3.2.27-2026-04-01.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zrpprgcdqi5jhwn0nkbvjy4mhwkj9jls-qq-3.2.27-2026-04-01
error: Build failed due to failed dependency
error: Cannot build '/nix/store/sxchsc9z8z6iv7saala7kavbb1z28c68-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l2h0jf4m40dc7lvkdfbp9acx7zs34gma-home-manager-path
error: Build failed due to failed dependency
error: Cannot build '/nix/store/13bc54jbm6n3znbb68473wqlvf95lfs4-hm_fontconfigconf.d10hmfonts.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dar4bbps995bhdkbzpmn94rv3l6sqzl3-hm_fontconfigconf.d10hmfonts.conf
error: Cannot build '/nix/store/4hgxbymp9mvlal70w3rppmwkklxdykbc-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cr0sn2la4bwfsvpwmvqwn4sd9b04wyyf-home-manager-generation
error: Cannot build '/nix/store/mdgy2h7bapnkdkj820rj1mr22y6dxs4x-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/n8d1jffgk2vpxm24pgqd3k9jqfa54i8k-user-environment
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/cbg9mlgwkz4aidi31j8xdg6is6kp607z-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7a87vjfpjz8xnq72n7hhfwn91667hwxv-etc
error: Cannot build '/nix/store/c9i77l3cbz6wsm5gcw7rk4xk9m61a2m0-unit-home-manager-elysia.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jc43hap960bkavlq13ps4wdl71rvphnj-unit-home-manager-elysia.service
error: Build failed due to failed dependency
error: Cannot build '/nix/store/mr7w5aqn4chr8pmczjqfpa1sxz3s9xvi-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/af87vxahh9phqmb20rng7fwxp1yfpyjl-activate
error: Cannot build '/nix/store/0rd3nkv5imabbzayc89ca868z7rgdnr0-nixos-system-elysiapc-26.11.20260606.a799d3e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rava44kx9k5ahnmnjv92nh8xbj8nhcab-nixos-system-elysiapc-26.11.20260606.a799d3e
error: Build failed due to failed dependency
```

### Additional context

When searching for `qq` in hydra, only these things pop up:

```
Search results

The following jobs match your query: (first 10 results only)
Job
nixos:closure-size:nixpkgs.haskellPackages.aeson-qq.i686-linux
nixos:closure-size:nixpkgs.haskellPackages.aeson-qq.x86_64-linux
nixos:closure-size:nixpkgs.haskellPackages.binary-literal-qq.i686-linux
nixos:closure-size:nixpkgs.haskellPackages.binary-literal-qq.x86_64-linux
nixos:closure-size:nixpkgs.haskellPackages.command-qq.i686-linux
nixos:closure-size:nixpkgs.haskellPackages.command-qq.x86_64-linux
nixos:closure-size:nixpkgs.haskellPackages.dbus-qq.i686-linux
nixos:closure-size:nixpkgs.haskellPackages.dbus-qq.x86_64-linux
nixos:closure-size:nixpkgs.haskellPackages.file-command-qq.i686-linux
nixos:closure-size:nixpkgs.haskellPackages.file-command-qq.x86_64-linux
nixos:closure-size:nixpkgs.haskellPackages.haskell-src-exts-qq.i686-linux
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers

@Bot-wxt1221 
@fee1-dead 
@Prince213 
@ryan4yin 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/530155
