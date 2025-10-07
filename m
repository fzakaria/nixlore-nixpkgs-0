From: "neil-green-bloom" <neil-green-bloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: autopano-sift-C
Date: Tue, 07 Oct 2025 07:31:36 +0000
Message-ID: <449394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449394
X-GitHub-Login: neil-green-bloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build a NixOs config that includes autopano-sift-C

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308804771

### Relevant log output
```console
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/fggjbl7cpi99r05xaykg3nssp8x7a7wl-autopano-sift-C-2.5.1.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xlgx0c5h6pzx9y5pxcl2fjgyr3cr4hfj-autopano-sift-C-2.5.1.tar.gz
source root is autopano-sift-C-2.5.1
setting SOURCE_DATE_EPOCH to timestamp 1254862268 of file "autopano-sift-C-2.5.1/doc/generatekeys.txt"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/v0yncipyjxhgmkdb04ik1naqzrn04zyh-autopano-sift-C-2.5.1-lm.patch?id=dec60bb6900d6ebdaaa6aa1dcb845b30b739f9b5
patching file CMakeLists.txt
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/mbbhzyhpsgjr864c8y4faysxyl7v98g3-a>
CMake Error at CMakeLists.txt:10 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/neil/.config/nix/nix.conf:/nix/store/pr9yb0y4mzfwvjj54qfyyngdyjbi756r-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/phrjn3rincxmnxssghql9fj64212v879-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/mkr9waxs5d8l4zx757mm872fa96i1ymj-baloo-6.18.0/etc/xdg/nix/nix.conf:/home/neil/.config/kdedefaults/nix/nix.conf:/nix/store/pr9yb0y4mzfwvjj54qfyyngdyjbi756r-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/phrjn3rincxmnxssghql9fj64212v879-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/mkr9waxs5d8l4zx757mm872fa96i1ymj-baloo-6.18.0/etc/xdg/nix/nix.conf:/home/neil/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/neil/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/neil/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/neil/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zxl9ivn2v7xcrzlf4j036fl6av34zwv9-lix-2.93.3/share`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/etc/nixpkgs`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449394
