From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.aarch64-multiplatform.rustc
Date: Thu, 20 Aug 2026 08:59:58 +0000
Message-ID: <554634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554634
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build .#pkgsCross.aarch64-multiplatform.rustc`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pk8c2mw40mr03m695mm106yp41c71z8k-rustc-1.97.1-src.tar.gz
source root is rustc-1.97.1-src
setting SOURCE_DATE_EPOCH to timestamp 1784041988 of file "rustc-1.97.1-src/yarn.lock"
unpackPhase completed in 40 seconds
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in src/etc
src/etc/installer/pkg/postinstall: interpreter directive changed from "#!/bin/sh" to "/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/sh"
src/etc/rust-gdb: interpreter directive changed from "#!/bin/sh" to "/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/sh"
src/etc/rust-lldb: interpreter directive changed from "#!/bin/sh" to "/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/sh"
src/etc/pre-push.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash"
src/etc/cat-and-grep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/sh"
src/etc/cpu-usage-over-time-plot.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash"
src/etc/rust-gdbgui: interpreter directive changed from "#!/bin/sh" to "/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/sh"
src/etc/indenter: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python"
src/etc/dec2flt_table.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3"
src/etc/htmldocck.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python"
src/etc/generate-keyword-tests.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/sh"
configure flags: --prefix=/nix/store/pyyrw5skihqac8w3vm82hx0r1wsif8lz-rustc-aarch64-unknown-linux-gnu-1.97.1 --sysconfdir=/nix/store/pyyrw5skihqac8w3vm82hx0r1wsif8lz-rustc-aarch64-unknown-linux-gnu-1.97.1/etc --release-channel=stable --set=build.rustc=/nix/store/qdpw0dg4rc3cgb485va3k6h6ckx0x74s-aarch64-unknown-linux-gnu-rustc-wrapper-1.97.1/bin/rustc --set=build.cargo=/nix/store/n3c3hkfmfxd35gxsfa1mrpxyfy93z0rd-aarch64-unknown-linux-gnu-cargo-1.97.1/bin/cargo --tools=rustc\,rustdoc\,rust-analyzer-proc-macro-srv --enable-rpath --enable-vendor --disable-lld --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu --target=wasm32-unknown-unknown\,wasm32v1-none\,bpfel-unknown-none\,bpfeb-unknown-none\,x86_64-unknown-linux-gnu\,aarch64-unknown-linux-gnu --set=target.\"x86_64-unknown-linux-gnu\".cc=/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/cc --set=target.\"aarch64-unknown-linux-gnu\".cc=/nix/store/iq9qlz4c6wj3g20njzchf1x792n7x2k7-aarch64-unknown-linux-gnu-gcc-wrapper-15.3.0/bin/aarch64-unknown-linux-gnu-cc --set=target.\"aarch64-unknown-linux-gnu\".cc=/nix/store/iq9qlz4c6wj3g20njzchf1x792n7x2k7-aarch64-unknown-linux-gnu-gcc-wrapper-15.3.0/bin/aarch64-unknown-linux-gnu-cc --set=target.\"aarch64-unknown-linux-gnu\".linker=/nix/store/iq9qlz4c6wj3g20njzchf1x792n7x2k7-aarch64-unknown-linux-gnu-gcc-wrapper-15.3.0/bin/aarch64-unknown-linux-gnu-cc --set=target.\"x86_64-unknown-linux-gnu\".linker=/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/cc --set=target.\"aarch64-unknown-linux-gnu\".linker=/nix/store/iq9qlz4c6wj3g20njzchf1x792n7x2k7-aarch64-unknown-linux-gnu-gcc-wrapper-15.3.0/bin/aarch64-unknown-linux-gnu-cc --set=target.\"x86_64-unknown-linux-gnu\".cxx=/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/c++ --set=target.\"aarch64-unknown-linux-gnu\".cxx=/nix/store/iq9qlz4c6wj3g20njzchf1x792n7x2k7-aarch64-unknown-linux-gnu-gcc-wrapper-15.3.0/bin/aarch64-unknown-linux-gnu-c++ --set=target.\"aarch64-unknown-linux-gnu\".cxx=/nix/store/iq9qlz4c6wj3g20njzchf1x792n7x2k7-aarch64-unknown-linux-gnu-gcc-wrapper-15.3.0/bin/aarch64-unknown-linux-gnu-c++ --set=target.\"x86_64-unknown-linux-gnu\".crt-static=false --set=target.\"aarch64-unknown-linux-gnu\".crt-static=false --set=target.\"aarch64-unknown-linux-gnu\".crt-static=false --enable-llvm-link-shared --set=target.\"x86_64-unknown-linux-gnu\".llvm-config=/nix/store/7xrdf0yy2766lpkbpmlmyg0b6brps38v-llvm-21.1.8-dev/bin/llvm-config --set=target.\"aarch64-unknown-linux-gnu\".llvm-config=/nix/store/7xrdf0yy2766lpkbpmlmyg0b6brps38v-llvm-21.1.8-dev/bin/llvm-config --set=target.\"aarch64-unknown-linux-gnu\".llvm-config=/nix/store/7xrdf0yy2766lpkbpmlmyg0b6brps38v-llvm-21.1.8-dev/bin/llvm-config --set=target.wasm32-unknown-unknown.optimized-compiler-builtins=false --set=target.wasm32v1-none.optimized-compiler-builtins=false --enable-profiler --set=rust.frame-pointers
configure: processing command line
configure: 
configure: build.configure-args := ['--prefix=/nix/store/pyyrw5skihqac8w3vm82hx0r ...
configure: install.prefix       := /nix/store/pyyrw5skihqac8w3vm82hx0r1wsif8lz-ru ...
configure: install.sysconfdir   := /nix/store/pyyrw5skihqac8w3vm82hx0r1wsif8lz-ru ...
configure: rust.channel         := stable
configure: build.rustc          := /nix/store/qdpw0dg4rc3cgb485va3k6h6ckx0x74s-aa ...
configure: build.cargo          := /nix/store/n3c3hkfmfxd35gxsfa1mrpxyfy93z0rd-aa ...
configure: target."x86_64-unknown-linux-gnu".cc := /nix/store/3d1c302vw7kc8a5vknh ...
configure: target."aarch64-unknown-linux-gnu".cc := /nix/store/iq9qlz4c6wj3g20njz ...
configure: target."aarch64-unknown-linux-gnu".cc := /nix/store/iq9qlz4c6wj3g20njz ...
configure: target."aarch64-unknown-linux-gnu".linker := /nix/store/iq9qlz4c6wj3g2 ...
configure: target."x86_64-unknown-linux-gnu".linker := /nix/store/3d1c302vw7kc8a5 ...
configure: target."aarch64-unknown-linux-gnu".linker := /nix/store/iq9qlz4c6wj3g2 ...
configure: target."x86_64-unknown-linux-gnu".cxx := /nix/store/3d1c302vw7kc8a5vkn ...
configure: target."aarch64-unknown-linux-gnu".cxx := /nix/store/iq9qlz4c6wj3g20nj ...
configure: target."aarch64-unknown-linux-gnu".cxx := /nix/store/iq9qlz4c6wj3g20nj ...
configure: target."x86_64-unknown-linux-gnu".crt-static := False
configure: target."aarch64-unknown-linux-gnu".crt-static := False
configure: target."aarch64-unknown-linux-gnu".crt-static := False
configure: target."x86_64-unknown-linux-gnu".llvm-config := /nix/store/7xrdf0yy27 ...
configure: target."aarch64-unknown-linux-gnu".llvm-config := /nix/store/7xrdf0yy2 ...
configure: target."aarch64-unknown-linux-gnu".llvm-config := /nix/store/7xrdf0yy2 ...
configure: target.wasm32-unknown-unknown.optimized-compiler-builtins := False
configure: target.wasm32v1-none.optimized-compiler-builtins := False
configure: rust.frame-pointers  := True
configure: build.tools          := ['rustc', 'rustdoc', 'rust-analyzer-proc-macro ...
configure: rust.rpath           := True
configure: build.vendor         := True
configure: rust.lld             := False
configure: build.build          := x86_64-unknown-linux-gnu
configure: build.host           := ['aarch64-unknown-linux-gnu']
configure: build.target         := ['wasm32-unknown-unknown', 'wasm32v1-none', 'b ...
configure: llvm.link-shared     := True
configure: build.profiler       := True
configure: profile              := dist
configure: 
configure: writing `bootstrap.toml` in current directory
configure: 
configure: run `python3 /build/rustc-1.97.1-src/x.py --help`
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j5 SHELL=/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash
Building bootstrap
[1m[33mwarning[0m: flag `-Z warnings` has been stabilized in the 1.97 release, and is no longer necessary
  The `build.warnings` config key is now always available

[1m[33mwarning[0m: a `-j` argument was passed to Cargo but Cargo is also configured with an external jobserver in its environment, ignoring the `-j` parameter
[1m[92m   Compiling[0m proc-macro2 v1.0.89
[1m[92m   Compiling[0m memchr v2.7.6
[1m[92m   Compiling[0m version_check v0.9.5
[1m[92m   Compiling[0m typenum v1.17.0
[1m[92m   Compiling[0m unicode-ident v1.0.13
[1m[92m   Compiling[0m shlex v1.3.0
[1m[92m   Compiling[0m libc v0.2.186
[1m[92m   Compiling[0m generic-array v0.14.7
[1m[92m   Compiling[0m aho-corasick v1.1.3
[1m[92m   Compiling[0m cc v1.2.28
[1m[92m   Compiling[0m regex-syntax v0.8.5
[1m[92m   Compiling[0m quote v1.0.37
[1m[92m   Compiling[0m crossbeam-utils v0.8.20
[1m[92m   Compiling[0m syn v2.0.87
[1m[92m   Compiling[0m regex-automata v0.4.9
[1m[92m   Compiling[0m serde v1.0.215
[1m[92m   Compiling[0m pkg-config v0.3.31
[1m[92m   Compiling[0m anstyle v1.0.10
[1m[92m   Compiling[0m lzma-sys v0.1.20
[1m[92m   Compiling[0m cfg-if v1.0.0
[1m[92m   Compiling[0m clap_lex v0.7.2
[1m[92m   Compiling[0m heck v0.5.0
[1m[92m   Compiling[0m clap_builder v4.5.20
[1m[92m   Compiling[0m crossbeam-epoch v0.9.18
[1m[92m   Compiling[0m bstr v1.10.0
[1m[92m   Compiling[0m clap_derive v4.5.18
[1m[92m   Compiling[0m crypto-common v0.1.6
[1m[92m   Compiling[0m block-buffer v0.10.4
[1m[92m   Compiling[0m object v0.37.3
[1m[92m   Compiling[0m semver v1.0.23
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m log v0.4.22
[1m[92m   Compiling[0m serde_json v1.0.132
[1m[92m   Compiling[0m walkdir v2.5.0
[1m[92m   Compiling[0m globset v0.4.15
[1m[92m   Compiling[0m digest v0.10.7
[1m[92m   Compiling[0m crossbeam-deque v0.8.5
[1m[92m   Compiling[0m filetime v0.2.27
[1m[92m   Compiling[0m bootstrap v0.0.0 (/build/rustc-1.97.1-src/src/bootstrap)
[1m[92m   Compiling[0m ryu v1.0.18
[1m[92m   Compiling[0m itoa v1.0.11
[1m[92m   Compiling[0m cpufeatures v0.2.15
[1m[92m   Compiling[0m sha2 v0.10.8
[1m[92m   Compiling[0m ignore v0.4.23
[1m[92m   Compiling[0m xz2 v0.1.7
[1m[92m   Compiling[0m tar v0.4.45
[1m[92m   Compiling[0m clap v4.5.20
[1m[92m   Compiling[0m clap_complete v4.5.37
[1m[92m   Compiling[0m toml v0.5.11
[1m[92m   Compiling[0m opener v0.8.4
[1m[92m   Compiling[0m serde_derive v1.0.215
[1m[92m   Compiling[0m cmake v0.1.54
[1m[92m   Compiling[0m home v0.5.12
[1m[92m   Compiling[0m termcolor v1.4.1
[1m[92m   Compiling[0m build_helper v0.1.0 (/build/rustc-1.97.1-src/src/build_helper)
[1m[92m    Finished[0m `dev` profile [unoptimized] target(s) in 42.27s
WARNING: The `change-id` is missing in the `bootstrap.toml`. This means that you will not be able to track the major changes made to the bootstrap configurations.
NOTE: to silence this warning, add `change-id = 154587` or `change-id = "ignore"` at the top of `bootstrap.toml`

thread 'main' (2296) panicked at src/bootstrap/src/core/build_steps/compile.rs:825:21:
self.symlink_file(link, dst) failed with File exists (os error 17)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Panic was initiated from src/bootstrap/src/core/build_steps/compile.rs:825:21
Build completed unsuccessfully in 0:00:43
make: *** [Makefile:19: all] Error 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260818.4f7e37d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35pre20260619_f8bb823a`
 - nixpkgs: `/nix/store/38cd44833n5lgxb66xkiq6c2sgaab34g-source`

### Notify maintainers

@Mic92 @winterqt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/554634
