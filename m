From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stirling-pdf: 2.4.5 -> 2.6.0; nixos/stirling-pdf: add timhae as maintainer
Date: Sun, 08 Mar 2026 20:33:27 +0000
Message-ID: <496929.c4019964166@nixpkgs.nixlore.dev>
In-Reply-To: <496929@nixpkgs.nixlore.dev>
References: <496929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496929#issuecomment-4019964166
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496929`
Commit: [`c26a892ada69d2c05b0405a7de911ac629da968d`](https://github.com/NixOS/nixpkgs/commit/c26a892ada69d2c05b0405a7de911ac629da968d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c26a892ada69d2c05b0405a7de911ac629da968d..pull/496929/head))
Merge: [`8c757b637b658d4fd25fa7190564cfd8210328b1`](https://github.com/NixOS/nixpkgs/commit/8c757b637b658d4fd25fa7190564cfd8210328b1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22828955106

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- stirling-pdf
- stirling-pdf-desktop

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- stirling-pdf
- stirling-pdf-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- stirling-pdf
- stirling-pdf-desktop

---

Error logs: `aarch64-darwin`

stirling-pdf
<pre>2026-03-08T20:24:54.088+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=cdf6e327-d369-4e5f-bf28-d5ab36e4c3fa,javaHome=/nix/store/g2m73l2987sld7zzv8hshadghp2y2k84-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-12190-1299827144/tmp.IhbTr6DXLV/daemon,pid=35123,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-12190-1299827144/tmp.61eAQcHWYz/keystore,-Djavax.net.ssl.trustStorePassword=UOA2WHKNUKUMQEPW,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-08T20:24:54.088+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [65f1fe1f-220c-4c5c-b1d3-43d8efb92092 port:49926, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=cdf6e327-d369-4e5f-bf28-d5ab36e4c3fa,javaHome=/nix/store/g2m73l2987sld7zzv8hshadghp2y2k84-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-12190-1299827144/tmp.IhbTr6DXLV/daemon,pid=35123,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-12190-1299827144/tmp.61eAQcHWYz/keystore,-Djavax.net.ssl.trustStorePassword=UOA2WHKNUKUMQEPW,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-08T20:24:54.093+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-08T20:24:54.095+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-08T20:24:54.095+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-08T20:24:54.096+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-08T20:24:54.096+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-08T20:24:54.098+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-08T20:24:54.098+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-08T20:24:54.098+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-08T20:24:54.105+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-08T20:24:54.106+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-08T20:24:54.106+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

stirling-pdf-desktop
<pre>2026-03-08T20:25:31.081+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=0f1ab569-22a6-4a75-92d6-b72e1d86d560,javaHome=/nix/store/g2m73l2987sld7zzv8hshadghp2y2k84-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-12190-1299827145/tmp.Pk2HzzoALf/daemon,pid=36420,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-12190-1299827145/tmp.JajIISnc2J/keystore,-Djavax.net.ssl.trustStorePassword=RZY2UPGX5FO3V6YZ,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-08T20:25:31.081+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [c848222d-1bbc-477e-9b9a-31a3f2c5e3d7 port:49929, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=0f1ab569-22a6-4a75-92d6-b72e1d86d560,javaHome=/nix/store/g2m73l2987sld7zzv8hshadghp2y2k84-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-12190-1299827145/tmp.Pk2HzzoALf/daemon,pid=36420,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-12190-1299827145/tmp.JajIISnc2J/keystore,-Djavax.net.ssl.trustStorePassword=RZY2UPGX5FO3V6YZ,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-08T20:25:31.086+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-08T20:25:31.088+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-08T20:25:31.094+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-08T20:25:31.095+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-08T20:25:31.096+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-08T20:25:31.098+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-08T20:25:31.098+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-08T20:25:31.099+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-08T20:25:31.116+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-08T20:25:31.124+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-08T20:25:31.124+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
