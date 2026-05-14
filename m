From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photon-geocoder: init at 1.1.0
Date: Thu, 14 May 2026 06:58:16 +0000
Message-ID: <520015.c4448419657@nixpkgs.nixlore.dev>
In-Reply-To: <520015@nixpkgs.nixlore.dev>
References: <520015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520015#issuecomment-4448419657
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520015`
Commit: [`e38a0aa75a141d6c68adf19e78944fb4acd38271`](https://github.com/NixOS/nixpkgs/commit/e38a0aa75a141d6c68adf19e78944fb4acd38271) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e38a0aa75a141d6c68adf19e78944fb4acd38271..pull/520015/head))
Merge: [`ecf8e7cecf40c307f10a16214074a16c0dc96c27`](https://github.com/NixOS/nixpkgs/commit/ecf8e7cecf40c307f10a16214074a16c0dc96c27)

Logs: https://github.com/Gigahawk/nixpkgs-review-gha/actions/runs/25846301455

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- photon-geocoder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- photon-geocoder

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- photon-geocoder

---

Error logs: `x86_64-darwin`

photon-geocoder
<pre>2026-05-14T06:57:05.176+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=f2c14c16-50dd-49b1-9171-4e82ea22b83d,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5580-3062633574/tmp.ssG18C0bhP/daemon,pid=12934,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5580-3062633574/tmp.QRvDNOBHuF/keystore,-Djavax.net.ssl.trustStorePassword=LVKWDJJNJJPRNLZN,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-14T06:57:05.179+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [837e3025-3aab-4d13-b266-a5e058e723a1 port:49411, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=f2c14c16-50dd-49b1-9171-4e82ea22b83d,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5580-3062633574/tmp.ssG18C0bhP/daemon,pid=12934,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5580-3062633574/tmp.QRvDNOBHuF/keystore,-Djavax.net.ssl.trustStorePassword=LVKWDJJNJJPRNLZN,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-14T06:57:05.195+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-14T06:57:05.204+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-14T06:57:05.209+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-14T06:57:05.222+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-14T06:57:05.225+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-14T06:57:05.233+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-14T06:57:05.235+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-14T06:57:05.237+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-14T06:57:05.270+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-14T06:57:05.272+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-14T06:57:05.274+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- photon-geocoder
