From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-mcp: init at 5.1.0
Date: Sat, 11 Apr 2026 00:50:46 +0000
Message-ID: <503500.c4227510304@nixpkgs.nixlore.dev>
In-Reply-To: <503500@nixpkgs.nixlore.dev>
References: <503500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503500#issuecomment-4227510304
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503500`
Commit: [`46ccbef7b14a2c00c0f5763fc053810b05c634b6`](https://github.com/NixOS/nixpkgs/commit/46ccbef7b14a2c00c0f5763fc053810b05c634b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46ccbef7b14a2c00c0f5763fc053810b05c634b6..pull/503500/head))
Merge: [`53bdff0020aa90af30318589c83a3b974062161e`](https://github.com/NixOS/nixpkgs/commit/53bdff0020aa90af30318589c83a3b974062161e)

Logs: https://github.com/caverav/nixpkgs-review-gha/actions/runs/24269991535

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.ghidra-mcp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.ghidra-mcp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ghidra-extensions.ghidra-mcp

---

Error logs: `aarch64-darwin`

ghidra-extensions.ghidra-mcp
<pre>2026-04-11T00:19:22.410+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=03f0b972-4015-49b2-94b3-e9ec76c2e70e,javaHome=/nix/store/z6sy07psaxfanyd700hxsmig3zn0wxpx-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-10571-2620972558/tmp.zj32NYd0mW/daemon,pid=11448,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Duser.country=001,-Duser.language=en,-Duser.variant]
2026-04-11T00:19:22.411+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [fb7990dd-ccac-4d78-b01a-024b47b06ea4 port:49195, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=03f0b972-4015-49b2-94b3-e9ec76c2e70e,javaHome=/nix/store/z6sy07psaxfanyd700hxsmig3zn0wxpx-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-10571-2620972558/tmp.zj32NYd0mW/daemon,pid=11448,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Duser.country=001,-Duser.language=en,-Duser.variant]
2026-04-11T00:19:22.421+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-11T00:19:22.424+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-11T00:19:22.425+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-11T00:19:22.428+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-11T00:19:22.428+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-11T00:19:22.434+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-11T00:19:22.434+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-04-11T00:19:22.435+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-04-11T00:19:22.448+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-04-11T00:19:22.450+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-04-11T00:19:22.452+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
