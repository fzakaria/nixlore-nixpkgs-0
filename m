From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 146 -> 151.1
Date: Mon, 21 Jul 2025 15:15:56 +0000
Message-ID: <427166.c3097204756@nixpkgs.nixlore.dev>
In-Reply-To: <427166@nixpkgs.nixlore.dev>
References: <427166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427166#issuecomment-3097204756
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427166`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/16420693624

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
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mindustry-server

---

Error logs: `x86_64-darwin`

mindustry-server
<pre>2025-07-21T15:09:54.757+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=821d60c2-907d-4631-89b6-fa57afd15ac9,javaHome=/nix/store/zwfh4w07k8ii5f13qfcxsznkngdf5v2g-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-mindustry-149.drv-0/tmp.kckWfczBoc/daemon,pid=5955,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-mindustry-149.drv-0/tmp.FpAndRCbOb/keystore,-Djavax.net.ssl.trustStorePassword=U3SHXKQTYT6IJZWH,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-07-21T15:09:54.760+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [c8f980c9-fd97-46de-9508-e1302e00c2c9 port:49263, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=821d60c2-907d-4631-89b6-fa57afd15ac9,javaHome=/nix/store/zwfh4w07k8ii5f13qfcxsznkngdf5v2g-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-mindustry-149.drv-0/tmp.kckWfczBoc/daemon,pid=5955,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-mindustry-149.drv-0/tmp.FpAndRCbOb/keystore,-Djavax.net.ssl.trustStorePassword=U3SHXKQTYT6IJZWH,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-07-21T15:09:54.769+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-21T15:09:54.774+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-21T15:09:54.777+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-21T15:09:54.781+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-21T15:09:54.782+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-21T15:09:54.786+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-21T15:09:54.786+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-07-21T15:09:54.791+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-07-21T15:09:54.819+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-07-21T15:09:54.820+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-07-21T15:09:54.821+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mindustry-server

---

Error logs: `aarch64-darwin`

mindustry-server
<pre>2025-07-21T15:10:51.844+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=98af7bf0-35d6-4acb-9b18-12d1f7354a28,javaHome=/nix/store/n8hbrr1dsf54kkiwkp1rc9y1sihmjsa7-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-mindustry-149.drv-0/tmp.YRdjZUrIh2/daemon,pid=6562,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-mindustry-149.drv-0/tmp.E7xUEM3uwv/keystore,-Djavax.net.ssl.trustStorePassword=ERN7NKHQRSLM25FS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-07-21T15:10:51.846+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [bcb71e70-5478-4a15-b948-31c1e150349b port:49264, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=98af7bf0-35d6-4acb-9b18-12d1f7354a28,javaHome=/nix/store/n8hbrr1dsf54kkiwkp1rc9y1sihmjsa7-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-mindustry-149.drv-0/tmp.YRdjZUrIh2/daemon,pid=6562,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-mindustry-149.drv-0/tmp.E7xUEM3uwv/keystore,-Djavax.net.ssl.trustStorePassword=ERN7NKHQRSLM25FS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-07-21T15:10:51.852+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-21T15:10:51.854+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-21T15:10:51.855+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-21T15:10:51.856+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-21T15:10:51.856+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-21T15:10:51.858+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-21T15:10:51.858+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-07-21T15:10:51.859+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-07-21T15:10:51.865+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-07-21T15:10:51.867+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-07-21T15:10:51.867+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>
