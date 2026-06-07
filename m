From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build sevenzipjbinding on aarch64-darwin
Date: Sun, 07 Jun 2026 19:42:14 +0000
Message-ID: <525313.c4643800228@nixpkgs.nixlore.dev>
In-Reply-To: <525313@nixpkgs.nixlore.dev>
References: <525313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525313#issuecomment-4643800228
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525313`
Commit: [`30fa80ccbead54477f331ff7879e083a68f06916`](https://github.com/NixOS/nixpkgs/commit/30fa80ccbead54477f331ff7879e083a68f06916) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30fa80ccbead54477f331ff7879e083a68f06916..pull/525313/head))
Merge: [`356d01c2cbeec03a058beeb9da04e0d35274fdbc`](https://github.com/NixOS/nixpkgs/commit/356d01c2cbeec03a058beeb9da04e0d35274fdbc)

Logs: https://github.com/FlameFlag/nixpkgs-review-gha/actions/runs/27102059003

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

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

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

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

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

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

---

ghidra
<pre>2026-06-07T19:15:14.018+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=53d2e15a-c69a-4b84-ab6d-529b49011a31,javaHome=/nix/store/bp2gjhd8vfyv2hg0i90sba2wp47vvflg-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5059-1933560368/tmp.vaqb81WQe8/daemon,pid=6348,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5059-1933560368/tmp.rn5WrptlEh/keystore,-Djavax.net.ssl.trustStorePassword=JT735GWTUAOXJZ44,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-07T19:15:14.020+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [a7114f3c-a586-4e34-8a12-f0d0ab0679d4 port:49193, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=53d2e15a-c69a-4b84-ab6d-529b49011a31,javaHome=/nix/store/bp2gjhd8vfyv2hg0i90sba2wp47vvflg-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5059-1933560368/tmp.vaqb81WQe8/daemon,pid=6348,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5059-1933560368/tmp.rn5WrptlEh/keystore,-Djavax.net.ssl.trustStorePassword=JT735GWTUAOXJZ44,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-07T19:15:14.036+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-07T19:15:14.039+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-07T19:15:14.040+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-07T19:15:14.042+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-07T19:15:14.043+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-07T19:15:14.046+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-07T19:15:14.047+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-06-07T19:15:14.048+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-06-07T19:15:14.057+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-06-07T19:15:14.058+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-06-07T19:15:14.058+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
