From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 153 -> 154.3
Date: Tue, 10 Feb 2026 04:36:53 +0000
Message-ID: <488275.c3875270930@nixpkgs.nixlore.dev>
In-Reply-To: <488275@nixpkgs.nixlore.dev>
References: <488275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488275#issuecomment-3875270930
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488275`
Commit: [`0f99aa9ad1e55c65cf89a84b92d66e676fd7b3f9`](https://github.com/NixOS/nixpkgs/commit/0f99aa9ad1e55c65cf89a84b92d66e676fd7b3f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f99aa9ad1e55c65cf89a84b92d66e676fd7b3f9..pull/488275/head))
Merge: [`3cd3ac17d39fb8f7d43a62960d1ca8c04f6751cc`](https://github.com/NixOS/nixpkgs/commit/3cd3ac17d39fb8f7d43a62960d1ca8c04f6751cc)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/21817476209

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
<pre>2026-02-10T04:36:16.125+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=c73dcaa7-6d25-404d-a4f7-32ab3dcad4f0,javaHome=/nix/store/r41s31mplgaalz912kyw7vn3p7m49fqi-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3833-1929166546/tmp.sYwv2Frhep/daemon,pid=5170,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx8192m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3833-1929166546/tmp.dhqgwE7Yjp/keystore,-Djavax.net.ssl.trustStorePassword=ZJZMV7VKW4EESVAI,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-02-10T04:36:16.132+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [df6d10da-9025-4751-aa30-5952b368f894 port:49209, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=c73dcaa7-6d25-404d-a4f7-32ab3dcad4f0,javaHome=/nix/store/r41s31mplgaalz912kyw7vn3p7m49fqi-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3833-1929166546/tmp.sYwv2Frhep/daemon,pid=5170,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx8192m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3833-1929166546/tmp.dhqgwE7Yjp/keystore,-Djavax.net.ssl.trustStorePassword=ZJZMV7VKW4EESVAI,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-02-10T04:36:16.171+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-02-10T04:36:16.177+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-02-10T04:36:16.180+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-02-10T04:36:16.197+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-02-10T04:36:16.200+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-02-10T04:36:16.220+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-02-10T04:36:16.228+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-02-10T04:36:16.230+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-02-10T04:36:16.270+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-02-10T04:36:16.281+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-02-10T04:36:16.284+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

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
<pre>2026-02-10T04:30:27.384+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=617eac5c-8eda-4fca-8841-fc91b41e40b1,javaHome=/nix/store/dccfc40cyivwlmd4qbl6lbfq4fzjfp95-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4306-462283205/tmp.UEmkLxINMw/daemon,pid=5193,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx8192m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4306-462283205/tmp.3UOUEyg9PX/keystore,-Djavax.net.ssl.trustStorePassword=FIMPXNUS77LAWETH,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-02-10T04:30:27.384+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [fc066cf6-3591-4b31-9508-35cb46b063d8 port:49210, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=617eac5c-8eda-4fca-8841-fc91b41e40b1,javaHome=/nix/store/dccfc40cyivwlmd4qbl6lbfq4fzjfp95-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4306-462283205/tmp.UEmkLxINMw/daemon,pid=5193,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx8192m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4306-462283205/tmp.3UOUEyg9PX/keystore,-Djavax.net.ssl.trustStorePassword=FIMPXNUS77LAWETH,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-02-10T04:30:27.397+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-02-10T04:30:27.399+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-02-10T04:30:27.400+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-02-10T04:30:27.405+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-02-10T04:30:27.408+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-02-10T04:30:27.411+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-02-10T04:30:27.411+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-02-10T04:30:27.420+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-02-10T04:30:27.435+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-02-10T04:30:27.440+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-02-10T04:30:27.440+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
