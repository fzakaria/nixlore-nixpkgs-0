From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu17: 17.0.12 -> 17.0.18
Date: Tue, 17 Mar 2026 16:30:09 +0000
Message-ID: <500710.c4076308800@nixpkgs.nixlore.dev>
In-Reply-To: <500710@nixpkgs.nixlore.dev>
References: <500710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500710#issuecomment-4076308800
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500710`
Commit: [`27c7ddbb8c9188b3cd36f2808618b24654733aa0`](https://github.com/NixOS/nixpkgs/commit/27c7ddbb8c9188b3cd36f2808618b24654733aa0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27c7ddbb8c9188b3cd36f2808618b24654733aa0..pull/500710/head))
Merge: [`fe6bc4494e9160f312f41d679e59b09e3c0e9b53`](https://github.com/NixOS/nixpkgs/commit/fe6bc4494e9160f312f41d679e59b09e3c0e9b53)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/23202190751

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zulu17

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zulu17

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- gradle_7
- gradle_7-unwrapped

  :x: 9 packages failed to build:

- gpx-animator
- jmeter
- ktfmt
- libeufin
- mindustry-server
- prismlauncher
- prismlauncher-unwrapped
- slimevr-server
- sonarlint-ls

  :white_check_mark: 27 packages built:

- abcl
- androidenv.test-suite
- apacheKafka (apacheKafka_4_2)
- apacheKafka_3_9
- apacheKafka_4_0
- apacheKafka_4_1
- ballerina
- codeql
- cytoscape
- dbvisualizer
- dita-ot
- hmcl
- ijhttp
- jdk17 (javaPackages.compiler.openjdk17, jdk17_headless, openjdk17, openjdk17_headless, zulu17)
- jre17_minimal
- keystore-explorer
- minecraftServers.vanilla-1-17
- minecraftServers.vanilla-1-18
- minecraftServers.vanilla-1-19
- nf-test
- openrocket
- rundeck
- starsector
- tests.pkgs-lib.formats-tests
- tests.pkgs-lib.java-properties.jdk17
- tika
- wpcleaner

---

Error logs: `x86_64-darwin`

gpx-animator
<pre>2026-03-17T15:57:11.834+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=af860448-7a97-4067-bd1e-2ccd64c506d1,javaHome=/nix/store/m0i2cr0fw4f8irqz8z9kyp96aqykslvj-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15262-3225666941/tmp.PXwehLXNvu/daemon,pid=66384,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15262-3225666941/tmp.idHk38Aout/keystore,-Djavax.net.ssl.trustStorePassword=ROKKX33R4ONJAJFA,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:57:11.843+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [a2c7ba35-e258-4a78-a6e3-dd579fdca5f9 port:49224, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=af860448-7a97-4067-bd1e-2ccd64c506d1,javaHome=/nix/store/m0i2cr0fw4f8irqz8z9kyp96aqykslvj-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15262-3225666941/tmp.PXwehLXNvu/daemon,pid=66384,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15262-3225666941/tmp.idHk38Aout/keystore,-Djavax.net.ssl.trustStorePassword=ROKKX33R4ONJAJFA,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:57:11.856+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:57:11.861+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:57:11.862+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:57:11.870+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:57:11.872+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:57:11.880+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:57:11.891+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-17T15:57:11.893+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-17T15:57:11.945+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-17T15:57:11.959+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-17T15:57:11.963+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

jmeter
<pre>2026-03-17T15:57:33.637+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=8c89b542-38b2-4731-ad21-64346fbd4cef,javaHome=/nix/store/m0i2cr0fw4f8irqz8z9kyp96aqykslvj-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15262-3225666942/tmp.T47GOqMWFB/daemon,pid=67185,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=768m,-Xmx1500m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15262-3225666942/tmp.4mDZHKuccL/keystore,-Djavax.net.ssl.trustStorePassword=BI6VISOLOKII5LAA,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:57:33.640+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [5e678b6b-a6ef-4a8e-9239-78be88e1e9ce port:49227, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=8c89b542-38b2-4731-ad21-64346fbd4cef,javaHome=/nix/store/m0i2cr0fw4f8irqz8z9kyp96aqykslvj-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15262-3225666942/tmp.T47GOqMWFB/daemon,pid=67185,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=768m,-Xmx1500m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15262-3225666942/tmp.4mDZHKuccL/keystore,-Djavax.net.ssl.trustStorePassword=BI6VISOLOKII5LAA,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:57:33.673+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:57:33.680+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:57:33.684+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:57:33.695+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:57:33.701+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:57:33.713+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:57:33.714+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-17T15:57:33.717+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-17T15:57:33.752+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-17T15:57:33.769+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-17T15:57:33.770+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

ktfmt
<pre>2026-03-17T15:57:49.174+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=0cd248c8-6536-44a5-88ae-a564c641b6f8,javaHome=/nix/store/m0i2cr0fw4f8irqz8z9kyp96aqykslvj-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15262-3225666944/tmp.c7YXcW90Ac/daemon,pid=67836,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15262-3225666944/tmp.uuMhKz3ZBa/keystore,-Djavax.net.ssl.trustStorePassword=YNJRMQCWMVI5FT6F,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:57:49.176+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [c836257c-34d0-4874-94cc-b32aba799135 port:49234, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=0cd248c8-6536-44a5-88ae-a564c641b6f8,javaHome=/nix/store/m0i2cr0fw4f8irqz8z9kyp96aqykslvj-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15262-3225666944/tmp.c7YXcW90Ac/daemon,pid=67836,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15262-3225666944/tmp.uuMhKz3ZBa/keystore,-Djavax.net.ssl.trustStorePassword=YNJRMQCWMVI5FT6F,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:57:49.189+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:57:49.195+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:57:49.196+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:57:49.208+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:57:49.210+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:57:49.220+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:57:49.226+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-17T15:57:49.228+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-17T15:57:49.261+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-17T15:57:49.271+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-17T15:57:49.272+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

libeufin
<pre>2026-03-17T15:57:54.157+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=b34f1572-e7e2-4e0b-a50f-0296784afeb8,javaHome=/nix/store/m0i2cr0fw4f8irqz8z9kyp96aqykslvj-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15262-3225666945/tmp.EbimVMQUV8/daemon,pid=67876,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15262-3225666945/tmp.Feqsv3JSGM/keystore,-Djavax.net.ssl.trustStorePassword=EVPSQ4BAVGSZID7A,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:57:54.163+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [6d9846f6-ef88-40d5-96f6-4a70bf442a66 port:49235, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=b34f1572-e7e2-4e0b-a50f-0296784afeb8,javaHome=/nix/store/m0i2cr0fw4f8irqz8z9kyp96aqykslvj-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15262-3225666945/tmp.EbimVMQUV8/daemon,pid=67876,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15262-3225666945/tmp.Feqsv3JSGM/keystore,-Djavax.net.ssl.trustStorePassword=EVPSQ4BAVGSZID7A,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:57:54.188+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:57:54.198+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:57:54.200+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:57:54.218+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:57:54.223+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:57:54.228+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:57:54.232+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-17T15:57:54.234+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-17T15:57:54.288+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-17T15:57:54.295+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-17T15:57:54.296+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

mindustry-server
<pre>2026-03-17T15:58:07.292+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=1b151a70-42f7-45e5-99d3-a8d8d65d7fa0,javaHome=/nix/store/m0i2cr0fw4f8irqz8z9kyp96aqykslvj-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15262-3225666946/tmp.uHms3XgnBq/daemon,pid=68362,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xms128m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15262-3225666946/tmp.JKNcWyhtmW/keystore,-Djavax.net.ssl.trustStorePassword=FGZEYJCGBBYKGSTC,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:58:07.295+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [02e6b160-739f-4bb6-8699-ee0a21a4316b port:49238, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=1b151a70-42f7-45e5-99d3-a8d8d65d7fa0,javaHome=/nix/store/m0i2cr0fw4f8irqz8z9kyp96aqykslvj-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15262-3225666946/tmp.uHms3XgnBq/daemon,pid=68362,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xms128m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15262-3225666946/tmp.JKNcWyhtmW/keystore,-Djavax.net.ssl.trustStorePassword=FGZEYJCGBBYKGSTC,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:58:07.326+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:58:07.339+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:58:07.342+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:58:07.353+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:58:07.354+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:58:07.359+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:58:07.365+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-17T15:58:07.368+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-17T15:58:07.470+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-17T15:58:07.497+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-17T15:58:07.509+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

prismlauncher-unwrapped
<pre>17/22 Test #19: Version ..........................   Passed    0.51 sec
      Start 20: MetaComponentParse
18/22 Test #17: Packwiz ..........................   Passed    2.13 sec
      Start 21: CatPack
19/22 Test #18: Index ............................   Passed    2.30 sec
      Start 22: XmlLogs
20/22 Test #20: MetaComponentParse ...............   Passed    1.96 sec
21/22 Test #21: CatPack ..........................   Passed    1.83 sec
22/22 Test #22: XmlLogs ..........................   Passed    2.94 sec

95% tests passed, 1 tests failed out of 22

Total Test time (real) =  17.88 sec

The following tests FAILED:
	  7 - ResourceFolderModel (Failed)
Errors while running CTest
FAILED: [code=8] CMakeFiles/test.util
cd /nix/build/nix-15262-3225666953/source/build &amp;&amp; /nix/store/y2l23rw0nmn0a0fiv6a63faxbwn1vvca-cmake-4.1.2/bin/ctest
ninja: build stopped: subcommand failed.</pre>

slimevr-server
<pre>2026-03-17T16:02:31.598+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=8c1c5b69-e822-48ef-958b-2421a36cf39f,javaHome=/nix/store/m0i2cr0fw4f8irqz8z9kyp96aqykslvj-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15262-3225666963/tmp.nO88UaUSbL/daemon,pid=80659,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15262-3225666963/tmp.NTPFIpFHHH/keystore,-Djavax.net.ssl.trustStorePassword=AM5VCYG6PSQOKZ2Y,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T16:02:31.602+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [bdb352b2-ab31-474b-a062-58b6675f0e09 port:49243, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=8c1c5b69-e822-48ef-958b-2421a36cf39f,javaHome=/nix/store/m0i2cr0fw4f8irqz8z9kyp96aqykslvj-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15262-3225666963/tmp.nO88UaUSbL/daemon,pid=80659,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15262-3225666963/tmp.NTPFIpFHHH/keystore,-Djavax.net.ssl.trustStorePassword=AM5VCYG6PSQOKZ2Y,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T16:02:31.615+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T16:02:31.621+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T16:02:31.622+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T16:02:31.634+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T16:02:31.635+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T16:02:31.639+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T16:02:31.639+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-17T16:02:31.640+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-17T16:02:31.661+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-17T16:02:31.697+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-17T16:02:31.710+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

sonarlint-ls
<pre>    at org.codehaus.plexus.classworlds.launcher.Launcher.launch (Launcher.java:201)
    at org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode (Launcher.java:361)
    at org.codehaus.plexus.classworlds.launcher.Launcher.main (Launcher.java:314)
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  02:17 min
[INFO] Finished at: 2026-03-17T16:04:59Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.apache.maven.plugins:maven-shade-plugin:3.6.0:shade (default) on project sonarlint-language-server: Execution default of goal org.apache.maven.plugins:maven-shade-plugin:3.6.0:shade failed: Unable to load the mojo &#x27;shade&#x27; (or one of its required components) from the plugin &#x27;org.apache.maven.plugins:maven-shade-plugin:3.6.0&#x27;: java.util.NoSuchElementException
[ERROR]       role: org.apache.maven.plugin.Mojo
[ERROR]   roleHint: org.apache.maven.plugins:maven-shade-plugin:3.6.0:shade
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginContainerException
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- gradle_7
- gradle_7-unwrapped

  :x: 8 packages failed to build:

- gpx-animator
- jmeter
- ktfmt
- libeufin
- mindustry-server
- prismlauncher
- prismlauncher-unwrapped
- slimevr-server

  :white_check_mark: 28 packages built:

- abcl
- androidenv.test-suite
- apacheKafka (apacheKafka_4_2)
- apacheKafka_3_9
- apacheKafka_4_0
- apacheKafka_4_1
- ballerina
- codeql
- cytoscape
- dbvisualizer
- dita-ot
- hmcl
- ijhttp
- jdk17 (javaPackages.compiler.openjdk17, jdk17_headless, openjdk17, openjdk17_headless, zulu17)
- jre17_minimal
- keystore-explorer
- minecraftServers.vanilla-1-17
- minecraftServers.vanilla-1-18
- minecraftServers.vanilla-1-19
- nf-test
- openrocket
- rundeck
- sonarlint-ls
- starsector
- tests.pkgs-lib.formats-tests
- tests.pkgs-lib.java-properties.jdk17
- tika
- wpcleaner

---

Error logs: `aarch64-darwin`

gpx-animator
<pre>2026-03-17T15:48:06.698+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=afe93f13-bf8b-43ae-8b3e-9732f841c9b8,javaHome=/nix/store/pn7r5cak6qr2hc7g2aq0k2hrxv14h88m-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3605-4257568137/tmp.7h6SHpvbKx/daemon,pid=41273,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3605-4257568137/tmp.K5tExz2wll/keystore,-Djavax.net.ssl.trustStorePassword=WI2SIGV4B2ZCPYQ2,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:48:06.699+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [37e6ddd5-427a-4ada-87cd-ff871799815d port:49224, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=afe93f13-bf8b-43ae-8b3e-9732f841c9b8,javaHome=/nix/store/pn7r5cak6qr2hc7g2aq0k2hrxv14h88m-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3605-4257568137/tmp.7h6SHpvbKx/daemon,pid=41273,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3605-4257568137/tmp.K5tExz2wll/keystore,-Djavax.net.ssl.trustStorePassword=WI2SIGV4B2ZCPYQ2,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:48:06.703+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:48:06.705+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:48:06.705+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:48:06.706+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:48:06.707+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:48:06.708+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:48:06.708+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-17T15:48:06.709+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-17T15:48:06.714+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-17T15:48:06.717+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-17T15:48:06.717+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

jmeter
<pre>2026-03-17T15:48:05.677+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=1891d60b-1c55-445b-a3a5-c3247804b572,javaHome=/nix/store/pn7r5cak6qr2hc7g2aq0k2hrxv14h88m-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3605-4257568133/tmp.ulRg4QMy69/daemon,pid=41204,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=768m,-Xmx1500m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3605-4257568133/tmp.QdoCgW6nY5/keystore,-Djavax.net.ssl.trustStorePassword=IY2PHRA4BWDZ3XSE,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:48:05.678+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [31e65304-56d4-40f6-825e-dda146a3481a port:49223, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=1891d60b-1c55-445b-a3a5-c3247804b572,javaHome=/nix/store/pn7r5cak6qr2hc7g2aq0k2hrxv14h88m-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3605-4257568133/tmp.ulRg4QMy69/daemon,pid=41204,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=768m,-Xmx1500m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3605-4257568133/tmp.QdoCgW6nY5/keystore,-Djavax.net.ssl.trustStorePassword=IY2PHRA4BWDZ3XSE,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:48:05.686+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:48:05.688+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:48:05.688+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:48:05.690+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:48:05.690+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:48:05.691+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:48:05.691+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-17T15:48:05.692+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-17T15:48:05.696+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-17T15:48:05.696+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-17T15:48:05.697+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

ktfmt
<pre>2026-03-17T15:48:05.449+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=89605841-f5bc-40b6-a3d8-6db690664948,javaHome=/nix/store/pn7r5cak6qr2hc7g2aq0k2hrxv14h88m-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3605-4257568136/tmp.KlpOZXOtY4/daemon,pid=41200,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3605-4257568136/tmp.YYhoDMQ00s/keystore,-Djavax.net.ssl.trustStorePassword=4AMBFO6CH5HSXWH7,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:48:05.449+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [9dd4e244-a6c5-415e-acaf-653142f0b53a port:49222, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=89605841-f5bc-40b6-a3d8-6db690664948,javaHome=/nix/store/pn7r5cak6qr2hc7g2aq0k2hrxv14h88m-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3605-4257568136/tmp.KlpOZXOtY4/daemon,pid=41200,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3605-4257568136/tmp.YYhoDMQ00s/keystore,-Djavax.net.ssl.trustStorePassword=4AMBFO6CH5HSXWH7,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:48:05.454+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:48:05.456+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:48:05.456+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:48:05.457+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:48:05.457+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:48:05.459+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:48:05.459+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-17T15:48:05.459+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-17T15:48:05.464+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-17T15:48:05.464+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-17T15:48:05.464+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

libeufin
<pre>2026-03-17T15:48:11.910+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=12fc6ba0-ebe3-4ab1-890e-740fced870fa,javaHome=/nix/store/pn7r5cak6qr2hc7g2aq0k2hrxv14h88m-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3605-4257568138/tmp.iHhVTZnYEI/daemon,pid=41877,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3605-4257568138/tmp.0HXK7Blw26/keystore,-Djavax.net.ssl.trustStorePassword=KKLBVEZVYO3L6CHC,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:48:11.911+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [402520fe-e997-41ce-a08c-f95e4e46c2a8 port:49229, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=12fc6ba0-ebe3-4ab1-890e-740fced870fa,javaHome=/nix/store/pn7r5cak6qr2hc7g2aq0k2hrxv14h88m-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3605-4257568138/tmp.iHhVTZnYEI/daemon,pid=41877,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3605-4257568138/tmp.0HXK7Blw26/keystore,-Djavax.net.ssl.trustStorePassword=KKLBVEZVYO3L6CHC,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:48:11.917+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:48:11.919+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:48:11.920+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:48:11.921+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:48:11.921+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:48:11.924+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:48:11.950+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-17T15:48:11.951+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-17T15:48:11.961+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-17T15:48:11.962+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-17T15:48:11.962+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

mindustry-server
<pre>2026-03-17T15:48:12.706+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Tue Mar 17 15:48:12 UTC 2026, with address: [158c3e77-521d-4f0c-862a-18f453d66aaf port:49230, addresses:[localhost/127.0.0.1]]
2026-03-17T15:48:12.707+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [158c3e77-521d-4f0c-862a-18f453d66aaf port:49230, addresses:[localhost/127.0.0.1]]
2026-03-17T15:48:12.707+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=4b10d71a-6d01-437f-ab94-c6e4b6028c88,javaHome=/nix/store/pn7r5cak6qr2hc7g2aq0k2hrxv14h88m-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3605-4257568139/tmp.U7PE6bszNE/daemon,pid=41992,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xms128m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3605-4257568139/tmp.rGaQnyITWx/keystore,-Djavax.net.ssl.trustStorePassword=FHBEA6PGTR4B3U5I,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:48:12.708+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [158c3e77-521d-4f0c-862a-18f453d66aaf port:49230, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=4b10d71a-6d01-437f-ab94-c6e4b6028c88,javaHome=/nix/store/pn7r5cak6qr2hc7g2aq0k2hrxv14h88m-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3605-4257568139/tmp.U7PE6bszNE/daemon,pid=41992,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xms128m,-Xmx1024m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3605-4257568139/tmp.rGaQnyITWx/keystore,-Djavax.net.ssl.trustStorePassword=FHBEA6PGTR4B3U5I,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:48:12.713+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:48:12.722+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:48:12.722+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:48:12.723+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:48:12.724+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:48:12.725+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:48:12.725+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-17T15:48:12.726+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-17T15:48:12.747+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

prismlauncher-unwrapped
<pre>QDEBUG : ResourceFolderModelTest::test_enable_disable() res_1 is initially enabled.
QDEBUG : ResourceFolderModelTest::test_enable_disable() res_1 got successfully toggled.
QDEBUG : ResourceFolderModelTest::test_enable_disable() res_1 got successfully toggled again.
QDEBUG : ResourceFolderModelTest::test_enable_disable() res_1 got back to its initial state.
PASS   : ResourceFolderModelTest::test_enable_disable()
PASS   : ResourceFolderModelTest::cleanupTestCase()
Totals: 5 passed, 1 failed, 0 skipped, 0 blacklisted, 3922ms
********* Finished testing of ResourceFolderModelTest *********

95% tests passed, 1 tests failed out of 22

Total Test time (real) =   4.32 sec

The following tests FAILED:
	  7 - ResourceFolderModel (Failed)
Errors while running CTest
FAILED: [code=8] CMakeFiles/test.util
cd /nix/build/nix-3605-4257568146/source/build &amp;&amp; /nix/store/nyj5c3998hrgrjs9ljn437kxvg9mfgsq-cmake-4.1.2/bin/ctest
ninja: build stopped: subcommand failed.</pre>

slimevr-server
<pre>2026-03-17T15:48:37.930+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Tue Mar 17 15:48:37 UTC 2026, with address: [94569527-e6d6-4000-9a18-9f3ffc1b5906 port:49233, addresses:[localhost/127.0.0.1]]
2026-03-17T15:48:37.931+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [94569527-e6d6-4000-9a18-9f3ffc1b5906 port:49233, addresses:[localhost/127.0.0.1]]
2026-03-17T15:48:37.931+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=6023e0f7-87f5-4d3b-95e9-67f5f441eafa,javaHome=/nix/store/pn7r5cak6qr2hc7g2aq0k2hrxv14h88m-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3605-4257568156/tmp.QsDQ7AjrX5/daemon,pid=45958,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3605-4257568156/tmp.NBxtv8rPvE/keystore,-Djavax.net.ssl.trustStorePassword=LOBDOSZ6U4Z33SNS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:48:37.931+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [94569527-e6d6-4000-9a18-9f3ffc1b5906 port:49233, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=6023e0f7-87f5-4d3b-95e9-67f5f441eafa,javaHome=/nix/store/pn7r5cak6qr2hc7g2aq0k2hrxv14h88m-zulu-ca-jdk-17.0.18/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3605-4257568156/tmp.QsDQ7AjrX5/daemon,pid=45958,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3605-4257568156/tmp.NBxtv8rPvE/keystore,-Djavax.net.ssl.trustStorePassword=LOBDOSZ6U4Z33SNS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-17T15:48:37.939+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:48:37.941+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:48:37.942+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:48:37.943+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-17T15:48:37.944+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-17T15:48:37.945+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-17T15:48:37.945+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-17T15:48:37.946+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-17T15:48:37.984+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
