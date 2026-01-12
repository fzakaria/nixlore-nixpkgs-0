From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: add missing `in` keyword in for loop
Date: Mon, 12 Jan 2026 13:23:00 +0000
Message-ID: <479336.c3738533859@nixpkgs.nixlore.dev>
In-Reply-To: <479336@nixpkgs.nixlore.dev>
References: <479336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479336#issuecomment-3738533859
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#479336](https://github.com/NixOS/nixpkgs/pull/479336)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479336`
Commit: [`18f09a7640f8a9f3aa2096a8c41608fcf35ba385`](https://github.com/NixOS/nixpkgs/commit/18f09a7640f8a9f3aa2096a8c41608fcf35ba385) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/18f09a7640f8a9f3aa2096a8c41608fcf35ba385..pull/479336/head))
Merge: [`b4e58a4d87ab8efeac6c496f182c371a54e3da0b`](https://github.com/NixOS/nixpkgs/commit/b4e58a4d87ab8efeac6c496f182c371a54e3da0b)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/20920174532

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ghidra-extensions.gnudisassembler

  :white_check_mark: 11 packages built:

- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm

---

Error logs: `x86_64-linux`

ghidra-extensions.gnudisassembler
<pre>
&gt; Task :buildBinutils_linux_x86_64 FAILED

FAILURE: Build failed with an exception.

* Where:
Script &#x27;/build/GnuDisassembler/buildGdis.gradle&#x27; line: 131

* What went wrong:
Execution failed for task &#x27;:buildBinutils_linux_x86_64&#x27;.
&gt; Process &#x27;command &#x27;make&#x27;&#x27; finished with non-zero exit value 2

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 7m 7s
3 actionable tasks: 3 executed</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ghidra-extensions.gnudisassembler

  :white_check_mark: 11 packages built:

- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm

---

Error logs: `aarch64-linux`

ghidra-extensions.gnudisassembler
<pre>
&gt; Task :buildBinutils_linux_arm_64 FAILED

FAILURE: Build failed with an exception.

* Where:
Script &#x27;/build/GnuDisassembler/buildGdis.gradle&#x27; line: 131

* What went wrong:
Execution failed for task &#x27;:buildBinutils_linux_arm_64&#x27;.
&gt; Process &#x27;command &#x27;make&#x27;&#x27; finished with non-zero exit value 2

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 6m 4s
3 actionable tasks: 3 executed</pre>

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

Error logs: `aarch64-darwin`

ghidra
<pre>2026-01-12T13:02:17.636+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=81f07bfa-6239-4ff1-8beb-daec80eaf281,javaHome=/nix/store/dqjjg2zpsnsbcms3lhxw0rfbv959mmq5-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5715-3928385906/tmp.vMWZnIuP9O/daemon,pid=7594,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5715-3928385906/tmp.P7S1SEgFBC/keystore,-Djavax.net.ssl.trustStorePassword=5T2E3DVS5VOFUPGW,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-12T13:02:17.637+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [fcfa08c6-b4e6-48d3-a4bf-c7eeafa6265d port:49198, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=81f07bfa-6239-4ff1-8beb-daec80eaf281,javaHome=/nix/store/dqjjg2zpsnsbcms3lhxw0rfbv959mmq5-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5715-3928385906/tmp.vMWZnIuP9O/daemon,pid=7594,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5715-3928385906/tmp.P7S1SEgFBC/keystore,-Djavax.net.ssl.trustStorePassword=5T2E3DVS5VOFUPGW,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-12T13:02:17.674+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-12T13:02:17.679+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-12T13:02:17.679+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-12T13:02:17.681+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-12T13:02:17.681+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-12T13:02:17.682+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-12T13:02:17.683+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-12T13:02:17.683+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-12T13:02:17.689+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-12T13:02:17.690+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-12T13:02:17.690+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
