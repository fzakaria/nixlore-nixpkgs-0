From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jadx: 1.5.0 -> 1.5.3
Date: Fri, 09 Jan 2026 09:46:57 +0000
Message-ID: <477759.c3728132049@nixpkgs.nixlore.dev>
In-Reply-To: <477759@nixpkgs.nixlore.dev>
References: <477759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477759#issuecomment-3728132049
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477759`
Commit: [`ebcf183fbbe88c1afe4aa01e7f6174cdaa02716d`](https://github.com/NixOS/nixpkgs/commit/ebcf183fbbe88c1afe4aa01e7f6174cdaa02716d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebcf183fbbe88c1afe4aa01e7f6174cdaa02716d..pull/477759/head))
Merge: [`4fe2504307a152a24c32bde9f24d09ead0d54099`](https://github.com/NixOS/nixpkgs/commit/4fe2504307a152a24c32bde9f24d09ead0d54099)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/20846730584

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- apkleaks
- apkleaks.dist
- jadx

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- apkleaks
- apkleaks.dist
- jadx

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

---

Error logs: `aarch64-darwin`

jadx
<pre>2026-01-09T09:25:14.853+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=0cddb5ea-c558-40ad-8d8a-ff7c99d6d307,javaHome=/nix/store/dqjjg2zpsnsbcms3lhxw0rfbv959mmq5-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-16485-875603109/tmp.Lrc7IYsKF7/daemon,pid=47613,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-16485-875603109/tmp.ZeANGHQEXi/keystore,-Djavax.net.ssl.trustStorePassword=M3QMWLRGCHKG2CXA,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-09T09:25:14.853+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [dfe56c1a-49e1-4838-a10c-53a180a58294 port:49352, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=0cddb5ea-c558-40ad-8d8a-ff7c99d6d307,javaHome=/nix/store/dqjjg2zpsnsbcms3lhxw0rfbv959mmq5-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-16485-875603109/tmp.Lrc7IYsKF7/daemon,pid=47613,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-16485-875603109/tmp.ZeANGHQEXi/keystore,-Djavax.net.ssl.trustStorePassword=M3QMWLRGCHKG2CXA,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-01-09T09:25:14.861+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-09T09:25:14.863+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-09T09:25:14.864+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-09T09:25:14.866+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-01-09T09:25:14.866+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-01-09T09:25:14.868+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-01-09T09:25:14.868+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-01-09T09:25:14.869+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-01-09T09:25:14.874+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-01-09T09:25:14.876+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-01-09T09:25:14.876+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
