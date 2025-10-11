From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tower-pixel-dungeon: 0.5.4 -> 1.0.0
Date: Sat, 11 Oct 2025 11:16:42 +0000
Message-ID: <450966.c3393216067@nixpkgs.nixlore.dev>
In-Reply-To: <450966@nixpkgs.nixlore.dev>
References: <450966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450966#issuecomment-3393216067
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450966`
Commit: [`a4d09cbbb7e0b9f2c1fd284b3630ae1f86dcb7fb`](https://github.com/NixOS/nixpkgs/commit/a4d09cbbb7e0b9f2c1fd284b3630ae1f86dcb7fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4d09cbbb7e0b9f2c1fd284b3630ae1f86dcb7fb..pull/450966/head))
Merge: [`9621790389da72c09ee400e8629e92e370a4eb2e`](https://github.com/NixOS/nixpkgs/commit/9621790389da72c09ee400e8629e92e370a4eb2e)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18428605443

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tower-pixel-dungeon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tower-pixel-dungeon

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tower-pixel-dungeon

---

Error logs: `x86_64-darwin`

tower-pixel-dungeon
<pre>2025-10-11T11:16:13.227+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=254040c7-258e-4fdb-b1e4-7d2767092843,javaHome=/nix/store/gfnvnk6mqvihkh81ajnbv6w43m9ss3ki-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-20086-146101083/tmp.YRbT4gWH8L/daemon,pid=20957,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-20086-146101083/tmp.BjIX5aGDJw/keystore,-Djavax.net.ssl.trustStorePassword=F3VKXNGAD7YASSB2,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-11T11:16:13.229+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [bf61c553-f5ef-4086-8acf-65163b48ef80 port:49213, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=254040c7-258e-4fdb-b1e4-7d2767092843,javaHome=/nix/store/gfnvnk6mqvihkh81ajnbv6w43m9ss3ki-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-20086-146101083/tmp.YRbT4gWH8L/daemon,pid=20957,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-20086-146101083/tmp.BjIX5aGDJw/keystore,-Djavax.net.ssl.trustStorePassword=F3VKXNGAD7YASSB2,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-11T11:16:13.240+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-11T11:16:13.245+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-11T11:16:13.247+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-11T11:16:13.253+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-11T11:16:13.254+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-11T11:16:13.257+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-11T11:16:13.261+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-10-11T11:16:13.262+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-10-11T11:16:13.286+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-10-11T11:16:13.288+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-10-11T11:16:13.289+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tower-pixel-dungeon

---

Error logs: `aarch64-darwin`

tower-pixel-dungeon
<pre>2025-10-11T11:13:34.707+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=0aed070d-a9d6-4dce-8f32-3dd856493aef,javaHome=/nix/store/2shlkyladcpv8s5hrs99c7v71bwb5r43-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-33581-3551767692/tmp.kXsYE4I06Q/daemon,pid=34258,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-33581-3551767692/tmp.EKGoqXxLJX/keystore,-Djavax.net.ssl.trustStorePassword=LN7RZUC3XJ6WIQFT,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-11T11:13:34.708+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [3f069d40-a93b-4ad3-9929-3725a76aeefe port:49219, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=0aed070d-a9d6-4dce-8f32-3dd856493aef,javaHome=/nix/store/2shlkyladcpv8s5hrs99c7v71bwb5r43-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-33581-3551767692/tmp.kXsYE4I06Q/daemon,pid=34258,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-33581-3551767692/tmp.EKGoqXxLJX/keystore,-Djavax.net.ssl.trustStorePassword=LN7RZUC3XJ6WIQFT,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-11T11:13:34.712+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-11T11:13:34.714+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-11T11:13:34.714+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-11T11:13:34.716+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-11T11:13:34.716+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-11T11:13:34.718+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-11T11:13:34.719+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-10-11T11:13:34.719+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-10-11T11:13:34.724+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-10-11T11:13:34.726+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-10-11T11:13:34.726+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
