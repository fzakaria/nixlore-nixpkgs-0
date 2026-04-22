From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.106 -> 6.4.128
Date: Wed, 22 Apr 2026 18:33:40 +0000
Message-ID: <512461.c4298989203@nixpkgs.nixlore.dev>
In-Reply-To: <512461@nixpkgs.nixlore.dev>
References: <512461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512461#issuecomment-4298989203
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512461`
Commit: [`0f954232f5734019a29f8c756574bfbceaa5842a`](https://github.com/NixOS/nixpkgs/commit/0f954232f5734019a29f8c756574bfbceaa5842a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f954232f5734019a29f8c756574bfbceaa5842a..pull/512461/head))
Merge: [`7224ed3e35e445197ba6cea1baf3db3cb6e5a458`](https://github.com/NixOS/nixpkgs/commit/7224ed3e35e445197ba6cea1baf3db3cb6e5a458)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/24791834320

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512461-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/83p7n65v2x52aanvxizmnc310ppgg5j1-metasploit-framework-6.4.128 \
  /nix/store/976pl8a0m1dr6pxqm6gdmliixsv0ph1j-msfpc-1.4.5 \
  /nix/store/zx0mj8brgva2wq8fj4r8wanyh0y6sn41-social-engineer-toolkit-8.0.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512461-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/d1gp60v5wx3r1fs3h6hnvz28j13mc0g2-metasploit-framework-6.4.128 \
  /nix/store/61whmmrwdjv3rh5s5w4p3dqwzv6lgd0z-msfpc-1.4.5 \
  /nix/store/hb8v14j5flhq3vhkf86c4mcsvb9vlpy9-social-engineer-toolkit-8.0.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512461-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/l9yr9afsgilgnx4j6jc0xzqnhp26a8gy-metasploit-framework-6.4.128 \
  /nix/store/mry0klim35hasgkd000p9hprpinj4f9w-msfpc-1.4.5 \
  /nix/store/kidsbv0mbc7xzwn3i675nlplhg3h8f7v-social-engineer-toolkit-8.0.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512461-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/zsin5dz8zkwwply1256w6ajwyd62lck3-metasploit-framework-6.4.128 \
  /nix/store/789sfnr8bi4r1m2fl8yxzpzy8x1p97f5-msfpc-1.4.5 \
  /nix/store/ixyjb92avg7cp117ggmd3lkxxbs2s4j2-social-engineer-toolkit-8.0.3
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- armitage

  :white_check_mark: 3 packages built:

- metasploit
- msfpc
- social-engineer-toolkit

---

Error logs: `x86_64-linux`

armitage
<pre>2026-04-22T17:13:57.655+0000 [INFO] [org.gradle.launcher.daemon.server.exec.LogToClient] The client will now receive all logging from the daemon (pid: 123). The daemon log file: /build/tmp.6EmF80l5DN/daemon/8.14.4/daemon-123.out.log
2026-04-22T17:13:57.657+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.RequestStopIfSingleUsedDaemon] Requesting daemon stop after processing Build{id=fa91877f-c73c-42ee-8ec1-cb03fa722ac4, currentDir=/build/source}
2026-04-22T17:13:57.658+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] Daemon will be stopped at the end of the build
2026-04-22T17:13:57.658+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] Stop as soon as idle requested. The daemon is busy
2026-04-22T17:13:57.658+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon stop has been requested. Sleeping until state changes.
2026-04-22T17:13:57.659+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.ExecuteBuild] The daemon has started executing the build.
2026-04-22T17:13:57.659+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.ExecuteBuild] Executing build with daemon context: DefaultDaemonContext[uid=aba82d6a-998b-45e9-857d-72d81f606a4d,javaHome=/nix/store/4h2wfqxikm3r0af0lx5fzfsyv3gl3s0r-openjdk-11.0.31+0/lib/openjdk,javaVersion=11,javaVendor=Oracle Corporation,daemonRegistryDir=/build/tmp.6EmF80l5DN/daemon,pid=123,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=US-ASCII,-Djavax.net.ssl.trustStore=/build/tmp.TuGr8MYjwB/keystore,-Djavax.net.ssl.trustStorePassword=37O3VTV45JLO6RPI,-Duser.country=US,-Duser.language=en,-Duser.variant]----- End of the daemon log -----

JVM crash log found: file:///build/source/hs_err_pid123.log

FAILURE: Build failed with an exception.

* What went wrong:
Gradle build daemon disappeared unexpectedly (it may have been killed or may have crashed)

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- armitage

  :white_check_mark: 3 packages built:

- metasploit
- msfpc
- social-engineer-toolkit

---

Error logs: `aarch64-linux`

armitage
<pre>2026-04-22T17:13:31.298+0000 [INFO] [org.gradle.launcher.daemon.server.exec.LogToClient] The client will now receive all logging from the daemon (pid: 123). The daemon log file: /build/tmp.teoLMVqOJG/daemon/8.14.4/daemon-123.out.log
2026-04-22T17:13:31.300+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.RequestStopIfSingleUsedDaemon] Requesting daemon stop after processing Build{id=b28cfcd3-aa40-41be-ac0b-4024abed8f23, currentDir=/build/source}
2026-04-22T17:13:31.300+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] Daemon will be stopped at the end of the build
2026-04-22T17:13:31.300+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] Stop as soon as idle requested. The daemon is busy
2026-04-22T17:13:31.301+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon stop has been requested. Sleeping until state changes.
2026-04-22T17:13:31.301+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.ExecuteBuild] The daemon has started executing the build.
2026-04-22T17:13:31.302+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.ExecuteBuild] Executing build with daemon context: DefaultDaemonContext[uid=f4ab4a96-8c73-45bb-a2ce-9034ec73b61c,javaHome=/nix/store/y3y9qkpz8idjzz8njnwbapp5zn1x84rc-openjdk-11.0.31+0/lib/openjdk,javaVersion=11,javaVendor=Oracle Corporation,daemonRegistryDir=/build/tmp.teoLMVqOJG/daemon,pid=123,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=US-ASCII,-Djavax.net.ssl.trustStore=/build/tmp.72dRa1Emut/keystore,-Djavax.net.ssl.trustStorePassword=SNSQ3WKGBJDNLZBF,-Duser.country=US,-Duser.language=en,-Duser.variant]----- End of the daemon log -----

JVM crash log found: file:///build/source/hs_err_pid123.log

FAILURE: Build failed with an exception.

* What went wrong:
Gradle build daemon disappeared unexpectedly (it may have been killed or may have crashed)

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- armitage

  :white_check_mark: 3 packages built:

- metasploit
- msfpc
- social-engineer-toolkit

---

Error logs: `x86_64-darwin`

armitage
<pre>2026-04-22T18:31:45.727+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=22fccba6-e121-48a8-9669-b52886390e3a,javaHome=/nix/store/sg6qxnnwdc4z93km6ms68y9dva6wssrz-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-9184-3501396063/tmp.7XBngXcYNU/daemon,pid=79459,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-9184-3501396063/tmp.3WLmIFYEjr/keystore,-Djavax.net.ssl.trustStorePassword=O3WRZJBAGLGO4EE5,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-22T18:31:45.730+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [75e6b9ca-4874-4f12-91b4-afc3438c5d2b port:49259, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=22fccba6-e121-48a8-9669-b52886390e3a,javaHome=/nix/store/sg6qxnnwdc4z93km6ms68y9dva6wssrz-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-9184-3501396063/tmp.7XBngXcYNU/daemon,pid=79459,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-9184-3501396063/tmp.3WLmIFYEjr/keystore,-Djavax.net.ssl.trustStorePassword=O3WRZJBAGLGO4EE5,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-22T18:31:45.747+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-22T18:31:45.756+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-22T18:31:45.762+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-22T18:31:45.766+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-22T18:31:45.767+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-22T18:31:45.779+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-22T18:31:45.787+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-04-22T18:31:45.791+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-04-22T18:31:45.831+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-04-22T18:31:45.835+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-04-22T18:31:45.840+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- armitage

  :white_check_mark: 3 packages built:

- metasploit
- msfpc
- social-engineer-toolkit

---

Error logs: `aarch64-darwin`

armitage
<pre>2026-04-22T17:19:07.442+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=c1ea64c1-6666-4541-8453-6a1db530e612,javaHome=/nix/store/pqijgiz9lypa9kaqr4649k2ddfklir9m-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-17866-2412365854/tmp.m7NEYm2FPE/daemon,pid=86348,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-17866-2412365854/tmp.Far0cEHda6/keystore,-Djavax.net.ssl.trustStorePassword=JDHQHTN57226GAKL,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-22T17:19:07.443+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [4954a3d7-a9e7-41f0-a2f4-7ec569fa9de2 port:49266, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=c1ea64c1-6666-4541-8453-6a1db530e612,javaHome=/nix/store/pqijgiz9lypa9kaqr4649k2ddfklir9m-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-17866-2412365854/tmp.m7NEYm2FPE/daemon,pid=86348,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-17866-2412365854/tmp.Far0cEHda6/keystore,-Djavax.net.ssl.trustStorePassword=JDHQHTN57226GAKL,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-04-22T17:19:07.448+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-22T17:19:07.451+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-22T17:19:07.452+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-22T17:19:07.453+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-22T17:19:07.453+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-22T17:19:07.454+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-22T17:19:07.455+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-04-22T17:19:07.456+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-04-22T17:19:07.461+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-04-22T17:19:07.462+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-04-22T17:19:07.462+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
