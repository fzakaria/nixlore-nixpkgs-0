From: "arconyx" <arconyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.lix
Date: Sun, 06 Dec 2026 09:01:24 +0000
Message-ID: <598256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598256
X-GitHub-Login: arconyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

`nix build nixpkgs#pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.lix`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/rb60p102rqy9wqgp0nl6fmxp59kh7fv6-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
separate-debug-info: recording checksum of source files for debug support...
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/nxlkqqys89ib32xndxb9fw5w4r42yfqx-lix-rs-tests-whole-archive.patch
patching file lix/lix-rs/build.rs
applying patch /nix/store/g7wy1nkb8pdljn36scl8hwk5cz9pasbn-darwin-libcxx-nodiscard.patch
patching file tests/unit/libutil/backoff.cc
patching script interpreter paths in tests doc/manual
tests/functional2/cli/assets/fmt.simple.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
tests/functional2/testlib/global_assets/user-envs/user-envs.builder.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
tests/functional/push-to-store.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
tests/functional/install-darwin.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
tests/functional/mtls-nix-binary-cache-ssl-server.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mbpnbmjjyskgl33c8d7yn80hxi5ylyrr-python3-3.14.10-env/bin/python3"
tests/functional/diff-hook.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
tests/functional/mtls-substituter-ssl-client-cert.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
tests/functional/user-envs.builder.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
tests/functional/init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
doc/manual/render-manpage.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
doc/manual/substitute.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mbpnbmjjyskgl33c8d7yn80hxi5ylyrr-python3-3.14.10-env/bin/python3"
doc/manual/process-includes.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
doc/manual/json-to-tree.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mbpnbmjjyskgl33c8d7yn80hxi5ylyrr-python3-3.14.10-env/bin/python3"
doc/manual/generate-deps.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mbpnbmjjyskgl33c8d7yn80hxi5ylyrr-python3-3.14.10-env/bin/python3"
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/lix-2.96.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/biqknkw9p93w0wqm5dbnqy4aj9j9zgcc-lix-aarch64-unknown-linux-gnu-2.96.0 --libdir=/nix/store/biqknkw9p93w0wqm5dbnqy4aj9j9zgcc-lix-aarch64-unknown-linux-gnu-2.96.0/lib --libexecdir=/nix/store/biqknkw9p93w0wqm5dbnqy4aj9j9zgcc-lix-aarch64-unknown-linux-gnu-2.96.0/libexec --bindir=/nix/store/biqknkw9p93w0wqm5dbnqy4aj9j9zgcc-lix-aarch64-unknown-linux-gnu-2.96.0/bin --sbindir=/nix/store/biqknkw9p93w0wqm5dbnqy4aj9j9zgcc-lix-aarch64-unknown-linux-gnu-2.96.0/sbin --includedir=/nix/store/76n9d3ic5vclz1gism2ig0wmawz29xm5-lix-aarch64-unknown-linux-gnu-2.96.0-dev/include --mandir=/nix/store/biqknkw9p93w0wqm5dbnqy4aj9j9zgcc-lix-aarch64-unknown-linux-gnu-2.96.0/share/man --infodir=/nix/store/biqknkw9p93w0wqm5dbnqy4aj9j9zgcc-lix-aarch64-unknown-linux-gnu-2.96.0/share/info --localedir=/nix/store/biqknkw9p93w0wqm5dbnqy4aj9j9zgcc-lix-aarch64-unknown-linux-gnu-2.96.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=debugoptimized --cross-file=/nix/store/hr9vv8yrnnbbfbam46hw71zdjv7swr45-cross-file.conf -Db_lto=true -Dgc=enabled -Denable-tests=true -Denable-docs=false -Dinternal-api-docs=disabled -Denable-embedded-sandbox-shell=false -Dmimalloc=enabled -Denable-contrib-plugins=true -Dseccomp-sandboxing=enabled -Dstore-dir=/nix/store -Dstate-dir=/nix/var -Dsysconfdir=/etc -Ddtrace-probes=enabled -Dsandbox-shell=/nix/store/gaanq4p91r46y5hzcy69y2nc1qjibi2s-busybox-aarch64-unknown-linux-gnu-1.37.0/bin/busybox --cross-file=/nix/store/5mxpq759pm8piz89yx5bkxhd7264w0n6-lix-cross-file.conf -Dlicxxbridge=/nix/store/g5mqq0r4r9n1wna22g93drmrgq63k4w1-licxxbridge-0-unstable-2.96.0/bin/licxxbridge
The Meson build system
Version: 1.12.1
Source dir: /build/source
Build dir: /build/source/build
Build type: cross build
Project name: lix
Project version: 2.96.0
C++ compiler for the host machine: aarch64-unknown-linux-gnu-clang++ (clang 21.1.8 "clang version 21.1.8")
C++ linker for the host machine: aarch64-unknown-linux-gnu-clang++ ld.bfd 2.46
Rust compiler for the host machine: rustc -C target-feature=-crt-static --target aarch64-unknown-linux-gnu -C linker=aarch64-unknown-linux-gnu-clang (rustc 1.99.1 "1.99.1")
Rust linker for the host machine:  ld.bfd 2.46
Compiler for language cpp for the build machine not found.
Compiler for language rust for the build machine not found.
Build machine cpu family: x86_64
Build machine cpu: x86_64
Host machine cpu family: aarch64
Host machine cpu: aarch64
Target machine cpu family: aarch64
Target machine cpu: aarch64
Program doxygen skipped: feature internal-api-docs disabled
Program bash found: YES (/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash)
Program cargo found: YES (/nix/store/2d9vxnnf39y6yz0bmmqxsj4ws2avvfc2-aarch64-unknown-linux-gnu-cargo-1.99.1/bin/cargo)
Dependency rapidcheck for host machine skipped: feature internal-api-docs disabled

meson.build:141:24: ERROR: Tried to access compiler for language "rust", not specified for build machine.

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

### Additional context

Lix 2.95 and 2.96 cannot be cross-compiled from x86-64-linux to aarch64-linux due to an error from meson 

The Lix 2.96 build fails with
```
meson.build:141:24: ERROR: Tried to access compiler for language "rust", not specified for build machine.
```
whereas 2.95 fails with
```
lix/lix-doc/meson.build:1:7: ERROR: Unknown compiler(s): [['rustc']]
The following exception(s) were encountered:
Using `rustc` failed: Unable to detect linker for compiler `clang -Wl,--version`
stdout:
stderr: clang: error: unable to execute command: posix_spawn failed: No such file or directory
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
Full logs are attached.

[lix-2.95-meson.log](https://github.com/user-attachments/files/35933108/lix-2.95-meson.log)
[lix-2.95-nix.log](https://github.com/user-attachments/files/35933109/lix-2.95-nix.log)
[lix-2.96-meson.log](https://github.com/user-attachments/files/35933110/lix-2.96-meson.log)
[lix-2.96-nix.log](https://github.com/user-attachments/files/35933111/lix-2.96-nix.log)

Reproduced on `nixos-26.11` (113c61690ba6e41a3ad5d24e97c0e34f87667543), `nixpkgs-unstable` (0239e8531fa85b5e6c75eb4bac462c20a9aae23) and `master` (a50d8d76ed978ea428c9f357ec47df9a99b7ea35). I have not tested other Lix versions. The upstream Lix derivation (`517446994`) does not experience this issue with its `nix-aarch64-lix` derivation (it fails later but this appears to be unrelated). 

Lix 2.95 does build correctly on 26.05, which I used as starting point to bisect the issue to 003cd784470ca9593df86f72b407dc4ee4865fe2, which is a meson version bump. 

Adding `buildPackages.clangStdenv.cc` to nativeBuildInputs fixes the issue but I don't know enough about the meson builds to say if this a good fix or a hack that happens to work.


### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.65, NixOS, 26.11 (Zokor), 26.11.20261129.113c616`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/arc/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/arc/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/arc/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/arc/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ii0lk8zs0fglgj2vmv3g0yl0cvmay6a6-lix-2.95.4/share`
 - nixpkgs: `/nix/store/1g243q7nrbyzp9k2sr9wzjxl8916k1cj-source`

### Notify maintainers

@TyceHerrman @RaitoBezarius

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
GitHub: https://github.com/NixOS/nixpkgs/issues/598256
