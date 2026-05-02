From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit_5: init at 5.14.4
Date: Sat, 02 May 2026 11:44:21 +0000
Message-ID: <496402.c4363709168@nixpkgs.nixlore.dev>
In-Reply-To: <496402@nixpkgs.nixlore.dev>
References: <496402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496402#issuecomment-4363709168
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496402`
Commit: [`16d39e1d913ae8b6b47b90dc95cc1a19a86157f1`](https://github.com/NixOS/nixpkgs/commit/16d39e1d913ae8b6b47b90dc95cc1a19a86157f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16d39e1d913ae8b6b47b90dc95cc1a19a86157f1..pull/496402/head))
Merge: [`f56d08746e45acdf62f69f5128cb85d828bac8f8`](https://github.com/NixOS/nixpkgs/commit/f56d08746e45acdf62f69f5128cb85d828bac8f8)

Logs: https://github.com/airone01/nixpkgs-review-gha/actions/runs/25250973911

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- junit_5

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- junit_5

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- junit_5

---

Error logs: `x86_64-darwin`

junit_5
<pre>2026-05-02T11:43:06.025+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=166cdd16-8540-4796-8f58-13c97ed9f482,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-75383-804943867/tmp.x54IZSDWj3/daemon,pid=87935,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx1g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-75383-804943867/tmp.XKv1J2Y1SG/keystore,-Djavax.net.ssl.trustStorePassword=FXE3VEC3FPPXSFCP,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-02T11:43:06.027+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [3a53bdaf-0258-4e88-8c39-c9458a84090c port:49816, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=166cdd16-8540-4796-8f58-13c97ed9f482,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-75383-804943867/tmp.x54IZSDWj3/daemon,pid=87935,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx1g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-75383-804943867/tmp.XKv1J2Y1SG/keystore,-Djavax.net.ssl.trustStorePassword=FXE3VEC3FPPXSFCP,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-02T11:43:06.037+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-02T11:43:06.043+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-02T11:43:06.044+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-02T11:43:06.049+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-02T11:43:06.051+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-02T11:43:06.056+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-02T11:43:06.060+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-02T11:43:06.062+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-02T11:43:06.085+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-02T11:43:06.087+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-02T11:43:06.089+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- junit_5

---

Error logs: `aarch64-darwin`

junit_5
<pre>2026-05-02T11:40:40.908+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=0fbedf84-88cb-40bd-b5cf-7121b612262f,javaHome=/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-86895-3707999644/tmp.LTW8hXhBCw/daemon,pid=97400,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx1g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-86895-3707999644/tmp.ScG0l9FXhX/keystore,-Djavax.net.ssl.trustStorePassword=OVNO5L2FEOT4K6VK,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-02T11:40:40.909+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [bc725bd3-f99f-4a0d-8046-e246b79fab90 port:49815, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=0fbedf84-88cb-40bd-b5cf-7121b612262f,javaHome=/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-86895-3707999644/tmp.LTW8hXhBCw/daemon,pid=97400,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx1g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-86895-3707999644/tmp.ScG0l9FXhX/keystore,-Djavax.net.ssl.trustStorePassword=OVNO5L2FEOT4K6VK,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-02T11:40:40.914+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-02T11:40:40.916+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-02T11:40:40.917+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-02T11:40:40.918+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-02T11:40:40.919+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-02T11:40:40.920+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-02T11:40:40.921+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-02T11:40:40.921+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-02T11:40:40.928+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-02T11:40:40.932+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-02T11:40:40.932+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
