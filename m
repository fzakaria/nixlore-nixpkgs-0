From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Fri, 06 Mar 2026 14:33:33 +0000
Message-ID: <497181.c4012104954@nixpkgs.nixlore.dev>
In-Reply-To: <497181@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#issuecomment-4012104954
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497181`
Commit: [`a2b921dd7ca3ddcd0b390d5a72f1d876cf278a54`](https://github.com/NixOS/nixpkgs/commit/a2b921dd7ca3ddcd0b390d5a72f1d876cf278a54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2b921dd7ca3ddcd0b390d5a72f1d876cf278a54..pull/497181/head))
Merge: [`8cb4de234f249c254afe317fa50bef5815a9b451`](https://github.com/NixOS/nixpkgs/commit/8cb4de234f249c254afe317fa50bef5815a9b451)

Logs: https://github.com/matdibu/nixpkgs-review-gha/actions/runs/22767536843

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
<pre>2026-03-06T14:31:58.410+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=5c17dbf8-868e-4d0d-9d02-8d7aef831022,javaHome=/nix/store/3vbniykr27j32shqa83dc1wjk8dha83d-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5423-2864697413/tmp.0oAX2oZmIF/daemon,pid=8510,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5423-2864697413/tmp.zQe2JSCwkt/keystore,-Djavax.net.ssl.trustStorePassword=JWGJVEB6XGGDJVM2,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-06T14:31:58.413+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [e7e16766-da40-4170-bd20-690ab08f48e9 port:49253, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=5c17dbf8-868e-4d0d-9d02-8d7aef831022,javaHome=/nix/store/3vbniykr27j32shqa83dc1wjk8dha83d-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5423-2864697413/tmp.0oAX2oZmIF/daemon,pid=8510,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5423-2864697413/tmp.zQe2JSCwkt/keystore,-Djavax.net.ssl.trustStorePassword=JWGJVEB6XGGDJVM2,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-06T14:31:58.441+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-06T14:31:58.457+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-06T14:31:58.465+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-06T14:31:58.473+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-06T14:31:58.476+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-06T14:31:58.490+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-06T14:31:58.506+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-06T14:31:58.512+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-06T14:31:58.550+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-06T14:31:58.556+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-06T14:31:58.557+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pkl-lsp

---

Error logs: `aarch64-darwin`

pkl-lsp
<pre>2026-03-06T14:29:54.271+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=e57eae6b-05cf-4bcb-9697-2f1d58148c67,javaHome=/nix/store/g2m73l2987sld7zzv8hshadghp2y2k84-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4042-683092109/tmp.bnVEHxwTYs/daemon,pid=6197,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4042-683092109/tmp.KZ5ZRi6BXu/keystore,-Djavax.net.ssl.trustStorePassword=UPOGJYONVHF3OFFT,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-06T14:29:54.271+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [695ab4f8-237e-4dd3-af0b-17b2df306662 port:49259, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=e57eae6b-05cf-4bcb-9697-2f1d58148c67,javaHome=/nix/store/g2m73l2987sld7zzv8hshadghp2y2k84-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4042-683092109/tmp.bnVEHxwTYs/daemon,pid=6197,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4042-683092109/tmp.KZ5ZRi6BXu/keystore,-Djavax.net.ssl.trustStorePassword=UPOGJYONVHF3OFFT,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-03-06T14:29:54.276+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-06T14:29:54.278+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-06T14:29:54.278+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-06T14:29:54.279+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-06T14:29:54.280+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-06T14:29:54.283+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-06T14:29:54.284+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-06T14:29:54.284+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-06T14:29:54.294+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-06T14:29:54.298+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-06T14:29:54.298+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>
