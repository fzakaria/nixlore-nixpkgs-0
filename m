From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shattered-pixel-dungeon: 3.2.5 -> 3.3.5
Date: Sat, 24 Jan 2026 00:00:13 +0000
Message-ID: <482785.c3793063000@nixpkgs.nixlore.dev>
In-Reply-To: <482785@nixpkgs.nixlore.dev>
References: <482785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482785#issuecomment-3793063000
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482785`
Commit: [`30ff8e59890d31b3dd03a89d7138b999a3cabc0e`](https://github.com/NixOS/nixpkgs/commit/30ff8e59890d31b3dd03a89d7138b999a3cabc0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30ff8e59890d31b3dd03a89d7138b999a3cabc0e..pull/482785/head))
Merge: [`cdd176ba3c893c17918c530e2bd8b14e2e13ef7e`](https://github.com/NixOS/nixpkgs/commit/cdd176ba3c893c17918c530e2bd8b14e2e13ef7e)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21305048909

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shattered-pixel-dungeon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shattered-pixel-dungeon

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- shattered-pixel-dungeon

---

Error logs: `x86_64-darwin`

shattered-pixel-dungeon
<pre>2026-01-23T23:59:38.164+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=ab21252c-377b-41f9-8079-c2e550ffcdb2,javaHome=/nix/store/lc2gv2jh0pjy3xvrz4rcbssr1mas167y-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3284-129512359/tmp.9haZPZ5qVL/daemon,pid=4678,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3284-129512359/tmp.6q5SNdLLUy/keystore,-Djavax.net.ssl.trustStorePassword=R6VF4IWK3DIUXF2M,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-23T23:59:38.166+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [ca5ecd67-8358-4c8d-9283-681ae9683778 port:49219, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=ab21252c-377b-41f9-8079-c2e550ffcdb2,javaHome=/nix/store/lc2gv2jh0pjy3xvrz4rcbssr1mas167y-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3284-129512359/tmp.9haZPZ5qVL/daemon,pid=4678,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3284-129512359/tmp.6q5SNdLLUy/keystore,-Djavax.net.ssl.trustStorePassword=R6VF4IWK3DIUXF2M,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-23T23:59:38.182+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-23T23:59:38.190+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-23T23:59:38.193+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-23T23:59:38.202+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-23T23:59:38.204+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-23T23:59:38.210+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-23T23:59:38.217+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-23T23:59:38.219+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-23T23:59:38.253+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-23T23:59:38.255+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-23T23:59:38.257+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- shattered-pixel-dungeon

---

Error logs: `aarch64-darwin`

shattered-pixel-dungeon
<pre>2026-01-23T23:58:12.570+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=581f76b7-b51d-402e-a665-ceccc3011ef3,javaHome=/nix/store/cnk79a166lrma21cdkh392b9q8irsh7r-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5368-1849209588/tmp.xMQP0QPnxO/daemon,pid=6572,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5368-1849209588/tmp.T6Av0la63w/keystore,-Djavax.net.ssl.trustStorePassword=UXLEBRDMH5DNWYYN,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-23T23:58:12.572+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [ca63365f-e053-4e53-b658-16580384104d port:49221, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=581f76b7-b51d-402e-a665-ceccc3011ef3,javaHome=/nix/store/cnk79a166lrma21cdkh392b9q8irsh7r-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5368-1849209588/tmp.xMQP0QPnxO/daemon,pid=6572,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5368-1849209588/tmp.T6Av0la63w/keystore,-Djavax.net.ssl.trustStorePassword=UXLEBRDMH5DNWYYN,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-23T23:58:12.583+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-23T23:58:12.586+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-23T23:58:12.587+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-23T23:58:12.588+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-23T23:58:12.589+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-23T23:58:12.591+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-23T23:58:12.592+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-23T23:58:12.594+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-23T23:58:12.615+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-23T23:58:12.619+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-23T23:58:12.620+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
