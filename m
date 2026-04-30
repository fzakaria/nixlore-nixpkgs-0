From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umple: init at 1.37.0
Date: Thu, 30 Apr 2026 19:59:46 +0000
Message-ID: <484566.c4355743031@nixpkgs.nixlore.dev>
In-Reply-To: <484566@nixpkgs.nixlore.dev>
References: <484566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484566#issuecomment-4355743031
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484566`
Commit: [`73b91a36f25d097b900a152127f3c6d75798f43e`](https://github.com/NixOS/nixpkgs/commit/73b91a36f25d097b900a152127f3c6d75798f43e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73b91a36f25d097b900a152127f3c6d75798f43e..pull/484566/head))
Merge: [`6e44ca078f283914ed20f83a522dad6e63621542`](https://github.com/NixOS/nixpkgs/commit/6e44ca078f283914ed20f83a522dad6e63621542)

Logs: https://github.com/MysteryBlokHed/nixpkgs-review-gha/actions/runs/25186156529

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
<pre>2026-04-30T19:59:08.088+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=4dde1b98-a4b4-45d6-9534-e2b85930cce1,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-22865-891224451/tmp.IllDDV3YQ3/daemon,pid=28181,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-22865-891224451/tmp.OHieIx0bLF/keystore,-Djavax.net.ssl.trustStorePassword=ZYC36HICS4UXTE3O,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-30T19:59:08.092+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [8e047e16-0f29-49d0-b75d-c0ed40cf6d14 port:49327, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=4dde1b98-a4b4-45d6-9534-e2b85930cce1,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-22865-891224451/tmp.IllDDV3YQ3/daemon,pid=28181,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-22865-891224451/tmp.OHieIx0bLF/keystore,-Djavax.net.ssl.trustStorePassword=ZYC36HICS4UXTE3O,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-30T19:59:08.109+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-30T19:59:08.120+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-30T19:59:08.121+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-30T19:59:08.129+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-30T19:59:08.133+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-30T19:59:08.141+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-30T19:59:08.142+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-04-30T19:59:08.147+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-04-30T19:59:08.199+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-04-30T19:59:08.203+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-04-30T19:59:08.206+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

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
<pre>2026-04-30T19:58:41.303+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=f04905a1-95c1-4339-a0a7-a691a7f4f200,javaHome=/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-31993-3045049681/tmp.DcTi5tPPs1/daemon,pid=36661,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-31993-3045049681/tmp.iowK0MEOQb/keystore,-Djavax.net.ssl.trustStorePassword=JLVMUEFQBE52NVOM,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-30T19:58:41.305+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [ef2370ea-4137-4faf-bb2e-11a20ba031f4 port:49323, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=f04905a1-95c1-4339-a0a7-a691a7f4f200,javaHome=/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-31993-3045049681/tmp.DcTi5tPPs1/daemon,pid=36661,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-31993-3045049681/tmp.iowK0MEOQb/keystore,-Djavax.net.ssl.trustStorePassword=JLVMUEFQBE52NVOM,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-30T19:58:41.326+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-30T19:58:41.330+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-30T19:58:41.331+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-30T19:58:41.338+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-30T19:58:41.339+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-30T19:58:41.346+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-30T19:58:41.347+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-04-30T19:58:41.351+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-04-30T19:58:41.375+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-04-30T19:58:41.380+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-04-30T19:58:41.380+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
