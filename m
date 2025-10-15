From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: 24.04.2 -> 25.04.8, fix bash path in shellPath() for trace wrapper
Date: Wed, 15 Oct 2025 12:52:27 +0000
Message-ID: <451971.c3406283876@nixpkgs.nixlore.dev>
In-Reply-To: <451971@nixpkgs.nixlore.dev>
References: <451971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451971#issuecomment-3406283876
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451971`
Commit: [`a8eec482bc3de64c7c4463d88cdd7b3227bcf12f`](https://github.com/NixOS/nixpkgs/commit/a8eec482bc3de64c7c4463d88cdd7b3227bcf12f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8eec482bc3de64c7c4463d88cdd7b3227bcf12f..pull/451971/head))
Merge: [`505a6c51f14073ae7968f1a953092f62e1141450`](https://github.com/NixOS/nixpkgs/commit/505a6c51f14073ae7968f1a953092f62e1141450)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18527712979

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nextflow
- nf-test

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nextflow
- nf-test

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- nextflow
- nf-test

---

Error logs: `x86_64-darwin`

nextflow
<pre>2025-10-15T12:52:03.037+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=8d710eae-26f9-44bd-a133-344b08d4506a,javaHome=/nix/store/gfnvnk6mqvihkh81ajnbv6w43m9ss3ki-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-27355-1692255191/tmp.EZdDY4KKFs/daemon,pid=35195,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx4g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-27355-1692255191/tmp.a6jFd51YvI/keystore,-Djavax.net.ssl.trustStorePassword=ILIYDMEGRXURM427,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-15T12:52:03.040+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [be1aa8d8-0b9e-470e-ba9e-f53d8fecca71 port:49530, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=8d710eae-26f9-44bd-a133-344b08d4506a,javaHome=/nix/store/gfnvnk6mqvihkh81ajnbv6w43m9ss3ki-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-27355-1692255191/tmp.EZdDY4KKFs/daemon,pid=35195,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx4g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-27355-1692255191/tmp.a6jFd51YvI/keystore,-Djavax.net.ssl.trustStorePassword=ILIYDMEGRXURM427,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-15T12:52:03.051+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-15T12:52:03.057+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-15T12:52:03.059+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-15T12:52:03.065+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-15T12:52:03.067+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-15T12:52:03.070+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-15T12:52:03.075+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-10-15T12:52:03.077+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-10-15T12:52:03.101+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-10-15T12:52:03.103+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-10-15T12:52:03.103+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- nextflow
- nf-test

---

Error logs: `aarch64-darwin`

nextflow
<pre>2025-10-15T12:49:50.027+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=50aa3a0e-24d9-48dd-a898-34623b5debe5,javaHome=/nix/store/2shlkyladcpv8s5hrs99c7v71bwb5r43-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-8165-908520968/tmp.0G5AOUxEJq/daemon,pid=14898,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx4g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-8165-908520968/tmp.U1Ckoz2Ikd/keystore,-Djavax.net.ssl.trustStorePassword=4C5X4A2XA6DNOAAW,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-15T12:49:50.027+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [ea68c441-ab5d-4ad5-b907-8e29ee6ac7fd port:49520, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=50aa3a0e-24d9-48dd-a898-34623b5debe5,javaHome=/nix/store/2shlkyladcpv8s5hrs99c7v71bwb5r43-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-8165-908520968/tmp.0G5AOUxEJq/daemon,pid=14898,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx4g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-8165-908520968/tmp.U1Ckoz2Ikd/keystore,-Djavax.net.ssl.trustStorePassword=4C5X4A2XA6DNOAAW,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-15T12:49:50.034+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-15T12:49:50.036+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-15T12:49:50.037+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-15T12:49:50.039+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-15T12:49:50.039+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-15T12:49:50.041+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-15T12:49:50.042+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-10-15T12:49:50.043+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-10-15T12:49:50.054+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-10-15T12:49:50.055+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-10-15T12:49:50.055+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
