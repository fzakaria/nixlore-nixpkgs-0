From: "Redlonghead" <Redlonghead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pakku: 1.3.2 -> 1.3.3
Date: Tue, 06 Jan 2026 23:47:09 +0000
Message-ID: <477527.c3716756326@nixpkgs.nixlore.dev>
In-Reply-To: <477527@nixpkgs.nixlore.dev>
References: <477527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477527#issuecomment-3716756326
X-GitHub-Login: Redlonghead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477527`
Commit: [`88c5ae548f9505405823e6c8e923e4d5ba4dcf10`](https://github.com/NixOS/nixpkgs/commit/88c5ae548f9505405823e6c8e923e4d5ba4dcf10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88c5ae548f9505405823e6c8e923e4d5ba4dcf10..pull/477527/head))
Merge: [`1a82827f93c3cec696d179eb4987d684f5a04eaa`](https://github.com/NixOS/nixpkgs/commit/1a82827f93c3cec696d179eb4987d684f5a04eaa)

Logs: https://github.com/Redlonghead/nixpkgs-review-gha/actions/runs/20765423524

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pakku

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pakku

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pakku

---

Error logs: `x86_64-darwin`

pakku
<pre>2026-01-06T23:46:37.434+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=0c1390c1-c2fe-43d4-9d1b-ca3886c6d7da,javaHome=/nix/store/xmd53bq438vdq5rb4pk00yxx213lfic1-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15735-3601306016/tmp.9VPQuOAZdK/daemon,pid=16457,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2560m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15735-3601306016/tmp.0DoNs2viu3/keystore,-Djavax.net.ssl.trustStorePassword=PBERXOO3S33ZZS4Y,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-06T23:46:37.436+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [a7c4eee6-627c-4179-9617-ac4a6f009948 port:49203, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=0c1390c1-c2fe-43d4-9d1b-ca3886c6d7da,javaHome=/nix/store/xmd53bq438vdq5rb4pk00yxx213lfic1-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15735-3601306016/tmp.9VPQuOAZdK/daemon,pid=16457,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2560m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15735-3601306016/tmp.0DoNs2viu3/keystore,-Djavax.net.ssl.trustStorePassword=PBERXOO3S33ZZS4Y,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-06T23:46:37.447+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-06T23:46:37.454+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-06T23:46:37.455+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-06T23:46:37.464+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-06T23:46:37.466+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-06T23:46:37.470+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-06T23:46:37.471+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-06T23:46:37.473+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-06T23:46:37.512+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-06T23:46:37.514+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-06T23:46:37.518+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pakku

---

Error logs: `aarch64-darwin`

pakku
<pre>2026-01-06T23:37:37.066+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=8b2de86c-5ab4-4c60-bc70-eecd04de3431,javaHome=/nix/store/dqjjg2zpsnsbcms3lhxw0rfbv959mmq5-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5720-393915794/tmp.fRqMEg0VPV/daemon,pid=6015,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2560m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5720-393915794/tmp.MdXF3LzybP/keystore,-Djavax.net.ssl.trustStorePassword=7N5M3VW37EZUVADS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-06T23:37:37.066+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [a996a3bc-2d28-4798-b3e9-2dc2ced9d24a port:49203, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=8b2de86c-5ab4-4c60-bc70-eecd04de3431,javaHome=/nix/store/dqjjg2zpsnsbcms3lhxw0rfbv959mmq5-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5720-393915794/tmp.fRqMEg0VPV/daemon,pid=6015,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2560m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5720-393915794/tmp.MdXF3LzybP/keystore,-Djavax.net.ssl.trustStorePassword=7N5M3VW37EZUVADS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-06T23:37:37.071+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-06T23:37:37.073+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-06T23:37:37.074+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-06T23:37:37.075+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-06T23:37:37.075+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-06T23:37:37.077+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-06T23:37:37.077+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-06T23:37:37.078+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-06T23:37:37.082+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-06T23:37:37.084+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-06T23:37:37.084+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
