From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy_1_4: 1.4.54 -> 1.4.54-unstable-2025-08-16
Date: Tue, 24 Mar 2026 13:58:15 +0000
Message-ID: <501902.c4118533564@nixpkgs.nixlore.dev>
In-Reply-To: <501902@nixpkgs.nixlore.dev>
References: <501902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501902#issuecomment-4118533564
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- basicswap is an existing failure: https://hydra.nixos.org/build/324130701
- jadx fails with `Could not connect to the Gradle daemon`, which is likely unrelated to this change, as sqlalchemy is pulled in via quark-engine, which only becomes relevant in `installPhase` of jadx

## `nixpkgs-review` result for [#501902](https://github.com/NixOS/nixpkgs/pull/501902)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501902`
Commit: [`1a817faf1292092f6b31a51148546413d33063bb`](https://github.com/NixOS/nixpkgs/commit/1a817faf1292092f6b31a51148546413d33063bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a817faf1292092f6b31a51148546413d33063bb..pull/501902/head))
Merge: [`713e29561527f8d7180eb44cfe31360c2912c2d3`](https://github.com/NixOS/nixpkgs/commit/713e29561527f8d7180eb44cfe31360c2912c2d3)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23487012150

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- basicswap
- basicswap.dist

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
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 5 packages marked as broken and skipped:

- apkleaks
- apkleaks.dist
- jadx
- quark-engine
- quark-engine.dist

  :white_check_mark: 10 packages built:

- androguard
- androguard.dist
- fdroidserver
- fdroidserver.dist
- pacu
- pacu.dist
- python313Packages.sqlalchemy_1_4
- python313Packages.sqlalchemy_1_4.dist
- python314Packages.sqlalchemy_1_4
- python314Packages.sqlalchemy_1_4.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- jadx

  :white_check_mark: 12 packages built:

- androguard
- androguard.dist
- fdroidserver
- fdroidserver.dist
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
<pre>2026-03-24T11:53:50.807+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=4a1fb58e-bb94-4091-824e-3390fe78b49e,javaHome=/nix/store/z6sy07psaxfanyd700hxsmig3zn0wxpx-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4396-2187288952/tmp.poPjjWW25I/daemon,pid=37772,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4396-2187288952/tmp.c42hCawe1Y/keystore,-Djavax.net.ssl.trustStorePassword=CQN3K7IS3Q2WEHCW,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-24T11:53:50.807+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [b7f45dae-a3d5-4442-92e8-53f7bae022c8 port:49231, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=4a1fb58e-bb94-4091-824e-3390fe78b49e,javaHome=/nix/store/z6sy07psaxfanyd700hxsmig3zn0wxpx-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4396-2187288952/tmp.poPjjWW25I/daemon,pid=37772,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4396-2187288952/tmp.c42hCawe1Y/keystore,-Djavax.net.ssl.trustStorePassword=CQN3K7IS3Q2WEHCW,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-24T11:53:50.811+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-24T11:53:50.813+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-24T11:53:50.813+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-24T11:53:50.814+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-24T11:53:50.814+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-24T11:53:50.816+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-24T11:53:50.816+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-24T11:53:50.816+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-24T11:53:50.821+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-24T11:53:50.821+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-24T11:53:50.821+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
