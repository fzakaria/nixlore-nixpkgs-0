From: "tillnelown" <tillnelown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: citrix-workspace: Citrix Download 404
Date: Fri, 18 Sep 2026 06:45:55 +0000
Message-ID: <564456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564456
X-GitHub-Login: tillnelown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Trying to build Citrix-Workspace fails because of missing citrix workspace tar.gz, but that file no longer exists on the servers.

https://www.citrix.com/downloads/workspace-app/betas-and-tech-previews/workspace-app-tp-gcc11-for-linux.html --> 404

The download at https://www.citrix.com/downloads/workspace-app/ for 2604 has a sha256 hash of afec7036209b3223f556c1ef1ca84ada24448454ef13880ff658e84a358818ab and doesn't match either. 

### Steps to reproduce

# NIXPKGS_ALLOW_UNFREE=1 nix shell --impure github:nixos/nixpkgs/nixos-unstable#citrix-workspace
error: Cannot build '/nix/store/lfz8qkm583y9pyj74g98hhr9nbl1zcld-linuxx64-26.04.0.105.tar.gz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xvpqimrh1ymnmv149klqja55phqcx8dr-linuxx64-26.04.0.105.tar.gz
       Last 12 log lines:
       > In order to use Citrix Workspace, you need to comply with the Citrix EULA and download
       > the 64-bit binaries, .tar.gz from:
       >
       > https://www.citrix.com/downloads/workspace-app/betas-and-tech-previews/workspace-app-tp-gcc11-for-linux.html
       >
       > (if you do not find version 26.04.0.105 there, try at
       > https://www.citrix.com/downloads/workspace-app/)
       >
       > Once you have downloaded the file, please use the following command and re-run the
       > installation:
       >
       > nix-prefetch-url file://$PWD/linuxx64-26.04.0.105.tar.gz
       For full logs, run:
         nix log /nix/store/lfz8qkm583y9pyj74g98hhr9nbl1zcld-linuxx64-26.04.0.105.tar.gz.drv
error: Cannot build '/nix/store/139dhgckv7549k2lb998d5fv309ky4j8-citrix-workspace-26.04.0.105.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cwn7filbb8y7h2lyjl9c9h8r9ai09mqg-citrix-workspace-26.04.0.105


### Expected behaviour

The Download link should be valid

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.05 (Yarara), 26.05.20260822.a9e6d84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/d6mryll7gbj6hbczvyrvnflcyxxq11zn-source`


### Notify maintainers

@khaneliman @flacks

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564456
