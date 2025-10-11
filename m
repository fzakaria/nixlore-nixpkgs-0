From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shattered-pixel-dungeon: 3.1.1 -> 3.2.2
Date: Sat, 11 Oct 2025 11:11:46 +0000
Message-ID: <439667.c3393212656@nixpkgs.nixlore.dev>
In-Reply-To: <439667@nixpkgs.nixlore.dev>
References: <439667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439667#issuecomment-3393212656
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439667`
Commit: [`d3256e3e9c761e48fb9fd2240ed95e32ace7bd42`](https://github.com/NixOS/nixpkgs/commit/d3256e3e9c761e48fb9fd2240ed95e32ace7bd42) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3256e3e9c761e48fb9fd2240ed95e32ace7bd42..pull/439667/head))
Merge: [`0146206a182d2fe174b4375cefe977f385e92c12`](https://github.com/NixOS/nixpkgs/commit/0146206a182d2fe174b4375cefe977f385e92c12)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18428548891

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shattered-pixel-dungeon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shattered-pixel-dungeon

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- shattered-pixel-dungeon

---

Error logs: `x86_64-darwin`

shattered-pixel-dungeon
<pre>2025-10-11T11:11:22.411+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=d5468a2b-6b04-4096-a5b8-044fb79f1eea,javaHome=/nix/store/gfnvnk6mqvihkh81ajnbv6w43m9ss3ki-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15348-3675739977/tmp.XsHiirs5Ef/daemon,pid=16759,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15348-3675739977/tmp.reoSP4VkdD/keystore,-Djavax.net.ssl.trustStorePassword=XHNOEWKBBESEI22L,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-11T11:11:22.414+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [ce651f94-70ed-4c18-947b-d5dcc18bef6f port:49228, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=d5468a2b-6b04-4096-a5b8-044fb79f1eea,javaHome=/nix/store/gfnvnk6mqvihkh81ajnbv6w43m9ss3ki-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15348-3675739977/tmp.XsHiirs5Ef/daemon,pid=16759,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15348-3675739977/tmp.reoSP4VkdD/keystore,-Djavax.net.ssl.trustStorePassword=XHNOEWKBBESEI22L,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-11T11:11:22.426+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-11T11:11:22.432+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-11T11:11:22.434+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-11T11:11:22.439+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-11T11:11:22.441+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-11T11:11:22.444+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-11T11:11:22.449+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-10-11T11:11:22.450+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-10-11T11:11:22.478+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-10-11T11:11:22.480+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-10-11T11:11:22.481+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- shattered-pixel-dungeon

---

Error logs: `aarch64-darwin`

shattered-pixel-dungeon
<pre>2025-10-11T11:09:19.272+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=ba5b4514-4a91-4482-8556-4925e8795250,javaHome=/nix/store/2shlkyladcpv8s5hrs99c7v71bwb5r43-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4933-3511961109/tmp.DzHoJClSAH/daemon,pid=5833,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4933-3511961109/tmp.vx77FQe2fI/keystore,-Djavax.net.ssl.trustStorePassword=SVV7GTJQQWPNFQLH,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-11T11:09:19.272+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [b0ded5de-3310-4530-8079-5b5ee4c33a57 port:49223, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=ba5b4514-4a91-4482-8556-4925e8795250,javaHome=/nix/store/2shlkyladcpv8s5hrs99c7v71bwb5r43-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4933-3511961109/tmp.DzHoJClSAH/daemon,pid=5833,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4933-3511961109/tmp.vx77FQe2fI/keystore,-Djavax.net.ssl.trustStorePassword=SVV7GTJQQWPNFQLH,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-10-11T11:09:19.278+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-11T11:09:19.280+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-11T11:09:19.281+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-11T11:09:19.282+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-11T11:09:19.283+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-11T11:09:19.284+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-11T11:09:19.284+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-10-11T11:09:19.285+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-10-11T11:09:19.290+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-10-11T11:09:19.293+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-10-11T11:09:19.293+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
