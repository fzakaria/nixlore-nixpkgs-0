From: "vicgeentor" <vicgeentor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stirling-pdf: 1.5.0 -> 2.4.5; stirling-pdf-desktop: init at 2.4.5
Date: Fri, 30 Jan 2026 09:16:09 +0000
Message-ID: <480680.c3822681134@nixpkgs.nixlore.dev>
In-Reply-To: <480680@nixpkgs.nixlore.dev>
References: <480680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480680#issuecomment-3822681134
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480680`
Commit: [`e830ccd546303cbb155d4af197ef1790d151a7fd`](https://github.com/NixOS/nixpkgs/commit/e830ccd546303cbb155d4af197ef1790d151a7fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e830ccd546303cbb155d4af197ef1790d151a7fd..pull/480680/head))
Merge: [`1d731076bec7d4e0ed0b29de4585ff7b1d261ffc`](https://github.com/NixOS/nixpkgs/commit/1d731076bec7d4e0ed0b29de4585ff7b1d261ffc)

Logs: https://github.com/vicgeentor/nixpkgs-review-gha/actions/runs/21510117097

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- stirling-pdf
- stirling-pdf-desktop

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- stirling-pdf
- stirling-pdf-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- stirling-pdf
- stirling-pdf-desktop

---

Error logs: `x86_64-darwin`

stirling-pdf
<pre>2026-01-30T09:10:39.998+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=83819183-28e6-4a9c-9485-bbca10877ce4,javaHome=/nix/store/lc2gv2jh0pjy3xvrz4rcbssr1mas167y-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6216-371058916/tmp.v70Z2k6OLo/daemon,pid=26744,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6216-371058916/tmp.J99nqz7yWT/keystore,-Djavax.net.ssl.trustStorePassword=SH6DYC3PBGCJFBW6,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-30T09:10:40.003+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [ef620134-c8e7-44b3-9e08-7cc775ccd000 port:49797, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=83819183-28e6-4a9c-9485-bbca10877ce4,javaHome=/nix/store/lc2gv2jh0pjy3xvrz4rcbssr1mas167y-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6216-371058916/tmp.v70Z2k6OLo/daemon,pid=26744,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6216-371058916/tmp.J99nqz7yWT/keystore,-Djavax.net.ssl.trustStorePassword=SH6DYC3PBGCJFBW6,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-30T09:10:40.029+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-30T09:10:40.043+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-30T09:10:40.048+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-30T09:10:40.058+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-30T09:10:40.069+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-30T09:10:40.079+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-30T09:10:40.081+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-30T09:10:40.085+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-30T09:10:40.299+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-30T09:10:40.318+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-30T09:10:40.322+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

stirling-pdf-desktop
<pre>2026-01-30T09:12:39.892+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=654466d3-20ef-4cb9-9d1c-d05e53927897,javaHome=/nix/store/lc2gv2jh0pjy3xvrz4rcbssr1mas167y-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6216-371058917/tmp.Eegjj13CIC/daemon,pid=29067,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6216-371058917/tmp.QnMaMh3oM4/keystore,-Djavax.net.ssl.trustStorePassword=KN4LM6QKHUIAYWGH,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-30T09:12:39.895+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [8400ece1-2f37-408f-900d-47fb893497ab port:49801, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=654466d3-20ef-4cb9-9d1c-d05e53927897,javaHome=/nix/store/lc2gv2jh0pjy3xvrz4rcbssr1mas167y-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6216-371058917/tmp.Eegjj13CIC/daemon,pid=29067,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6216-371058917/tmp.QnMaMh3oM4/keystore,-Djavax.net.ssl.trustStorePassword=KN4LM6QKHUIAYWGH,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-30T09:12:39.923+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-30T09:12:39.937+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-30T09:12:39.939+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-30T09:12:39.944+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-30T09:12:39.946+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-30T09:12:39.955+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-30T09:12:39.956+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-30T09:12:39.957+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-30T09:12:40.010+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-30T09:12:40.014+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-30T09:12:40.016+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- stirling-pdf
- stirling-pdf-desktop

---

Error logs: `aarch64-darwin`

stirling-pdf
<pre>2026-01-30T09:08:37.139+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=32ccfde7-cdfa-4326-9df9-b49e53a9afa3,javaHome=/nix/store/cnk79a166lrma21cdkh392b9q8irsh7r-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4113-2875615307/tmp.UPBA43IiE3/daemon,pid=23622,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4113-2875615307/tmp.oIZXsPwLx6/keystore,-Djavax.net.ssl.trustStorePassword=QFMXXH63UWPXQYV3,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-30T09:08:37.140+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [0c9cd7a9-aa11-4d3b-8f6a-1cee511b1aa7 port:49794, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=32ccfde7-cdfa-4326-9df9-b49e53a9afa3,javaHome=/nix/store/cnk79a166lrma21cdkh392b9q8irsh7r-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4113-2875615307/tmp.UPBA43IiE3/daemon,pid=23622,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4113-2875615307/tmp.oIZXsPwLx6/keystore,-Djavax.net.ssl.trustStorePassword=QFMXXH63UWPXQYV3,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-30T09:08:37.150+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-30T09:08:37.153+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-30T09:08:37.153+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-30T09:08:37.157+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-30T09:08:37.158+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-30T09:08:37.161+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-30T09:08:37.163+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-30T09:08:37.164+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-30T09:08:37.179+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-30T09:08:37.180+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-30T09:08:37.181+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

stirling-pdf-desktop
<pre>2026-01-30T09:09:13.826+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=1efb73f7-7157-4ef1-8c6e-0723b1ae5182,javaHome=/nix/store/cnk79a166lrma21cdkh392b9q8irsh7r-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4113-2875615308/tmp.0KtNUVWGnh/daemon,pid=24867,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4113-2875615308/tmp.3zyStLSreu/keystore,-Djavax.net.ssl.trustStorePassword=BUIOXXSYSASZP3NS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-30T09:09:13.827+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [d7ad59ef-c33b-4058-b533-694f0d8e0737 port:49797, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=1efb73f7-7157-4ef1-8c6e-0723b1ae5182,javaHome=/nix/store/cnk79a166lrma21cdkh392b9q8irsh7r-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4113-2875615308/tmp.0KtNUVWGnh/daemon,pid=24867,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4113-2875615308/tmp.3zyStLSreu/keystore,-Djavax.net.ssl.trustStorePassword=BUIOXXSYSASZP3NS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-30T09:09:13.833+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-30T09:09:13.837+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-30T09:09:13.838+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-30T09:09:13.840+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-30T09:09:13.840+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-30T09:09:13.842+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-30T09:09:13.842+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-30T09:09:13.843+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-30T09:09:13.852+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-30T09:09:13.854+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-30T09:09:13.855+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
