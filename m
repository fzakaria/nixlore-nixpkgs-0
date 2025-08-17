From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra, ghidra-bin: 11.3.2 -> 11.4.2
Date: Sun, 17 Aug 2025 20:55:17 +0000
Message-ID: <427883.c3194646075@nixpkgs.nixlore.dev>
In-Reply-To: <427883@nixpkgs.nixlore.dev>
References: <427883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427883#issuecomment-3194646075
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427883`

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/17025498407

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- ghidra
- ghidra-bin
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- ghidra
- ghidra-bin
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ghidra-bin
- ghidra-extensions.ghidraninja-ghidra-scripts

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm

  :white_check_mark: 2 packages built:

- ghidra-bin
- ghidra-extensions.ghidraninja-ghidra-scripts

---

Error logs: `aarch64-darwin`

ghidra
<pre>2025-08-17T20:31:10.445+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=be635028-4770-4c9f-ba0a-171cc3fce855,javaHome=/nix/store/rd89a3gnapg7wzs7w3h6vv3b4ha7md5x-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-ghidra-11.4.1.drv-5744-2349914155/tmp.zMOp0Z51us/daemon,pid=7958,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-ghidra-11.4.1.drv-5744-2349914155/tmp.tXQWvmFvHp/keystore,-Djavax.net.ssl.trustStorePassword=4CT7YS6ZCVNGZOM4,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-08-17T20:31:10.445+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [9f00391c-4cbb-44c7-83d7-8ad05dff7258 port:49212, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=be635028-4770-4c9f-ba0a-171cc3fce855,javaHome=/nix/store/rd89a3gnapg7wzs7w3h6vv3b4ha7md5x-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-ghidra-11.4.1.drv-5744-2349914155/tmp.zMOp0Z51us/daemon,pid=7958,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-ghidra-11.4.1.drv-5744-2349914155/tmp.tXQWvmFvHp/keystore,-Djavax.net.ssl.trustStorePassword=4CT7YS6ZCVNGZOM4,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-08-17T20:31:10.450+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-08-17T20:31:10.451+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-08-17T20:31:10.452+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-08-17T20:31:10.453+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-08-17T20:31:10.453+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-08-17T20:31:10.454+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-08-17T20:31:10.454+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-08-17T20:31:10.455+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-08-17T20:31:10.460+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-08-17T20:31:10.461+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-08-17T20:31:10.461+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>
