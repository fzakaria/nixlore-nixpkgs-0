From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] radare2: 6.0.4 -> 6.1.2; iaito: 6.0.4 -> 6.1.0
Date: Sun, 22 Mar 2026 17:25:00 +0000
Message-ID: <502235.c4106636125@nixpkgs.nixlore.dev>
In-Reply-To: <502235@nixpkgs.nixlore.dev>
References: <502235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502235#issuecomment-4106636125
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502235`
Commit: [`9b0d7f1b0f1e60002ee4bafeecbe0a1b42c27a16`](https://github.com/NixOS/nixpkgs/commit/9b0d7f1b0f1e60002ee4bafeecbe0a1b42c27a16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b0d7f1b0f1e60002ee4bafeecbe0a1b42c27a16..pull/502235/head))
Merge: [`b3d7445c0683049ba0475ec7053c823e196efaae`](https://github.com/NixOS/nixpkgs/commit/b3d7445c0683049ba0475ec7053c823e196efaae)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/23408014283

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- iaito
- jadx
- python312Packages.r2pipe
- python312Packages.r2pipe.dist
- python313Packages.r2pipe
- python313Packages.r2pipe.dist
- quark-engine
- quark-engine.dist
- radare2

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- apkleaks
- apkleaks.dist
- iaito
- jadx
- python312Packages.r2pipe
- python312Packages.r2pipe.dist
- python313Packages.r2pipe
- python313Packages.r2pipe.dist
- quark-engine
- quark-engine.dist
- radare2

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

  :white_check_mark: 7 packages built:

- python312Packages.r2pipe
- python312Packages.r2pipe.dist
- python313Packages.r2pipe
- python313Packages.r2pipe.dist
- quark-engine
- quark-engine.dist
- radare2

---

Error logs: `x86_64-darwin`

jadx
<pre>2026-03-22T17:16:57.802+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=dc7dbe70-4cb5-41ec-9b90-8f9f06129736,javaHome=/nix/store/p72rkm066qzli7d21a519khpriaxg3g7-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-9560-4190341649/tmp.4QyB4wVPDq/daemon,pid=55432,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-9560-4190341649/tmp.Cb6Hk6MU9Z/keystore,-Djavax.net.ssl.trustStorePassword=YNPG7QSL7QVJF53G,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-22T17:16:57.804+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [38ce83b2-8539-401f-935e-85e0892b5283 port:49199, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=dc7dbe70-4cb5-41ec-9b90-8f9f06129736,javaHome=/nix/store/p72rkm066qzli7d21a519khpriaxg3g7-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-9560-4190341649/tmp.4QyB4wVPDq/daemon,pid=55432,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-9560-4190341649/tmp.Cb6Hk6MU9Z/keystore,-Djavax.net.ssl.trustStorePassword=YNPG7QSL7QVJF53G,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-22T17:16:57.816+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-22T17:16:57.822+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-22T17:16:57.823+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-22T17:16:57.830+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-22T17:16:57.831+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-22T17:16:57.834+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-22T17:16:57.839+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-22T17:16:57.841+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-22T17:16:57.866+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-22T17:16:57.868+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-22T17:16:57.868+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

  :white_check_mark: 10 packages built:

- diffoscope
- diffoscope.dist
- diffoscope.man
- python312Packages.r2pipe
- python312Packages.r2pipe.dist
- python313Packages.r2pipe
- python313Packages.r2pipe.dist
- quark-engine
- quark-engine.dist
- radare2

---

Error logs: `aarch64-darwin`

jadx
<pre>2026-03-22T17:10:05.784+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=d30d2ca1-7be4-4273-baec-0ac09171f3dd,javaHome=/nix/store/8d2wavi6gnigahdwxp918kgkqrgm71i1-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-12770-3210551107/tmp.rWKFsJw5XY/daemon,pid=49624,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-12770-3210551107/tmp.YPWuJCU1sA/keystore,-Djavax.net.ssl.trustStorePassword=I55XDLIOZZBMQAZJ,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-22T17:10:05.784+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [7c124b78-2a4c-4b4b-90ba-f5435ef37cbf port:49196, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=d30d2ca1-7be4-4273-baec-0ac09171f3dd,javaHome=/nix/store/8d2wavi6gnigahdwxp918kgkqrgm71i1-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-12770-3210551107/tmp.rWKFsJw5XY/daemon,pid=49624,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-12770-3210551107/tmp.YPWuJCU1sA/keystore,-Djavax.net.ssl.trustStorePassword=I55XDLIOZZBMQAZJ,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-22T17:10:05.789+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-22T17:10:05.791+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-22T17:10:05.792+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-22T17:10:05.794+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-22T17:10:05.794+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-22T17:10:05.795+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-22T17:10:05.795+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-22T17:10:05.796+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-22T17:10:05.800+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-22T17:10:05.801+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-22T17:10:05.801+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
