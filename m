From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Fri, 06 Mar 2026 11:53:47 +0000
Message-ID: <497181.c4011307082@nixpkgs.nixlore.dev>
In-Reply-To: <497181@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#issuecomment-4011307082
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497181`
Commit: [`9be44fffd5cb08ccf7d07e57fff63901bf3d08f2`](https://github.com/NixOS/nixpkgs/commit/9be44fffd5cb08ccf7d07e57fff63901bf3d08f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9be44fffd5cb08ccf7d07e57fff63901bf3d08f2..pull/497181/head))
Merge: [`d8ac09bc11f59cf950fe2df2f90052c074f7568c`](https://github.com/NixOS/nixpkgs/commit/d8ac09bc11f59cf950fe2df2f90052c074f7568c)

Logs: https://github.com/matdibu/nixpkgs-review-gha/actions/runs/22762073633

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkl-lsp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pkl-lsp

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pkl-lsp

---

Error logs: `x86_64-darwin`

pkl-lsp
<pre>2026-03-06T11:53:15.886+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=3b262740-941e-4ebd-9267-c0fa9e86d627,javaHome=/nix/store/3vbniykr27j32shqa83dc1wjk8dha83d-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-9013-1712619089/tmp.SanC7mpb2s/daemon,pid=12370,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-9013-1712619089/tmp.EkcbGxnU4w/keystore,-Djavax.net.ssl.trustStorePassword=RDP3ERDS2TWNDTQ5,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-06T11:53:15.888+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [dd450b42-e192-4de6-976a-2dae1365385d port:49243, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=3b262740-941e-4ebd-9267-c0fa9e86d627,javaHome=/nix/store/3vbniykr27j32shqa83dc1wjk8dha83d-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-9013-1712619089/tmp.SanC7mpb2s/daemon,pid=12370,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-9013-1712619089/tmp.EkcbGxnU4w/keystore,-Djavax.net.ssl.trustStorePassword=RDP3ERDS2TWNDTQ5,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-06T11:53:15.908+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-06T11:53:15.921+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-06T11:53:15.937+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-06T11:53:15.944+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-06T11:53:15.949+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-06T11:53:15.982+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-06T11:53:15.984+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-06T11:53:15.987+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-06T11:53:16.030+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-06T11:53:16.033+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-06T11:53:16.034+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pkl-lsp

---

Error logs: `aarch64-darwin`

pkl-lsp
<pre>2026-03-06T11:51:09.488+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=a680cf87-eacf-4126-94e0-b215e6f724e0,javaHome=/nix/store/g2m73l2987sld7zzv8hshadghp2y2k84-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-17429-497179314/tmp.Swyc4vbhDM/daemon,pid=20036,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-17429-497179314/tmp.nJd9lR6gu3/keystore,-Djavax.net.ssl.trustStorePassword=LEAIREURLNKWJEKA,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-06T11:51:09.489+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [985199fe-9292-4ccf-9e78-79a560ff7d48 port:49242, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=a680cf87-eacf-4126-94e0-b215e6f724e0,javaHome=/nix/store/g2m73l2987sld7zzv8hshadghp2y2k84-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-17429-497179314/tmp.Swyc4vbhDM/daemon,pid=20036,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-17429-497179314/tmp.nJd9lR6gu3/keystore,-Djavax.net.ssl.trustStorePassword=LEAIREURLNKWJEKA,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-06T11:51:09.495+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-06T11:51:09.498+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-06T11:51:09.499+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-06T11:51:09.501+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-06T11:51:09.502+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-06T11:51:09.508+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-06T11:51:09.512+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-06T11:51:09.514+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-06T11:51:09.529+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-06T11:51:09.537+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-06T11:51:09.539+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>
