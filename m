From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kicad
Date: Wed, 01 Apr 2026 16:29:58 +0000
Message-ID: <505738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505738
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build github:nixos/nixpkgs/nixos-unstable#kicad`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.kicad.x86_64-linux

### Relevant log output

```console
error: Cannot build '/nix/store/lanwvkbjk1y77s2gjgw60c2yi03yhjzz-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2z8rligcvhrrjgn9bsxa4d3vgczghm3x-source
       Last 13 log lines:
       > structuredAttrs is enabled
       >
       > trying https://gitlab.com/api/v4/projects/kicad%2Flibraries%2Fkicad-packages3d/repository/archive.tar.gz?sha=6b3a47da075011b33b6de17aa499690f8c5be4a7
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       > 100 652.0M   0 652.0M   0      0 721.5k      0           15:25          1.74M
       > unpacking source archive /build/archive.tar.gz?sha=6b3a47da075011b33b6de17aa499690f8c5be4a7
       >
       > gzip: stdin: unexpected end of file
       > tar: Unexpected EOF in archive
       > tar: Unexpected EOF in archive
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /build/archive.tar.gz?sha=6b3a47da075011b33b6de17aa499690f8c5be4a7
       For full logs, run:
         nix log /nix/store/lanwvkbjk1y77s2gjgw60c2yi03yhjzz-source.drv
error: Cannot build '/nix/store/lhk99l3cggb0j7vmmrbgr1wdy72ac1lc-kicad-packages3d-6b3a47da07.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7x5jhgdi2rcv212gf32xvb2xskk3zhcc-kicad-packages3d-6b3a47da07
error: Build failed due to failed dependency
error: Cannot build '/nix/store/3wmcm018mbf4amfvv4xg4r08s4xbkbmq-kicad-9.0.8.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/26ipg56anjy55m5ar3kwrj210g62n504-kicad-9.0.8
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.112-rt63, NixOwOS, 26.05 (Yarara), 26.05.20260202.cb369ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.1+1`
 - nixpkgs: `/nix/store/8rqf4w66r61rp58ffqnpjni2zlg4cyhs-source`

### Notify maintainers

@korken89 @ryand56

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505738
