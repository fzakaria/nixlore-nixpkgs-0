From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.5.3
Date: Thu, 25 Dec 2025 04:25:21 +0000
Message-ID: <474002.c3690849680@nixpkgs.nixlore.dev>
In-Reply-To: <474002@nixpkgs.nixlore.dev>
References: <474002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474002#issuecomment-3690849680
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474002`
Commit: [`0703144d81443305b7460cf86b8ebf45999c0a96`](https://github.com/NixOS/nixpkgs/commit/0703144d81443305b7460cf86b8ebf45999c0a96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0703144d81443305b7460cf86b8ebf45999c0a96..pull/474002/head))
Merge: [`961ab594b8708ad1ad8dc1671fa97d616d4d4123`](https://github.com/NixOS/nixpkgs/commit/961ab594b8708ad1ad8dc1671fa97d616d4d4123)

Logs: https://github.com/ryota2357/nixpkgs-review-gha/actions/runs/20498801844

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
<pre>2025-12-25T04:24:49.461+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=95b905d1-1659-4100-89a2-59022f2bd296,javaHome=/nix/store/25gbwcm1zi41sqd02jrrbzh6zbysw10m-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-16469-1909568217/tmp.jzERlwgZJO/daemon,pid=20360,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-16469-1909568217/tmp.8lWUppRt1C/keystore,-Djavax.net.ssl.trustStorePassword=QPRMVGIVSNOLSM2Y,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-25T04:24:49.466+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [66040d3b-b5e6-4779-b8de-1a11ddf852a2 port:49266, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=95b905d1-1659-4100-89a2-59022f2bd296,javaHome=/nix/store/25gbwcm1zi41sqd02jrrbzh6zbysw10m-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-16469-1909568217/tmp.jzERlwgZJO/daemon,pid=20360,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-16469-1909568217/tmp.8lWUppRt1C/keystore,-Djavax.net.ssl.trustStorePassword=QPRMVGIVSNOLSM2Y,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-25T04:24:49.483+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-25T04:24:49.496+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-25T04:24:49.503+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-25T04:24:49.509+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-25T04:24:49.511+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-25T04:24:49.519+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-25T04:24:49.545+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-12-25T04:24:49.553+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-12-25T04:24:49.598+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-12-25T04:24:49.607+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-12-25T04:24:49.609+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to generate a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pkl-lsp

---

Error logs: `aarch64-darwin`

pkl-lsp
<pre>2025-12-25T04:20:04.235+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=e9fad6ae-2083-4030-aa3f-6e4529114dea,javaHome=/nix/store/l4b6n5yhxcs3ys5s7kia7ch23dp8zyzq-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15058-3960434135/tmp.eqqvAajyII/daemon,pid=17712,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15058-3960434135/tmp.yog3L4npxY/keystore,-Djavax.net.ssl.trustStorePassword=V3KC7IVOV7QGF6DV,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-25T04:20:04.235+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [82c84d1e-698a-4bf5-824b-5da3bb7b364e port:49265, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=e9fad6ae-2083-4030-aa3f-6e4529114dea,javaHome=/nix/store/l4b6n5yhxcs3ys5s7kia7ch23dp8zyzq-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15058-3960434135/tmp.eqqvAajyII/daemon,pid=17712,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15058-3960434135/tmp.yog3L4npxY/keystore,-Djavax.net.ssl.trustStorePassword=V3KC7IVOV7QGF6DV,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-25T04:20:04.239+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-25T04:20:04.241+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-25T04:20:04.241+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-25T04:20:04.242+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-25T04:20:04.243+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-25T04:20:04.244+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-25T04:20:04.244+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-12-25T04:20:04.245+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-12-25T04:20:04.251+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-12-25T04:20:04.256+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-12-25T04:20:04.257+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to generate a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>
