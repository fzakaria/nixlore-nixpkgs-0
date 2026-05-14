From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photon-geocoder: init at 1.1.0
Date: Thu, 14 May 2026 06:20:12 +0000
Message-ID: <520015.c4448167766@nixpkgs.nixlore.dev>
In-Reply-To: <520015@nixpkgs.nixlore.dev>
References: <520015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520015#issuecomment-4448167766
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520015`
Commit: [`e38a0aa75a141d6c68adf19e78944fb4acd38271`](https://github.com/NixOS/nixpkgs/commit/e38a0aa75a141d6c68adf19e78944fb4acd38271) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e38a0aa75a141d6c68adf19e78944fb4acd38271..pull/520015/head))
Merge: [`ecf8e7cecf40c307f10a16214074a16c0dc96c27`](https://github.com/NixOS/nixpkgs/commit/ecf8e7cecf40c307f10a16214074a16c0dc96c27)

Logs: https://github.com/Gigahawk/nixpkgs-review-gha/actions/runs/25845009073

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- photon-geocoder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- photon-geocoder

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- photon-geocoder

---

Error logs: `x86_64-darwin`

photon-geocoder
<pre>2026-05-14T06:19:37.376+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=445a0243-a118-4b73-b17e-236cb8da247d,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-22743-978116945/tmp.5wFlITVPzi/daemon,pid=31382,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-22743-978116945/tmp.4ltPC9iDyq/keystore,-Djavax.net.ssl.trustStorePassword=RAG2TDMPS5X4AFXR,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-14T06:19:37.380+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [20b2163b-64f9-4e4a-a2cf-37afe542ae55 port:49415, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=445a0243-a118-4b73-b17e-236cb8da247d,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-22743-978116945/tmp.5wFlITVPzi/daemon,pid=31382,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-22743-978116945/tmp.4ltPC9iDyq/keystore,-Djavax.net.ssl.trustStorePassword=RAG2TDMPS5X4AFXR,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-14T06:19:37.400+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-14T06:19:37.412+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-14T06:19:37.418+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-14T06:19:37.429+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-14T06:19:37.431+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-14T06:19:37.436+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-14T06:19:37.438+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-14T06:19:37.440+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-14T06:19:37.479+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-14T06:19:37.483+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-14T06:19:37.489+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- photon-geocoder

---

Error logs: `aarch64-darwin`

photon-geocoder
<pre>2026-05-14T06:17:02.534+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=bd431bd9-cd73-4e6f-8552-56456a46a329,javaHome=/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6151-4009735703/tmp.ekp7IWsX2Q/daemon,pid=12405,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6151-4009735703/tmp.vgSrvbMALf/keystore,-Djavax.net.ssl.trustStorePassword=LYTZOWBNTZQVE6LX,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-14T06:17:02.535+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [74104a76-0e01-422b-87e6-9074dfc60f95 port:49411, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=bd431bd9-cd73-4e6f-8552-56456a46a329,javaHome=/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6151-4009735703/tmp.ekp7IWsX2Q/daemon,pid=12405,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6151-4009735703/tmp.vgSrvbMALf/keystore,-Djavax.net.ssl.trustStorePassword=LYTZOWBNTZQVE6LX,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-14T06:17:02.547+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-14T06:17:02.550+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-14T06:17:02.551+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-14T06:17:02.553+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-14T06:17:02.556+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-14T06:17:02.558+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-14T06:17:02.559+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-14T06:17:02.560+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-14T06:17:02.570+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-14T06:17:02.575+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-14T06:17:02.576+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
