From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umple: init at 1.37.0
Date: Wed, 15 Apr 2026 20:15:41 +0000
Message-ID: <484566.c4255159757@nixpkgs.nixlore.dev>
In-Reply-To: <484566@nixpkgs.nixlore.dev>
References: <484566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484566#issuecomment-4255159757
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484566`
Commit: [`9fd4e95ea84236f06c88938fa486cd1ec3672f6a`](https://github.com/NixOS/nixpkgs/commit/9fd4e95ea84236f06c88938fa486cd1ec3672f6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fd4e95ea84236f06c88938fa486cd1ec3672f6a..pull/484566/head))
Merge: [`32c3983ff4420f6b8f20162721bf0ef1737a76fb`](https://github.com/NixOS/nixpkgs/commit/32c3983ff4420f6b8f20162721bf0ef1737a76fb)

Logs: https://github.com/MysteryBlokHed/nixpkgs-review-gha/actions/runs/24475720534

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- umple

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- umple

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- umple

---

Error logs: `x86_64-darwin`

umple
<pre>2026-04-15T20:14:58.731+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=6f34b17f-3943-4617-be80-6eb963e06f61,javaHome=/nix/store/rd9lrhvl2qfp7z9c85xj2k0ak2f5q7d0-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6505-2247358580/tmp.5ld1aFUcVs/daemon,pid=12784,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6505-2247358580/tmp.gTEac8nB06/keystore,-Djavax.net.ssl.trustStorePassword=P6FDEYEWMJ3T3WT6,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-15T20:14:58.733+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [835da3a1-d455-4b8f-a0a4-1dec7bc21f9c port:49316, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=6f34b17f-3943-4617-be80-6eb963e06f61,javaHome=/nix/store/rd9lrhvl2qfp7z9c85xj2k0ak2f5q7d0-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6505-2247358580/tmp.5ld1aFUcVs/daemon,pid=12784,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6505-2247358580/tmp.gTEac8nB06/keystore,-Djavax.net.ssl.trustStorePassword=P6FDEYEWMJ3T3WT6,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-15T20:14:58.765+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-15T20:14:58.775+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-15T20:14:58.777+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-15T20:14:58.783+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-15T20:14:58.788+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-15T20:14:58.795+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-15T20:14:58.802+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-04-15T20:14:58.804+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-04-15T20:14:58.856+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-04-15T20:14:58.860+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-04-15T20:14:58.862+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- umple

---

Error logs: `aarch64-darwin`

umple
<pre>2026-04-15T20:11:29.708+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=08a22d3a-1f93-4679-9c53-128229d44f1c,javaHome=/nix/store/z6sy07psaxfanyd700hxsmig3zn0wxpx-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-8331-2296404221/tmp.hnbMxbVpCc/daemon,pid=12811,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-8331-2296404221/tmp.eFQh9w0NKB/keystore,-Djavax.net.ssl.trustStorePassword=NHYWQA5YIG6DE5L4,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-15T20:11:29.709+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [5da211fc-eb5e-4665-aaeb-cb8e9e237c2a port:49313, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=08a22d3a-1f93-4679-9c53-128229d44f1c,javaHome=/nix/store/z6sy07psaxfanyd700hxsmig3zn0wxpx-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-8331-2296404221/tmp.hnbMxbVpCc/daemon,pid=12811,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-8331-2296404221/tmp.eFQh9w0NKB/keystore,-Djavax.net.ssl.trustStorePassword=NHYWQA5YIG6DE5L4,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-15T20:11:29.728+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-15T20:11:29.739+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-15T20:11:29.741+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-15T20:11:29.744+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-15T20:11:29.745+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-15T20:11:29.748+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-15T20:11:29.754+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-04-15T20:11:29.757+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-04-15T20:11:29.775+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-04-15T20:11:29.777+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-04-15T20:11:29.777+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
