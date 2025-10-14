From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_cvc5:_1.3.0_=E2=86=92_1.3.1?=
Date: Tue, 14 Oct 2025 06:55:30 +0000
Message-ID: <451563.c3400373808@nixpkgs.nixlore.dev>
In-Reply-To: <451563@nixpkgs.nixlore.dev>
References: <451563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451563#issuecomment-3400373808
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451563`
Commit: [`7131c2c3b1adad91786ee78e2984a74a05db9008`](https://github.com/NixOS/nixpkgs/commit/7131c2c3b1adad91786ee78e2984a74a05db9008) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7131c2c3b1adad91786ee78e2984a74a05db9008..pull/451563/head))
Merge: [`16e7d00dfa2c40d9286f4dcc39fcaafbab6527ba`](https://github.com/NixOS/nixpkgs/commit/16e7d00dfa2c40d9286f4dcc39fcaafbab6527ba)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18480841569

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- bitwuzla
- cadical
- cadical.dev
- cadical.lib
- cvc5
- key
- lean4
- python312Packages.stp
- python312Packages.stp.dev
- stp (python313Packages.stp)
- stp.dev (python313Packages.stp.dev)

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- bitwuzla
- cadical
- cadical.dev
- cadical.lib
- cvc5
- key
- lean4
- python312Packages.stp
- python312Packages.stp.dev
- stp (python313Packages.stp)
- stp.dev (python313Packages.stp.dev)

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- key

  :white_check_mark: 10 packages built:

- bitwuzla
- cadical
- cadical.dev
- cadical.lib
- cvc5
- lean4
- python312Packages.stp
- python312Packages.stp.dev
- stp (python313Packages.stp)
- stp.dev (python313Packages.stp.dev)

---

Error logs: `x86_64-darwin`

key
<pre>2025-10-14T05:56:23.449+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [83254dc9-373e-457f-8bbb-ca479e72d50c port:49273, addresses:[localhost/127.0.0.1]].
2025-10-14T05:56:23.501+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Tue Oct 14 05:56:23 UTC 2025, with address: [83254dc9-373e-457f-8bbb-ca479e72d50c port:49273, addresses:[localhost/127.0.0.1]]
2025-10-14T05:56:23.503+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [83254dc9-373e-457f-8bbb-ca479e72d50c port:49273, addresses:[localhost/127.0.0.1]]
2025-10-14T05:56:23.504+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=2d64c6cd-8263-4ebb-a7c9-23264c534328,javaHome=/nix/store/gfnvnk6mqvihkh81ajnbv6w43m9ss3ki-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-8562-2650367643/tmp.L5XoeXgXHk/daemon,pid=15035,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-8562-2650367643/tmp.QJMlY7z7xw/keystore,-Djavax.net.ssl.trustStorePassword=M6Z4DBJGA4MMJ5RO,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-14T05:56:23.506+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [83254dc9-373e-457f-8bbb-ca479e72d50c port:49273, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=2d64c6cd-8263-4ebb-a7c9-23264c534328,javaHome=/nix/store/gfnvnk6mqvihkh81ajnbv6w43m9ss3ki-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-8562-2650367643/tmp.L5XoeXgXHk/daemon,pid=15035,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-8562-2650367643/tmp.QJMlY7z7xw/keystore,-Djavax.net.ssl.trustStorePassword=M6Z4DBJGA4MMJ5RO,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-14T05:56:23.525+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-14T05:56:23.667+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-14T05:56:23.669+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-14T05:56:23.682+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-14T05:56:23.685+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-14T05:56:23.690+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-14T05:56:23.695+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-10-14T05:56:23.699+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- key

  :white_check_mark: 10 packages built:

- bitwuzla
- cadical
- cadical.dev
- cadical.lib
- cvc5
- lean4
- python312Packages.stp
- python312Packages.stp.dev
- stp (python313Packages.stp)
- stp.dev (python313Packages.stp.dev)

---

Error logs: `aarch64-darwin`

key
<pre>2025-10-14T05:59:24.056+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=d46c6831-2894-4ab8-b2eb-5376cd3b9147,javaHome=/nix/store/2shlkyladcpv8s5hrs99c7v71bwb5r43-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-10874-3089754204/tmp.idK9lZtF4S/daemon,pid=36975,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-10874-3089754204/tmp.COofGfaEgh/keystore,-Djavax.net.ssl.trustStorePassword=B5PVSFHUZNP5CSMO,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-14T05:59:24.056+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [d140c94c-b2be-4672-8edc-a0827ed33c85 port:49223, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=d46c6831-2894-4ab8-b2eb-5376cd3b9147,javaHome=/nix/store/2shlkyladcpv8s5hrs99c7v71bwb5r43-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-10874-3089754204/tmp.idK9lZtF4S/daemon,pid=36975,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-10874-3089754204/tmp.COofGfaEgh/keystore,-Djavax.net.ssl.trustStorePassword=B5PVSFHUZNP5CSMO,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-14T05:59:24.064+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-14T05:59:24.066+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-14T05:59:24.066+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-14T05:59:24.069+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-14T05:59:24.069+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-14T05:59:24.071+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-14T05:59:24.071+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-10-14T05:59:24.072+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-10-14T05:59:24.077+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-10-14T05:59:24.079+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-10-14T05:59:24.079+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
