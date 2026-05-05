From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit_5: init at 5.14.4
Date: Tue, 05 May 2026 15:03:05 +0000
Message-ID: <496402.c4380517019@nixpkgs.nixlore.dev>
In-Reply-To: <496402@nixpkgs.nixlore.dev>
References: <496402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496402#issuecomment-4380517019
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496402`
Commit: [`137b2ea7443cadc44df265919a7f306eecc6b4f2`](https://github.com/NixOS/nixpkgs/commit/137b2ea7443cadc44df265919a7f306eecc6b4f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/137b2ea7443cadc44df265919a7f306eecc6b4f2..pull/496402/head))
Merge: [`2f974fed4e57922e98009ac197c77f1c192990c7`](https://github.com/NixOS/nixpkgs/commit/2f974fed4e57922e98009ac197c77f1c192990c7)

Logs: https://github.com/airone01/nixpkgs-review-gha/actions/runs/25383763772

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
<pre>2026-05-05T15:02:18.568+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=38f35430-e30f-4083-b1be-7bae8f21f760,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5347-3535517481/tmp.b7ZFHalh1F/daemon,pid=20091,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5347-3535517481/tmp.QsQIn8atQ2/keystore,-Djavax.net.ssl.trustStorePassword=WLGSUR7CTPGMDZRW,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-05T15:02:18.571+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [d31f006f-e0bc-459e-88ad-127cac00a095 port:49797, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=38f35430-e30f-4083-b1be-7bae8f21f760,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5347-3535517481/tmp.b7ZFHalh1F/daemon,pid=20091,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5347-3535517481/tmp.QsQIn8atQ2/keystore,-Djavax.net.ssl.trustStorePassword=WLGSUR7CTPGMDZRW,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-05T15:02:18.590+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-05T15:02:18.604+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-05T15:02:18.608+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-05T15:02:18.622+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-05T15:02:18.626+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-05T15:02:18.634+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-05T15:02:18.640+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-05T15:02:18.643+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-05T15:02:18.677+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-05T15:02:18.681+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-05T15:02:18.684+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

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
<pre>2026-05-05T14:57:47.458+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=75e873e5-81a1-4313-a5f3-688001d8a653,javaHome=/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15446-1610502148/tmp.XmGa0Bfng6/daemon,pid=27205,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15446-1610502148/tmp.5fs6c2OkBu/keystore,-Djavax.net.ssl.trustStorePassword=C5W2I2CBERUDNEWW,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-05T14:57:47.459+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [3f03dd98-f6bb-4f6b-9a8a-b72ff653253a port:49798, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=75e873e5-81a1-4313-a5f3-688001d8a653,javaHome=/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-15446-1610502148/tmp.XmGa0Bfng6/daemon,pid=27205,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-15446-1610502148/tmp.5fs6c2OkBu/keystore,-Djavax.net.ssl.trustStorePassword=C5W2I2CBERUDNEWW,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-05T14:57:47.465+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-05T14:57:47.467+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-05T14:57:47.468+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-05T14:57:47.470+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-05T14:57:47.470+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-05T14:57:47.472+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-05T14:57:47.473+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-05T14:57:47.474+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-05T14:57:47.481+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-05T14:57:47.483+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-05T14:57:47.483+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
