From: "thegu5" <thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.plasma-vault
Date: Tue, 16 Dec 2025 07:41:30 +0000
Message-ID: <471276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471276
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Rebuild a system that includes kdePackages.plasma-vault, etc etc

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/316254849

### Relevant log output

```console
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/a5l24prgav03c2p2kv6ybq94yjvbvz94-plasma-vault-6.5.4.tar.xz
source root is plasma-vault-6.5.4
separate-debug-info: recording checksum of source files for debug support...
setting SOURCE_DATE_EPOCH to timestamp 1765274015 of file "plasma-vault-6.5.4/vim-extrarc"
Running phase: patchPhase
applying patch /nix/store/5kpcd7p8b0bfgnl9p636ppx620pv72zv-hardcode-paths.patch
patching file kded/engine/backends/cryfs/cryfsbackend.cpp
patching file kded/engine/backends/encfs/encfsbackend.cpp
patching file kded/engine/backends/gocryptfs/gocryptfsbackend.cpp
patching file kded/engine/fusebackend_p.cpp
patching file kded/engine/vault.cpp
Hunk #1 FAILED at 485.
Hunk #2 succeeded at 546 (offset 8 lines).
1 out of 2 hunks FAILED -- saving rejects to file kded/engine/vault.cpp.rej
patching file kded/ui/cryfscypherchooserwidget.cpp
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 26.05 (Yarara), 26.05.20251205.f61125a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SCOTT-HAMILTON @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471276
