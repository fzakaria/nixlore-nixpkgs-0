From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: build from source and 0.14.2 -> 0.14.3
Date: Mon, 18 May 2026 20:07:01 +0000
Message-ID: <515962.c4481606570@nixpkgs.nixlore.dev>
In-Reply-To: <515962@nixpkgs.nixlore.dev>
References: <515962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515962#issuecomment-4481606570
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515962`
Commit: [`8b6f1f024b15392a79850a8df891677bc4a80136`](https://github.com/NixOS/nixpkgs/commit/8b6f1f024b15392a79850a8df891677bc4a80136) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b6f1f024b15392a79850a8df891677bc4a80136..pull/515962/head))
Merge: [`74cad403e89e800ea50dabf0f95741574e776539`](https://github.com/NixOS/nixpkgs/commit/74cad403e89e800ea50dabf0f95741574e776539)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/26056074015

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- scli
- signal-cli

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- scli
- signal-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- scli
- signal-cli

---

Error logs: `x86_64-darwin`

signal-cli
<pre>2026-05-18T20:06:21.855+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=ab8e622c-eaf5-4548-adfe-74e97a53788d,javaHome=/nix/store/q2wi2mcjplmx466p6vvh42126yq7304v-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-12919-1326001651/tmp.VcwJT3lW61/daemon,pid=53533,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-12919-1326001651/tmp.0gmM0vGFWt/keystore,-Djavax.net.ssl.trustStorePassword=5RLM55JBCMKAR5MI,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-18T20:06:21.858+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [f08993ea-b9aa-4edd-864c-b0a11d273561 port:49361, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=ab8e622c-eaf5-4548-adfe-74e97a53788d,javaHome=/nix/store/q2wi2mcjplmx466p6vvh42126yq7304v-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-12919-1326001651/tmp.VcwJT3lW61/daemon,pid=53533,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-12919-1326001651/tmp.0gmM0vGFWt/keystore,-Djavax.net.ssl.trustStorePassword=5RLM55JBCMKAR5MI,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-18T20:06:21.894+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-18T20:06:21.911+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-18T20:06:21.918+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-18T20:06:21.936+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-18T20:06:21.947+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-18T20:06:22.008+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-18T20:06:22.013+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-18T20:06:22.019+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-18T20:06:22.090+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-18T20:06:22.097+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-18T20:06:22.100+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- scli
- signal-cli

---

Error logs: `aarch64-darwin`

signal-cli
<pre>2026-05-18T19:49:09.995+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=7f05044d-6309-4317-9150-d8d7dea74dea,javaHome=/nix/store/dswnyh8p966zx432y7kqby2v7i0pahqc-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6639-213354268/tmp.GuOIYnxC0x/daemon,pid=26429,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6639-213354268/tmp.9pFVwRKuPo/keystore,-Djavax.net.ssl.trustStorePassword=IIEECSNQARH4THLO,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-18T19:49:09.995+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [bc2d4610-1ef7-46bd-ad87-e70a11a9d3e4 port:49361, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=7f05044d-6309-4317-9150-d8d7dea74dea,javaHome=/nix/store/dswnyh8p966zx432y7kqby2v7i0pahqc-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6639-213354268/tmp.GuOIYnxC0x/daemon,pid=26429,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6639-213354268/tmp.9pFVwRKuPo/keystore,-Djavax.net.ssl.trustStorePassword=IIEECSNQARH4THLO,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-18T19:49:10.004+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-18T19:49:10.009+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-18T19:49:10.010+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-18T19:49:10.011+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-18T19:49:10.012+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-18T19:49:10.016+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-18T19:49:10.016+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-18T19:49:10.017+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-18T19:49:10.023+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-18T19:49:10.027+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-18T19:49:10.027+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>
