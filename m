From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mindustry: 152.2 -> 153, fix `buildPhase`
Date: Fri, 05 Dec 2025 12:36:35 +0000
Message-ID: <467556.c3616760066@nixpkgs.nixlore.dev>
In-Reply-To: <467556@nixpkgs.nixlore.dev>
References: <467556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467556#issuecomment-3616760066
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467556`
Commit: [`76df57e4a6bba3c1db25799d07a24c58dd704c47`](https://github.com/NixOS/nixpkgs/commit/76df57e4a6bba3c1db25799d07a24c58dd704c47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76df57e4a6bba3c1db25799d07a24c58dd704c47..pull/467556/head))
Merge: [`4154c3a89665769aab62f257e45928316e9a8ee0`](https://github.com/NixOS/nixpkgs/commit/4154c3a89665769aab62f257e45928316e9a8ee0)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19962914407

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
<pre>2025-12-05T12:33:42.254+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=57abcd1b-ce85-46ab-989e-13171be3916f,javaHome=/nix/store/vb19xh0lvakc9z243sxvapyafscgsa76-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-7452-3651173392/tmp.c4FZqCGOBA/daemon,pid=8813,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx8192m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-7452-3651173392/tmp.Nm67qlqnft/keystore,-Djavax.net.ssl.trustStorePassword=ITNUGFNJCUHBREKG,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-05T12:33:42.255+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [1e7a733b-26da-4e7c-8e13-18a764492857 port:49222, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=57abcd1b-ce85-46ab-989e-13171be3916f,javaHome=/nix/store/vb19xh0lvakc9z243sxvapyafscgsa76-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-7452-3651173392/tmp.c4FZqCGOBA/daemon,pid=8813,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx8192m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-7452-3651173392/tmp.Nm67qlqnft/keystore,-Djavax.net.ssl.trustStorePassword=ITNUGFNJCUHBREKG,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-05T12:33:42.268+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-05T12:33:42.273+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-05T12:33:42.274+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-05T12:33:42.285+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-05T12:33:42.293+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-05T12:33:42.302+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-05T12:33:42.303+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-12-05T12:33:42.304+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-12-05T12:33:42.329+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-12-05T12:33:42.331+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-12-05T12:33:42.331+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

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
<pre>2025-12-05T12:33:03.744+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=c997f82e-f6a0-4ff3-bcab-c4d09d4a3884,javaHome=/nix/store/1zk09245ijh8dyhlmdrlgv706q0z840l-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6407-721705239/tmp.sRZjrJSkMZ/daemon,pid=7490,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx8192m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6407-721705239/tmp.1OXjpfJq4d/keystore,-Djavax.net.ssl.trustStorePassword=F36FAOBCEVNRSC6M,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-05T12:33:03.746+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [fccf150e-35ae-49ec-9079-850fd9d93ff5 port:49222, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=c997f82e-f6a0-4ff3-bcab-c4d09d4a3884,javaHome=/nix/store/1zk09245ijh8dyhlmdrlgv706q0z840l-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6407-721705239/tmp.sRZjrJSkMZ/daemon,pid=7490,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx8192m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6407-721705239/tmp.1OXjpfJq4d/keystore,-Djavax.net.ssl.trustStorePassword=F36FAOBCEVNRSC6M,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-05T12:33:03.752+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-05T12:33:03.756+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-05T12:33:03.757+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-05T12:33:03.760+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-05T12:33:03.760+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-05T12:33:03.764+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-05T12:33:03.765+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-12-05T12:33:03.767+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-12-05T12:33:03.776+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-12-05T12:33:03.778+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-12-05T12:33:03.779+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
