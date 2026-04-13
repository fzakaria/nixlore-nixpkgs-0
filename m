From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy_1_4: 1.4.54 -> 1.4.54-unstable-2025-08-16
Date: Mon, 13 Apr 2026 14:53:14 +0000
Message-ID: <501902.c4237331494@nixpkgs.nixlore.dev>
In-Reply-To: <501902@nixpkgs.nixlore.dev>
References: <501902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501902#issuecomment-4237331494
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501902`
Commit: [`1a817faf1292092f6b31a51148546413d33063bb`](https://github.com/NixOS/nixpkgs/commit/1a817faf1292092f6b31a51148546413d33063bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a817faf1292092f6b31a51148546413d33063bb..pull/501902/head))
Merge: [`c4eb0df6261fa7bacf0007c2bd28984d435fbc87`](https://github.com/NixOS/nixpkgs/commit/c4eb0df6261fa7bacf0007c2bd28984d435fbc87)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24346411896

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- androguard
- androguard.dist
- apkleaks
- apkleaks.dist
- basicswap
- basicswap.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- irrd
- irrd.dist
- jadx
- pacu
- pacu.dist
- pyca
- pyca.dist
- pyfa
- python313Packages.sqlalchemy_1_4
- python313Packages.sqlalchemy_1_4.dist
- python314Packages.sqlalchemy_1_4
- python314Packages.sqlalchemy_1_4.dist
- quark-engine
- quark-engine.dist

---
### `aarch64-linux`

  :white_check_mark: 23 packages built:

- androguard
- androguard.dist
- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- irrd
- irrd.dist
- jadx
- pacu
- pacu.dist
- pyca
- pyca.dist
- pyfa
- python313Packages.sqlalchemy_1_4
- python313Packages.sqlalchemy_1_4.dist
- python314Packages.sqlalchemy_1_4
- python314Packages.sqlalchemy_1_4.dist
- quark-engine
- quark-engine.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- jadx

  :white_check_mark: 10 packages built:

- androguard
- androguard.dist
- pacu
- pacu.dist
- python313Packages.sqlalchemy_1_4
- python313Packages.sqlalchemy_1_4.dist
- python314Packages.sqlalchemy_1_4
- python314Packages.sqlalchemy_1_4.dist
- quark-engine
- quark-engine.dist

---

Error logs: `aarch64-darwin`

jadx
<pre>2026-04-13T14:52:32.487+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=4d0a6c18-1b6f-4b28-afc5-a62febaba00f,javaHome=/nix/store/z6sy07psaxfanyd700hxsmig3zn0wxpx-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-13012-152648576/tmp.rzgDZEkUz0/daemon,pid=72480,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-13012-152648576/tmp.pQeP76DtS8/keystore,-Djavax.net.ssl.trustStorePassword=Q4SBZGEF2I2QFEZS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-13T14:52:32.488+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [fe275221-dae9-49a0-b7c6-81e7954d9d25 port:49247, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=4d0a6c18-1b6f-4b28-afc5-a62febaba00f,javaHome=/nix/store/z6sy07psaxfanyd700hxsmig3zn0wxpx-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-13012-152648576/tmp.rzgDZEkUz0/daemon,pid=72480,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-13012-152648576/tmp.pQeP76DtS8/keystore,-Djavax.net.ssl.trustStorePassword=Q4SBZGEF2I2QFEZS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-13T14:52:32.497+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-13T14:52:32.502+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-13T14:52:32.504+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-13T14:52:32.509+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-13T14:52:32.509+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-13T14:52:32.511+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-13T14:52:32.512+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-04-13T14:52:32.515+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-04-13T14:52:32.526+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-04-13T14:52:32.529+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-04-13T14:52:32.529+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
