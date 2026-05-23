From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimevr: 18.2.0 -> 20.1.0
Date: Sat, 23 May 2026 00:18:50 +0000
Message-ID: <511205.c4523486013@nixpkgs.nixlore.dev>
In-Reply-To: <511205@nixpkgs.nixlore.dev>
References: <511205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511205#issuecomment-4523486013
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511205`
Commit: [`b98a281e783d046cd9111acc90a13d2fae804829`](https://github.com/NixOS/nixpkgs/commit/b98a281e783d046cd9111acc90a13d2fae804829) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b98a281e783d046cd9111acc90a13d2fae804829..pull/511205/head))
Merge: [`5fe5057c440909071b556833ee2f4fcca962569e`](https://github.com/NixOS/nixpkgs/commit/5fe5057c440909071b556833ee2f4fcca962569e)

Logs: https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/26317626271

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- slimevr
- slimevr-server

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- slimevr
- slimevr-server

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- slimevr-server

---

Error logs: `x86_64-darwin`

slimevr-server
<pre>2026-05-23T00:18:21.345+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=9e55b92e-983e-413b-942e-fec4b23b8f42,javaHome=/nix/store/rcsl1ck2fa8phyq718ynim40msdlcqmv-zulu-ca-jdk-17.0.19/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-28162-3955344021/tmp.XHhflcVFHu/daemon,pid=31433,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-28162-3955344021/tmp.CV713wzN8Q/keystore,-Djavax.net.ssl.trustStorePassword=YR4N2E7PZ7TMH5TB,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-23T00:18:21.348+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [c42502f6-729d-4e86-a4f9-96fbce4428a8 port:49238, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=9e55b92e-983e-413b-942e-fec4b23b8f42,javaHome=/nix/store/rcsl1ck2fa8phyq718ynim40msdlcqmv-zulu-ca-jdk-17.0.19/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-28162-3955344021/tmp.XHhflcVFHu/daemon,pid=31433,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-28162-3955344021/tmp.CV713wzN8Q/keystore,-Djavax.net.ssl.trustStorePassword=YR4N2E7PZ7TMH5TB,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-23T00:18:21.358+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-23T00:18:21.367+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-23T00:18:21.370+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-23T00:18:21.375+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-23T00:18:21.376+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-23T00:18:21.379+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-23T00:18:21.386+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-23T00:18:21.388+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-23T00:18:21.411+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-23T00:18:21.416+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-23T00:18:21.417+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- slimevr-server

---

Error logs: `aarch64-darwin`

slimevr-server
<pre>2026-05-23T00:10:36.981+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=1c6839ff-1a0e-47ec-ab0b-26baf3a8adcb,javaHome=/nix/store/sv1a2l1bxzxh63rhy64fgds4hiy1awaj-zulu-ca-jdk-17.0.19/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-45743-3150031226/tmp.2TdCFlNHVr/daemon,pid=48444,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-45743-3150031226/tmp.mqtRxYzPKs/keystore,-Djavax.net.ssl.trustStorePassword=BEVNH3FFPAUFDGLP,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-23T00:10:36.981+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [c36ce1b9-fe9e-4b9c-9689-b3a5ead284a6 port:49227, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=1c6839ff-1a0e-47ec-ab0b-26baf3a8adcb,javaHome=/nix/store/sv1a2l1bxzxh63rhy64fgds4hiy1awaj-zulu-ca-jdk-17.0.19/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-45743-3150031226/tmp.2TdCFlNHVr/daemon,pid=48444,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-45743-3150031226/tmp.mqtRxYzPKs/keystore,-Djavax.net.ssl.trustStorePassword=BEVNH3FFPAUFDGLP,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-23T00:10:36.985+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-23T00:10:36.986+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-23T00:10:36.987+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-23T00:10:36.988+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-23T00:10:36.988+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-23T00:10:36.989+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-23T00:10:36.989+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-23T00:10:36.990+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-23T00:10:36.993+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-23T00:10:36.994+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-23T00:10:36.995+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
