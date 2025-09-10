From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 146 -> 151.1
Date: Wed, 10 Sep 2025 11:19:05 +0000
Message-ID: <427166.c3274506715@nixpkgs.nixlore.dev>
In-Reply-To: <427166@nixpkgs.nixlore.dev>
References: <427166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427166#issuecomment-3274506715
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427166`
Commit: [`73bc9b21bf0cfbe47500558350afc5bbb6a06663`](https://github.com/NixOS/nixpkgs/commit/73bc9b21bf0cfbe47500558350afc5bbb6a06663) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73bc9b21bf0cfbe47500558350afc5bbb6a06663..pull/427166/head))
Merge: [`03946c574e81ce5be2a7bc34108db54759e86fad`](https://github.com/NixOS/nixpkgs/commit/03946c574e81ce5be2a7bc34108db54759e86fad)

Logs: https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/17611784600

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mindustry
- mindustry-server
- mindustry-wayland

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mindustry-server

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mindustry-server

---

Error logs: `x86_64-darwin`

mindustry-server
<pre>2025-09-10T11:14:58.847+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=e10d3126-44da-42b4-b19f-524ddf840989,javaHome=/nix/store/j01jsl0zi023b9s8kkw9smczzxrs3bnz-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-mindustry-151.1.drv-7072-1010067798/tmp.mHeXYoTfuy/daemon,pid=8779,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-mindustry-151.1.drv-7072-1010067798/tmp.hqKmBhbAK6/keystore,-Djavax.net.ssl.trustStorePassword=G3GF7FIDMP6FBTPT,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-09-10T11:14:58.851+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [93991b68-4628-4e30-aa68-3ca49f46a521 port:49269, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=e10d3126-44da-42b4-b19f-524ddf840989,javaHome=/nix/store/j01jsl0zi023b9s8kkw9smczzxrs3bnz-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-mindustry-151.1.drv-7072-1010067798/tmp.mHeXYoTfuy/daemon,pid=8779,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-mindustry-151.1.drv-7072-1010067798/tmp.hqKmBhbAK6/keystore,-Djavax.net.ssl.trustStorePassword=G3GF7FIDMP6FBTPT,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-09-10T11:14:58.860+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-09-10T11:14:58.864+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-09-10T11:14:58.865+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-09-10T11:14:58.871+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-09-10T11:14:58.872+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-09-10T11:14:58.875+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-09-10T11:14:58.876+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-09-10T11:14:58.877+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-09-10T11:14:58.904+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-09-10T11:14:58.907+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-09-10T11:14:58.909+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mindustry-server

---

Error logs: `aarch64-darwin`

mindustry-server
<pre>2025-09-10T11:11:16.618+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=77b388fb-5b94-468b-82a9-2713b442af73,javaHome=/nix/store/c0zwkd0idwp22ic1aw5ax3ncn0648689-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-mindustry-151.1.drv-3937-3995215548/tmp.J1idi9NbuV/daemon,pid=5331,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-mindustry-151.1.drv-3937-3995215548/tmp.ICCSqwln3L/keystore,-Djavax.net.ssl.trustStorePassword=52VX5ZPMI3XW7H3P,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-09-10T11:11:16.618+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [1350e495-72e5-461f-a126-402f6d37230b port:49270, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=77b388fb-5b94-468b-82a9-2713b442af73,javaHome=/nix/store/c0zwkd0idwp22ic1aw5ax3ncn0648689-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-mindustry-151.1.drv-3937-3995215548/tmp.J1idi9NbuV/daemon,pid=5331,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-mindustry-151.1.drv-3937-3995215548/tmp.ICCSqwln3L/keystore,-Djavax.net.ssl.trustStorePassword=52VX5ZPMI3XW7H3P,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-09-10T11:11:16.624+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-09-10T11:11:16.626+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-09-10T11:11:16.628+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-09-10T11:11:16.629+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-09-10T11:11:16.629+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-09-10T11:11:16.631+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-09-10T11:11:16.631+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-09-10T11:11:16.632+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-09-10T11:11:16.639+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-09-10T11:11:16.639+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-09-10T11:11:16.640+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
