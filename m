From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ghidra
Date: Sun, 11 Jan 2026 11:04:19 +0000
Message-ID: <478986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478986
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```
nix shell "github:NixOS/nixpkgs/nixos-unstable-small#ghidra"
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318773780

### Relevant log output

```console
checking for references to /build/ in /nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0...
patching script interpreter paths in /nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/pyghidraRun: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/buildGhidraJar: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/jshellRun: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/ghidraDebug: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/convertStorage: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/bsim_ctl: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/sleigh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/gdbGADPServerRun: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/jythonRun: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/launch.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/gradle/gradlew: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/ghidraClean: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/GhidraGo/ghidraGo: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/analyzeHeadless: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/support/bsim: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/ghidraRun: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-isf/support/runISFServer: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-rmi-trace/data/debugger-launchers/raw-python3.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-drgn/data/debugger-launchers/kernel-drgn.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-drgn/data/debugger-launchers/core-drgn.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-drgn/data/debugger-launchers/local-drgn.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-gdb/data/debugger-launchers/ssh-gdb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-gdb/data/debugger-launchers/ssh-gdbserver.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-gdb/data/debugger-launchers/wine-gdb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-gdb/data/debugger-launchers/qemu-sys-gdb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-gdb/data/debugger-launchers/local-rr.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-gdb/data/debugger-launchers/remote-gdb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-gdb/data/debugger-launchers/qemu-gdb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-gdb/data/debugger-launchers/local-gdb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-lldb/data/debugger-launchers/kernel-lldb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-lldb/data/debugger-launchers/local-lldb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-lldb/data/debugger-launchers/android-lldb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-lldb/data/debugger-launchers/remote-lldb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Debug/Debugger-agent-lldb/data/debugger-launchers/ssh-lldb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/Ghidra/Features/BSim/support/make-postgres.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/server/svrUninstall: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/server/jaas_external_program.example.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/server/ghidraSvr: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/server/svrInstall: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/server/svrAdmin: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/docker/build-docker-image.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/baramml8aic16wfl7fbx6ypscxk8ph9j-ghidra-12.0/lib/ghidra/docker/entrypoint.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
/nix/store/n1k7lm072r5k3g6v6wb91d2q4sxcxddm-stdenv-linux/setup: eval: line 261: syntax error near unexpected token `$out/lib/ghidra/support/*'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260109.5c53c2b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/5iyg92afp098jzdhljsbyc3f45v7sb5w-source`


### Notify maintainers

@roblabla @vringar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478986
