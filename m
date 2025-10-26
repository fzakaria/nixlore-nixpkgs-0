From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ghidra-extensions.findcrypt: 3.0.5 -> 3.1.2
Date: Sun, 26 Oct 2025 13:28:30 +0000
Message-ID: <442699.c3448521345@nixpkgs.nixlore.dev>
In-Reply-To: <442699@nixpkgs.nixlore.dev>
References: <442699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442699#issuecomment-3448521345
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442699  --build-args='-L'`
Commit: [`336dcb26301ecd056bb9a33169352000c6f3d898`](https://github.com/NixOS/nixpkgs/commit/336dcb26301ecd056bb9a33169352000c6f3d898) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/336dcb26301ecd056bb9a33169352000c6f3d898..pull/442699/head))
Merge: [`63d46e6f952b473ee95b3248d1a30c19fb3d367c`](https://github.com/NixOS/nixpkgs/commit/63d46e6f952b473ee95b3248d1a30c19fb3d367c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18818536783

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.findcrypt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.findcrypt

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ghidra-extensions.findcrypt

---

Error logs: `aarch64-darwin`

ghidra-extensions.findcrypt
<pre>2025-10-26T13:27:50.529+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=242b65db-50f8-4533-beb6-1fb68609855f,javaHome=/nix/store/crii0dlzqc0bsb6rnv9ifm03pzhcdsa9-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-findcrypt-3.1.2.drv-11201-1532832716/tmp.tWHMFrgoH6/daemon,pid=11639,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Duser.country=001,-Duser.language=en,-Duser.variant]
2025-10-26T13:27:50.530+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [3e1dbe92-0356-46c4-8f61-a5f231472f97 port:49215, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=242b65db-50f8-4533-beb6-1fb68609855f,javaHome=/nix/store/crii0dlzqc0bsb6rnv9ifm03pzhcdsa9-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-build-findcrypt-3.1.2.drv-11201-1532832716/tmp.tWHMFrgoH6/daemon,pid=11639,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Duser.country=001,-Duser.language=en,-Duser.variant]
2025-10-26T13:27:50.537+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-26T13:27:50.539+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-26T13:27:50.539+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-26T13:27:50.542+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-10-26T13:27:50.543+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-10-26T13:27:50.544+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-10-26T13:27:50.545+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-10-26T13:27:50.548+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-10-26T13:27:50.569+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-10-26T13:27:50.578+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-10-26T13:27:50.583+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
