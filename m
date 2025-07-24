From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 146 -> 151.1
Date: Thu, 24 Jul 2025 06:59:56 +0000
Message-ID: <427166.c3112285087@nixpkgs.nixlore.dev>
In-Reply-To: <427166@nixpkgs.nixlore.dev>
References: <427166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427166#issuecomment-3112285087
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427166`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/16489868864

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
<pre>2025-07-24T06:54:26.573+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=4a4ef559-f933-4d18-8687-ed162c38206b,javaHome=/nix/store/zwfh4w07k8ii5f13qfcxsznkngdf5v2g-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-mindustry-149.drv-4692-3236495/tmp.2VyI8PoPAq/daemon,pid=6232,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-mindustry-149.drv-4692-3236495/tmp.ZV8n182BsX/keystore,-Djavax.net.ssl.trustStorePassword=MESHYW23QZM3HTSK,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-07-24T06:54:26.575+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [59e92151-b3a0-45bc-9899-8e02a0cdefd1 port:49268, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=4a4ef559-f933-4d18-8687-ed162c38206b,javaHome=/nix/store/zwfh4w07k8ii5f13qfcxsznkngdf5v2g-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-mindustry-149.drv-4692-3236495/tmp.2VyI8PoPAq/daemon,pid=6232,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-mindustry-149.drv-4692-3236495/tmp.ZV8n182BsX/keystore,-Djavax.net.ssl.trustStorePassword=MESHYW23QZM3HTSK,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-07-24T06:54:26.584+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-24T06:54:26.588+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-24T06:54:26.589+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-24T06:54:26.594+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-24T06:54:26.595+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-24T06:54:26.598+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-24T06:54:26.599+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-07-24T06:54:26.604+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-07-24T06:54:26.632+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-07-24T06:54:26.634+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-07-24T06:54:26.635+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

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
<pre>2025-07-24T06:53:43.220+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=49e23d73-6b7e-4f41-8bc8-bc015506a0fc,javaHome=/nix/store/n8hbrr1dsf54kkiwkp1rc9y1sihmjsa7-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-mindustry-149.drv-4439-2666353690/tmp.G5bi1zxIhp/daemon,pid=5998,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-mindustry-149.drv-4439-2666353690/tmp.6m5Edwshml/keystore,-Djavax.net.ssl.trustStorePassword=FNBAHMQ65YZNVIMY,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-07-24T06:53:43.221+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [6e98192e-77f7-47dd-96a3-8d08da01a9d5 port:49269, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=49e23d73-6b7e-4f41-8bc8-bc015506a0fc,javaHome=/nix/store/n8hbrr1dsf54kkiwkp1rc9y1sihmjsa7-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-mindustry-149.drv-4439-2666353690/tmp.G5bi1zxIhp/daemon,pid=5998,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--illegal-access=permit,--add-opens=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.code=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.model=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.processing=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.main=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.jvm=ALL-UNNAMED,--add-opens=jdk.compiler/com.sun.tools.javac.comp=ALL-UNNAMED,--add-opens=java.base/sun.reflect.annotation=ALL-UNNAMED,-Xms256m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-build-mindustry-149.drv-4439-2666353690/tmp.6m5Edwshml/keystore,-Djavax.net.ssl.trustStorePassword=FNBAHMQ65YZNVIMY,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-07-24T06:53:43.225+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-24T06:53:43.226+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-24T06:53:43.227+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-24T06:53:43.228+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-24T06:53:43.228+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-24T06:53:43.229+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-24T06:53:43.229+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-07-24T06:53:43.243+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-07-24T06:53:43.247+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-07-24T06:53:43.248+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-07-24T06:53:43.248+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>
