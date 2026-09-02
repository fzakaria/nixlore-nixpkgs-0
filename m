From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: trilium-server
Date: Wed, 02 Sep 2026 14:14:54 +0000
Message-ID: <559163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559163
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/nixos-unstable#legacyPackages.aarch64-linux.trilium-server`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343428234

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/xhnr1k78n5sh7p732qvy92mc8cg44l3j-TriliumNotes-Server-v0.105.0-linux-arm64.tar.xz
source root is TriliumNotes-Server-0.105.0-linux-arm64
setting SOURCE_DATE_EPOCH to timestamp 1787162720 of file "TriliumNotes-Server-0.105.0-linux-arm64/trilium.sh"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: installPhase
rm: cannot remove '/nix/store/s60pcqqyllqsck4hjisx4h0h22ixndgl-trilium-server-0.105.0/share/trilium-server/node_modules/better-sqlite3/prebuilds/linuxmusl-x64.node': No such file or directory
```

### Additional context

Build failure only occurs on `aarch64-linux`, `x86_64-linux` builds fine: https://hydra.nixos.org/job/nixos/unstable/nixpkgs.trilium-server.x86_64-linux

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.45, NixOS, 26.11 (Zokor), 26.11.20260823.56c02bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/pspa3balgpvp6p7vfm8f9yqvmi5gsfyc-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/559163
