From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnunet: 0.25.2 -> 0.26.2; taler: 1.0 -> 1.3
Date: Thu, 29 Jan 2026 07:20:18 +0000
Message-ID: <484551.c3815923641@nixpkgs.nixlore.dev>
In-Reply-To: <484551@nixpkgs.nixlore.dev>
References: <484551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484551#issuecomment-3815923641
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#484551](https://github.com/NixOS/nixpkgs/pull/484551)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484551`
Commit: [`c12dc98d99883835ba74ec345a2f628b2d48c748`](https://github.com/NixOS/nixpkgs/commit/c12dc98d99883835ba74ec345a2f628b2d48c748) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c12dc98d99883835ba74ec345a2f628b2d48c748..pull/484551/head))
Merge: [`cd124c06d565beda0fe7ca9eb7f2e90c625300dc`](https://github.com/NixOS/nixpkgs/commit/cd124c06d565beda0fe7ca9eb7f2e90c625300dc)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/21468053280

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 11 packages built:

- gnunet
- gnunet-messenger-cli
- libeufin
- libgnunetchat
- taler-challenger
- taler-exchange
- taler-mdb
- taler-merchant
- taler-sync
- taler-twister
- taler-wallet-core

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 11 packages built:

- gnunet
- gnunet-messenger-cli
- libeufin
- libgnunetchat
- taler-challenger
- taler-exchange
- taler-mdb
- taler-merchant
- taler-sync
- taler-twister
- taler-wallet-core

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- libeufin

  :white_check_mark: 3 packages built:

- gnunet
- gnunet-messenger-cli
- libgnunetchat

---

Error logs: `x86_64-darwin`

libeufin
<pre>2026-01-29T06:41:21.475+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [1f2039a3-c413-4105-8307-b21f60629168 port:49808, addresses:[localhost/127.0.0.1]].
2026-01-29T06:41:21.497+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Thu Jan 29 06:41:21 UTC 2026, with address: [1f2039a3-c413-4105-8307-b21f60629168 port:49808, addresses:[localhost/127.0.0.1]]
2026-01-29T06:41:21.498+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [1f2039a3-c413-4105-8307-b21f60629168 port:49808, addresses:[localhost/127.0.0.1]]
2026-01-29T06:41:21.499+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=bcbbd533-74c7-4daf-9a75-ed0a566cd111,javaHome=/nix/store/r41s31mplgaalz912kyw7vn3p7m49fqi-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-9778-1160919608/tmp.XrDaSZZM9z/daemon,pid=25805,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-9778-1160919608/tmp.hzRlfq9MRs/keystore,-Djavax.net.ssl.trustStorePassword=GAOKFEJS3GYVZNAM,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-29T06:41:21.501+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [1f2039a3-c413-4105-8307-b21f60629168 port:49808, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=bcbbd533-74c7-4daf-9a75-ed0a566cd111,javaHome=/nix/store/r41s31mplgaalz912kyw7vn3p7m49fqi-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-9778-1160919608/tmp.XrDaSZZM9z/daemon,pid=25805,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-9778-1160919608/tmp.hzRlfq9MRs/keystore,-Djavax.net.ssl.trustStorePassword=GAOKFEJS3GYVZNAM,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-29T06:41:21.537+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-29T06:41:21.548+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-29T06:41:21.554+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-29T06:41:21.564+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-29T06:41:21.567+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-29T06:41:21.590+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-29T06:41:21.616+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-29T06:41:21.618+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- libeufin

  :white_check_mark: 3 packages built:

- gnunet
- gnunet-messenger-cli
- libgnunetchat

---

Error logs: `aarch64-darwin`

libeufin
<pre>2026-01-29T06:36:43.915+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=4d51e964-1537-47f0-85d1-1e4e86703a89,javaHome=/nix/store/dccfc40cyivwlmd4qbl6lbfq4fzjfp95-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-44839-350276859/tmp.rXyGy2e8DU/daemon,pid=79932,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-44839-350276859/tmp.fw3FRUBOKx/keystore,-Djavax.net.ssl.trustStorePassword=XZ43BWOPVEUMZW5V,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-29T06:36:43.916+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [d7fa7621-73f6-4aa8-bbc2-0b38bb1990e6 port:49802, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=4d51e964-1537-47f0-85d1-1e4e86703a89,javaHome=/nix/store/dccfc40cyivwlmd4qbl6lbfq4fzjfp95-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home,javaVersion=17,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-44839-350276859/tmp.rXyGy2e8DU/daemon,pid=79932,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-44839-350276859/tmp.fw3FRUBOKx/keystore,-Djavax.net.ssl.trustStorePassword=XZ43BWOPVEUMZW5V,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-29T06:36:43.919+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-29T06:36:43.921+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-29T06:36:43.922+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-29T06:36:43.923+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-29T06:36:43.923+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-29T06:36:43.924+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-29T06:36:43.924+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-29T06:36:43.925+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-29T06:36:43.928+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-29T06:36:43.930+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-29T06:36:43.930+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
