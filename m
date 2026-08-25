From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umple: 1.37.0 -> 1.37.1, tweak update script
Date: Tue, 25 Aug 2026 22:44:29 +0000
Message-ID: <553747.c5417877727@nixpkgs.nixlore.dev>
In-Reply-To: <553747@nixpkgs.nixlore.dev>
References: <553747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553747#issuecomment-5417877727
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553747`
Commit: `39dc0f9c92f48ff52607ab0184eea173897d8c4e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- umple-lsp

  :white_check_mark: 1 package built:

- umple

---
### `aarch64-linux`

  :x: 1 package failed to build:

- umple-lsp

  :white_check_mark: 1 package built:

- umple

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- umple
- umple-lsp

---

umple-lsp
<pre>node_modules/node-gyp-build/optional.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node&quot;
node_modules/node-gyp-build/build-test.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node&quot;
node_modules/node-gyp-build/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node&quot;
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Error: wasi-sdk clang command failed: Warning: supplying the --target wasm32-unknown-wasi != wasm32-unknown-wasip1 argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: error: unable to execute command: posix_spawn failed: No such file or directory
clang: error: linker command failed with exit code 1 (use -v to see invocation)
</pre>

---

umple-lsp
<pre>node_modules/typescript/bin/tsserver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/41xl9pj3ka0wa63fp759wjs9idlksac5-nodejs-24.19.0/bin/node&quot;
node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from &quot;#! /usr/bin/env node&quot; to &quot;/nix/store/41xl9pj3ka0wa63fp759wjs9idlksac5-nodejs-24.19.0/bin/node&quot;
node_modules/vscode-languageserver/bin/installServerIntoExtension: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/41xl9pj3ka0wa63fp759wjs9idlksac5-nodejs-24.19.0/bin/node&quot;
node_modules/node-gyp-build/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/41xl9pj3ka0wa63fp759wjs9idlksac5-nodejs-24.19.0/bin/node&quot;
node_modules/node-gyp-build/optional.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/41xl9pj3ka0wa63fp759wjs9idlksac5-nodejs-24.19.0/bin/node&quot;
node_modules/node-gyp-build/build-test.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/41xl9pj3ka0wa63fp759wjs9idlksac5-nodejs-24.19.0/bin/node&quot;
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Error: wasi-sdk clang command failed: Warning: supplying the --target wasm32-unknown-wasi != wasm32-unknown-wasip1 argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: error: unable to execute command: posix_spawn failed: No such file or directory
clang: error: linker command failed with exit code 1 (use -v to see invocation)
</pre>

---

umple
<pre>2026-08-25T22:23:16.014+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=dfb04b7d-2438-49bb-b5f0-dc435454c6a1,javaHome=/nix/store/36hja12smabqn4b8vyqh7kp94fszf5qj-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-61316-493413459/tmp.tpTpz54KjW/daemon,pid=61420,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-61316-493413459/tmp.WJ44tv7APe/keystore,-Djavax.net.ssl.trustStorePassword=BYHMAVMVXXP6PPQU,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2026-08-25T22:23:16.015+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [97039224-5d16-4253-8e60-ea894b022941 port:54155, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=dfb04b7d-2438-49bb-b5f0-dc435454c6a1,javaHome=/nix/store/36hja12smabqn4b8vyqh7kp94fszf5qj-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-61316-493413459/tmp.tpTpz54KjW/daemon,pid=61420,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-61316-493413459/tmp.WJ44tv7APe/keystore,-Djavax.net.ssl.trustStorePassword=BYHMAVMVXXP6PPQU,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2026-08-25T22:23:16.017+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-08-25T22:23:16.018+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-08-25T22:23:16.018+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-08-25T22:23:16.019+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-08-25T22:23:16.019+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-08-25T22:23:16.020+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-08-25T22:23:16.020+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-08-25T22:23:16.021+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-08-25T22:23:16.023+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-08-25T22:23:16.023+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-08-25T22:23:16.024+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
