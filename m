From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freerouting: 2.1.0 -> 2.2.1
Date: Thu, 30 Apr 2026 06:27:43 +0000
Message-ID: <514956.c4350169702@nixpkgs.nixlore.dev>
In-Reply-To: <514956@nixpkgs.nixlore.dev>
References: <514956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514956#issuecomment-4350169702
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514956`
Commit: [`a082ced3f15015908e1b117079c316e5df0508a1`](https://github.com/NixOS/nixpkgs/commit/a082ced3f15015908e1b117079c316e5df0508a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a082ced3f15015908e1b117079c316e5df0508a1..pull/514956/head))
Merge: [`78d6a7d0c4f0eee46723d9d9bc355eab84df6e7c`](https://github.com/NixOS/nixpkgs/commit/78d6a7d0c4f0eee46723d9d9bc355eab84df6e7c)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/25150502184

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514956-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/xq9ffvr8pj19g1h0n3p5wk2hl24i41ng-freerouting-2.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514956-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/6r53ishk49igdka5kn7hc65pxcxzyy9m-freerouting-2.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freerouting

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freerouting

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- freerouting

---

Error logs: `x86_64-darwin`

freerouting
<pre>2026-04-30T06:27:09.300+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=33830604-2398-4b82-836a-3d19994fc60d,javaHome=/nix/store/q2wi2mcjplmx466p6vvh42126yq7304v-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6099-393313550/tmp.jH3LXRtFtL/daemon,pid=18423,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,--enable-native-access=ALL-UNNAMED,-Xmx2g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6099-393313550/tmp.ZyiheM0sHN/keystore,-Djavax.net.ssl.trustStorePassword=4A634JCUPZOCPEA3,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-30T06:27:09.305+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [7997db75-8946-4c34-99ab-0cc8db786358 port:49629, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=33830604-2398-4b82-836a-3d19994fc60d,javaHome=/nix/store/q2wi2mcjplmx466p6vvh42126yq7304v-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-6099-393313550/tmp.jH3LXRtFtL/daemon,pid=18423,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,--enable-native-access=ALL-UNNAMED,-Xmx2g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-6099-393313550/tmp.ZyiheM0sHN/keystore,-Djavax.net.ssl.trustStorePassword=4A634JCUPZOCPEA3,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-30T06:27:09.316+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-30T06:27:09.328+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-30T06:27:09.337+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-30T06:27:09.342+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-30T06:27:09.344+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-30T06:27:09.348+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-30T06:27:09.363+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-04-30T06:27:09.366+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-04-30T06:27:09.400+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-04-30T06:27:09.406+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-04-30T06:27:09.408+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- freerouting

---

Error logs: `aarch64-darwin`

freerouting
<pre>2026-04-30T06:23:44.053+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=fa6aec35-f69f-4179-bb42-db833ff2861e,javaHome=/nix/store/dswnyh8p966zx432y7kqby2v7i0pahqc-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-16335-2853633299/tmp.nhxlujkrju/daemon,pid=27123,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,--enable-native-access=ALL-UNNAMED,-Xmx2g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-16335-2853633299/tmp.hm79Qnnv28/keystore,-Djavax.net.ssl.trustStorePassword=QDBAHIWBEHYJSOQA,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-30T06:23:44.054+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [e139acb4-445e-4433-8fba-667a0ebe9a0e port:49635, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=fa6aec35-f69f-4179-bb42-db833ff2861e,javaHome=/nix/store/dswnyh8p966zx432y7kqby2v7i0pahqc-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-16335-2853633299/tmp.nhxlujkrju/daemon,pid=27123,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,--enable-native-access=ALL-UNNAMED,-Xmx2g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-16335-2853633299/tmp.hm79Qnnv28/keystore,-Djavax.net.ssl.trustStorePassword=QDBAHIWBEHYJSOQA,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-30T06:23:44.058+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-30T06:23:44.059+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-30T06:23:44.060+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-30T06:23:44.061+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-30T06:23:44.061+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-30T06:23:44.062+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-30T06:23:44.062+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-04-30T06:23:44.063+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-04-30T06:23:44.071+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-04-30T06:23:44.071+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-04-30T06:23:44.072+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
