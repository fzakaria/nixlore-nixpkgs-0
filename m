From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit_5: init at 5.14.4
Date: Sat, 02 May 2026 21:12:06 +0000
Message-ID: <496402.c4364731109@nixpkgs.nixlore.dev>
In-Reply-To: <496402@nixpkgs.nixlore.dev>
References: <496402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496402#issuecomment-4364731109
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496402`
Commit: [`97e2ea44106d937012978212aecaeebfa04be694`](https://github.com/NixOS/nixpkgs/commit/97e2ea44106d937012978212aecaeebfa04be694) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97e2ea44106d937012978212aecaeebfa04be694..pull/496402/head))
Merge: [`60da19824f073ad43a833751668742f869146e6c`](https://github.com/NixOS/nixpkgs/commit/60da19824f073ad43a833751668742f869146e6c)

Logs: https://github.com/airone01/nixpkgs-review-gha/actions/runs/25261798005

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
<pre>2026-05-02T21:11:35.161+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=d94278b2-5cab-4f0e-89f2-54e2d752c7e1,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-30205-4259466230/tmp.WjDQUSyRsf/daemon,pid=44151,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-30205-4259466230/tmp.tnOD1Em1M7/keystore,-Djavax.net.ssl.trustStorePassword=DTDXROS4TI6TK7IB,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-02T21:11:35.162+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [bbfe494b-e6f3-454a-b5ce-9ed56b3400cd port:49818, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=d94278b2-5cab-4f0e-89f2-54e2d752c7e1,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-30205-4259466230/tmp.WjDQUSyRsf/daemon,pid=44151,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-30205-4259466230/tmp.tnOD1Em1M7/keystore,-Djavax.net.ssl.trustStorePassword=DTDXROS4TI6TK7IB,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-02T21:11:35.177+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-02T21:11:35.185+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-02T21:11:35.188+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-02T21:11:35.192+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-02T21:11:35.197+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-02T21:11:35.206+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-02T21:11:35.207+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-02T21:11:35.210+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-02T21:11:35.237+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-02T21:11:35.239+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-02T21:11:35.240+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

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
<pre>2026-05-02T21:09:01.909+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=1fb8ecba-eee7-4169-a3df-74e03ada4fd8,javaHome=/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-8491-3430773972/tmp.uZEnj9dhHO/daemon,pid=18703,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-8491-3430773972/tmp.0GjxlMs4bs/keystore,-Djavax.net.ssl.trustStorePassword=2RTJ7EY4G3FASS4E,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-02T21:09:01.910+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [768e3553-7a52-43ae-926f-08ae345bdb1d port:49821, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=1fb8ecba-eee7-4169-a3df-74e03ada4fd8,javaHome=/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-8491-3430773972/tmp.uZEnj9dhHO/daemon,pid=18703,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-8491-3430773972/tmp.0GjxlMs4bs/keystore,-Djavax.net.ssl.trustStorePassword=2RTJ7EY4G3FASS4E,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-02T21:09:01.915+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-02T21:09:01.916+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-02T21:09:01.917+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-02T21:09:01.918+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-02T21:09:01.919+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-02T21:09:01.920+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-02T21:09:01.920+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-02T21:09:01.921+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-02T21:09:01.926+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-02T21:09:01.927+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-02T21:09:01.927+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
