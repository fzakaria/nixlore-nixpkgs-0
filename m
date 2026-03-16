From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jadx: 1.5.3 -> 1.5.5
Date: Mon, 16 Mar 2026 14:24:35 +0000
Message-ID: <499518.c4068044668@nixpkgs.nixlore.dev>
In-Reply-To: <499518@nixpkgs.nixlore.dev>
References: <499518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499518#issuecomment-4068044668
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499518`
Commit: [`7da33373e247643d0f55574c914d442850481030`](https://github.com/NixOS/nixpkgs/commit/7da33373e247643d0f55574c914d442850481030) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7da33373e247643d0f55574c914d442850481030..pull/499518/head))
Merge: [`4f54f3669868975013fc8bfd0e8df6810ad72541`](https://github.com/NixOS/nixpkgs/commit/4f54f3669868975013fc8bfd0e8df6810ad72541)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/23146300702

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
<pre>2026-03-16T13:38:01.065+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=e925dba6-bd51-4c30-83b9-87cdf5f29ebd,javaHome=/nix/store/pc2g9bpx9ajpwg11c9y20k3rxb1xjg1i-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3480-702296924/tmp.tnIHibj67K/daemon,pid=7411,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3480-702296924/tmp.osjxomunzV/keystore,-Djavax.net.ssl.trustStorePassword=NECYGW6GLOJCXVGS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-16T13:38:01.066+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [0df32c63-0bde-4009-8c31-0dcc7b7ecac0 port:49286, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=e925dba6-bd51-4c30-83b9-87cdf5f29ebd,javaHome=/nix/store/pc2g9bpx9ajpwg11c9y20k3rxb1xjg1i-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3480-702296924/tmp.tnIHibj67K/daemon,pid=7411,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3480-702296924/tmp.osjxomunzV/keystore,-Djavax.net.ssl.trustStorePassword=NECYGW6GLOJCXVGS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-16T13:38:01.071+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-16T13:38:01.073+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-16T13:38:01.073+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-16T13:38:01.075+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-16T13:38:01.075+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-16T13:38:01.076+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-16T13:38:01.076+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-16T13:38:01.077+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-16T13:38:01.082+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-16T13:38:01.083+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-16T13:38:01.083+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
