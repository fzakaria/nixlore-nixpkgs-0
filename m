From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armitage: fix build with jdk17 + gradle_8
Date: Fri, 09 Jan 2026 08:28:06 +0000
Message-ID: <478322.c3727754413@nixpkgs.nixlore.dev>
In-Reply-To: <478322@nixpkgs.nixlore.dev>
References: <478322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478322#issuecomment-3727754413
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478322`
Commit: [`a9a81d9147efc7e9a92a850df1971bb7a913ba1b`](https://github.com/NixOS/nixpkgs/commit/a9a81d9147efc7e9a92a850df1971bb7a913ba1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9a81d9147efc7e9a92a850df1971bb7a913ba1b..pull/478322/head))
Merge: [`3461fcba04ddd122c09a00708565a60bb5e036c2`](https://github.com/NixOS/nixpkgs/commit/3461fcba04ddd122c09a00708565a60bb5e036c2)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/20845572354

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- armitage

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- armitage

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- armitage

---

Error logs: `x86_64-darwin`

armitage
<pre>2026-01-09T08:27:36.246+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=51f1940d-ee5c-4b2d-a529-bf06057e1137,javaHome=/nix/store/n1rp0ay6dp66yvr2dzwn840hcnpk8010-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-17290-2270796451/tmp.G5XaxXBHvi/daemon,pid=18547,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-17290-2270796451/tmp.CDoDbEvQPA/keystore,-Djavax.net.ssl.trustStorePassword=2ZRNUZP5PZQJIE2M,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-09T08:27:36.248+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [2b8089e5-42db-4955-8e63-0e912bbc516e port:49200, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=51f1940d-ee5c-4b2d-a529-bf06057e1137,javaHome=/nix/store/n1rp0ay6dp66yvr2dzwn840hcnpk8010-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-17290-2270796451/tmp.G5XaxXBHvi/daemon,pid=18547,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-17290-2270796451/tmp.CDoDbEvQPA/keystore,-Djavax.net.ssl.trustStorePassword=2ZRNUZP5PZQJIE2M,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-09T08:27:36.256+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-09T08:27:36.262+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-09T08:27:36.264+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-09T08:27:36.268+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-09T08:27:36.269+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-09T08:27:36.272+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-09T08:27:36.273+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-09T08:27:36.278+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-09T08:27:36.302+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-09T08:27:36.304+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-09T08:27:36.304+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- armitage

---

Error logs: `aarch64-darwin`

armitage
<pre>2026-01-09T08:19:42.212+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=ac923434-2f8d-499d-a47c-75a824ead0cc,javaHome=/nix/store/s9nq23qm9animys49h7g7w660jz4ccwz-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5931-622544993/tmp.jJeOqHGWp2/daemon,pid=6786,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5931-622544993/tmp.0ySSCeOnQg/keystore,-Djavax.net.ssl.trustStorePassword=PLJTBMNGOWGIOXSY,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-09T08:19:42.213+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [0828e12b-45c4-48e5-b9ab-a5fb8f62b4b7 port:49197, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=ac923434-2f8d-499d-a47c-75a824ead0cc,javaHome=/nix/store/s9nq23qm9animys49h7g7w660jz4ccwz-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5931-622544993/tmp.jJeOqHGWp2/daemon,pid=6786,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5931-622544993/tmp.0ySSCeOnQg/keystore,-Djavax.net.ssl.trustStorePassword=PLJTBMNGOWGIOXSY,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-09T08:19:42.216+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-09T08:19:42.218+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-09T08:19:42.218+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-09T08:19:42.219+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-09T08:19:42.220+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-09T08:19:42.221+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-09T08:19:42.221+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-09T08:19:42.222+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-09T08:19:42.226+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-09T08:19:42.228+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-09T08:19:42.228+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
