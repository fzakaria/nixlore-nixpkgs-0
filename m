From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyghidra: init at 12.0
Date: Fri, 03 Oct 2025 09:27:32 +0000
Message-ID: <448010.c3364949197@nixpkgs.nixlore.dev>
In-Reply-To: <448010@nixpkgs.nixlore.dev>
References: <448010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448010#issuecomment-3364949197
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448010`

Logs: https://github.com/vlaci/nixpkgs-review-gha/actions/runs/18217535929

---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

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
- ghidra.pyghidrasrc
- python312Packages.pyghidra
- python312Packages.pyghidra.dist
- python313Packages.pyghidra
- python313Packages.pyghidra.dist

---
### `aarch64-linux`

  :white_check_mark: 17 packages built:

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
- ghidra.pyghidrasrc
- python312Packages.pyghidra
- python312Packages.pyghidra.dist
- python313Packages.pyghidra
- python313Packages.pyghidra.dist

---
### `aarch64-darwin`

  :x: 17 packages failed to build:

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
- ghidra.pyghidrasrc
- python312Packages.pyghidra
- python312Packages.pyghidra.dist
- python313Packages.pyghidra
- python313Packages.pyghidra.dist

---

Error logs: `aarch64-darwin`

ghidra
<pre>2025-10-03T09:03:46.561+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=51996e3c-df68-4838-bb2f-a70365566c51,javaHome=/nix/store/wyi32zphr3jh1npsz0yj8bbswvjs3w8m-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-build-ghidra-11.4.2.drv-30693-3888099421/tmp.cOg1u3geMe/daemon,pid=31368,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-build-ghidra-11.4.2.drv-30693-3888099421/tmp.Mhohp9z9XH/keystore,-Djavax.net.ssl.trustStorePassword=2LDCHV5YFXJ7A7ZC,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-03T09:03:46.562+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [1f7c9f3b-b23d-4d92-896c-5dfbc8a2a688 port:49305, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=51996e3c-df68-4838-bb2f-a70365566c51,javaHome=/nix/store/wyi32zphr3jh1npsz0yj8bbswvjs3w8m-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-build-ghidra-11.4.2.drv-30693-3888099421/tmp.cOg1u3geMe/daemon,pid=31368,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-build-ghidra-11.4.2.drv-30693-3888099421/tmp.Mhohp9z9XH/keystore,-Djavax.net.ssl.trustStorePassword=2LDCHV5YFXJ7A7ZC,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-03T09:03:46.570+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-03T09:03:46.572+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-03T09:03:46.573+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-03T09:03:46.575+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-03T09:03:46.575+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-03T09:03:46.577+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-03T09:03:46.578+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-10-03T09:03:46.578+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-10-03T09:03:46.585+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-10-03T09:03:46.586+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-10-03T09:03:46.586+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
