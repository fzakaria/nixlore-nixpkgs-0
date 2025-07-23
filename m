From: "jlevesy" <jlevesy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vagrant
Date: Wed, 23 Jul 2025 16:10:14 +0000
Message-ID: <427785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427785
X-GitHub-Login: jlevesy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. `NIXPKGS_ALLOW_UNFREE=1 nix-shell -p vagrant`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2c1czj6kykn4kdhn8ap6w9rvz5ycsa1h-v2.4.3.tar.gz
source root is vagrant-2.4.3
setting SOURCE_DATE_EPOCH to timestamp 1731438889 of file "vagrant-2.4.3/website/vercel.json"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
buildFlags: 
patching script interpreter paths in /nix/store/3dk342zzl3s5v5jgaj4xh0abxq5mabdc-ruby3.3-vagrant-2.4.3/lib/ruby/gems/3.3.0/bin
/nix/store/3dk342zzl3s5v5jgaj4xh0abxq5mabdc-ruby3.3-vagrant-2.4.3/lib/ruby/gems/3.3.0/bin/vagrant: interpreter directive changed from "#! ruby" to "/nix/store/70iz7j7n4n99mhl2i8rbsj3jby8212ln-ruby-3.3.8/bin/ruby"
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/3dk342zzl3s5v5jgaj4xh0abxq5mabdc-ruby3.3-vagrant-2.4.3
checking for references to /build/ in /nix/store/3dk342zzl3s5v5jgaj4xh0abxq5mabdc-ruby3.3-vagrant-2.4.3...
patching script interpreter paths in /nix/store/3dk342zzl3s5v5jgaj4xh0abxq5mabdc-ruby3.3-vagrant-2.4.3
stripping (with command strip and flags -S -p) in  /nix/store/3dk342zzl3s5v5jgaj4xh0abxq5mabdc-ruby3.3-vagrant-2.4.3/lib /nix/store/3dk342zzl3s5v5jgaj4xh0abxq5mabdc-ruby3.3-vagrant-2.4.3/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/3dk342zzl3s5v5jgaj4xh0abxq5mabdc-ruby3.3-vagrant-2.4.3/nix-support/gem-meta/spec points to /build directory: /build/vagrant-2.4.3/vagrant.gemspec
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6, NixOS, 25.11 (Xantusia), 25.11.20250716.6e98748`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source`

### Notify maintainers

@tylerjl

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427785
