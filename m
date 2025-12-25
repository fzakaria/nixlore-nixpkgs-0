From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: add shell completion
Date: Thu, 25 Dec 2025 08:05:09 +0000
Message-ID: <474019.c3691110579@nixpkgs.nixlore.dev>
In-Reply-To: <474019@nixpkgs.nixlore.dev>
References: <474019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474019#issuecomment-3691110579
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474019`
Commit: [`1817cd5d1b1bf3d201577dae4174669e1358558f`](https://github.com/NixOS/nixpkgs/commit/1817cd5d1b1bf3d201577dae4174669e1358558f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1817cd5d1b1bf3d201577dae4174669e1358558f..pull/474019/head))
Merge: [`4c18e582d9b9a1f785c655d37c4c391ae612af15`](https://github.com/NixOS/nixpkgs/commit/4c18e582d9b9a1f785c655d37c4c391ae612af15)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20501537718

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pkl

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pkl

---

Error logs: `x86_64-darwin`

pkl
<pre>2025-12-25T08:04:33.385+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=5bca5ade-251b-4377-a233-91ff2b389c26,javaHome=/nix/store/sbfhncq4grd1jln9pzm7008dnv122yvr-temurin-bin-21.0.8/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home,javaVersion=21,javaVendor=Eclipse Adoptium,daemonRegistryDir=/nix/build/nix-38590-1328192743/tmp.LPZXEAVlaH/daemon,pid=39623,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+UseParallelGC,--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-38590-1328192743/tmp.Ebnr5aV1hi/keystore,-Djavax.net.ssl.trustStorePassword=QXM3OLOXQFROLGKP,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-25T08:04:33.387+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [fbe701b2-acda-41ef-ada8-61a68c7f444d port:49202, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=5bca5ade-251b-4377-a233-91ff2b389c26,javaHome=/nix/store/sbfhncq4grd1jln9pzm7008dnv122yvr-temurin-bin-21.0.8/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home,javaVersion=21,javaVendor=Eclipse Adoptium,daemonRegistryDir=/nix/build/nix-38590-1328192743/tmp.LPZXEAVlaH/daemon,pid=39623,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+UseParallelGC,--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-38590-1328192743/tmp.Ebnr5aV1hi/keystore,-Djavax.net.ssl.trustStorePassword=QXM3OLOXQFROLGKP,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-25T08:04:33.413+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-25T08:04:33.425+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-25T08:04:33.427+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-25T08:04:33.432+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-25T08:04:33.435+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-25T08:04:33.439+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-25T08:04:33.441+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-12-25T08:04:33.446+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-12-25T08:04:33.518+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-12-25T08:04:33.523+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-12-25T08:04:33.525+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pkl

---

Error logs: `aarch64-darwin`

pkl
<pre>2025-12-25T07:58:43.030+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=d403d931-26a1-4be3-a3e4-8db50722d502,javaHome=/nix/store/gh086xqkx8yil8w0cncgicqnxpalnjkx-temurin-bin-21.0.8/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home,javaVersion=21,javaVendor=Eclipse Adoptium,daemonRegistryDir=/nix/build/nix-7118-3309401251/tmp.WkSsKXwpyS/daemon,pid=7693,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+UseParallelGC,--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-7118-3309401251/tmp.qrDJeoxWMQ/keystore,-Djavax.net.ssl.trustStorePassword=ULWXRPEZ2Z7R4QHT,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-25T07:58:43.031+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [d0f988f8-dc02-4759-b0bb-dc7333c4782a port:49197, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=d403d931-26a1-4be3-a3e4-8db50722d502,javaHome=/nix/store/gh086xqkx8yil8w0cncgicqnxpalnjkx-temurin-bin-21.0.8/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home,javaVersion=21,javaVendor=Eclipse Adoptium,daemonRegistryDir=/nix/build/nix-7118-3309401251/tmp.WkSsKXwpyS/daemon,pid=7693,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+UseParallelGC,--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-7118-3309401251/tmp.qrDJeoxWMQ/keystore,-Djavax.net.ssl.trustStorePassword=ULWXRPEZ2Z7R4QHT,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-25T07:58:43.035+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-25T07:58:43.037+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-25T07:58:43.038+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-25T07:58:43.038+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-25T07:58:43.039+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-25T07:58:43.040+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-25T07:58:43.040+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-12-25T07:58:43.041+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-12-25T07:58:43.048+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-12-25T07:58:43.050+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-12-25T07:58:43.050+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
