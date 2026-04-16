From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {zig, zls}: add 0.16.0 versions; default to v0.16.0
Date: Thu, 16 Apr 2026 22:22:47 +0000
Message-ID: <509719.c4263805728@nixpkgs.nixlore.dev>
In-Reply-To: <509719@nixpkgs.nixlore.dev>
References: <509719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509719#issuecomment-4263805728
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509719`
Commit: `8d47239bbc7ab2d4948cdb9fa084628bd2d8d28d`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- attyx
- fast-cli-zig
- odiff
- oxwm
- pkgsZig.stdenv
- river-ultitile
- vimPlugins.fff-nvim
- zigfetch
- zsnow

  :white_check_mark: 9 packages built:

- cargo-zigbuild
- owi
- pkl-lsp
- zig (zig_0_16)
- zig.doc (zig_0_16.doc)
- zigStdenv
- zls (zls_0_16)
- zls_0_14
- zls_0_15

---

Error logs: `x86_64-linux`

attyx
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j24 --system /nix/store/ac0b19k7gsbzvw6hv2a5x9x6vk3kh5zx-zig-packages -Dcpu=baseline --release=safe
build.zig:130:12: error: no field or member function named &#x27;addCSourceFile&#x27; in &#x27;Build.Step.Compile&#x27;
        exe.addCSourceFile(.{ .file = b.path(&quot;src/app/platform_macos.m&quot;),  .flags = macos_flags });
        ~~~^~~~~~~~~~~~~~~
/nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/std/Build/Step/Compile.zig:1:1: note: struct declared here
const Compile = @This();
^~~~~
build.zig:130:12: note: method invocation only supports up to one level of implicit pointer dereferencing
build.zig:130:12: note: use &#x27;.*&#x27; to dereference pointer
referenced by:
    runBuild__anon_34218: /nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/std/Build.zig:2264:33
    main: /nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/compiler/build_runner.zig:463:29
    5 reference(s) hidden; use &#x27;-freference-trace=7&#x27; to see all references
</pre>

fast-cli-zig
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/2f72v5waky0l3ai14rksizm27j89d944-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j24 -Dcpu=baseline --release=safe
/build/source/build.zig.zon:12:20: error: unable to connect to server: NameServerFailure
            .url = &quot;https://github.com/mnemnion/mvzr/archive/refs/tags/v0.3.7.tar.gz&quot;,
                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/build.zig.zon:16:20: error: unable to connect to server: NameServerFailure
            .url = &quot;https://github.com/Hejsil/zig-clap/archive/refs/tags/0.11.0.tar.gz&quot;,
                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
</pre>

oxwm
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j24 -Dcpu=baseline --release=safe
build.zig:27:8: error: no field or member function named &#x27;linkSystemLibrary&#x27; in &#x27;Build.Step.Compile&#x27;
    exe.linkSystemLibrary(&quot;lua5.4&quot;);
    ~~~^~~~~~~~~~~~~~~~~~
/nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/std/Build/Step/Compile.zig:1:1: note: struct declared here
const Compile = @This();
^~~~~
build.zig:27:8: note: method invocation only supports up to one level of implicit pointer dereferencing
build.zig:27:8: note: use &#x27;.*&#x27; to dereference pointer
referenced by:
    runBuild__anon_34206: /nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/std/Build.zig:2264:33
    main: /nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/compiler/build_runner.zig:463:29
    5 reference(s) hidden; use &#x27;-freference-trace=7&#x27; to see all references
</pre>

zigfetch
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j24 -Dcpu=baseline --release=safe
build.zig:28:12: error: no field or member function named &#x27;linkFramework&#x27; in &#x27;Build.Step.Compile&#x27;
        exe.linkFramework(&quot;CoreFoundation&quot;);
        ~~~^~~~~~~~~~~~~~
/nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/std/Build/Step/Compile.zig:1:1: note: struct declared here
const Compile = @This();
^~~~~
build.zig:28:12: note: method invocation only supports up to one level of implicit pointer dereferencing
build.zig:28:12: note: use &#x27;.*&#x27; to dereference pointer
referenced by:
    runBuild__anon_34197: /nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/std/Build.zig:2264:33
    main: /nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/compiler/build_runner.zig:463:29
    5 reference(s) hidden; use &#x27;-freference-trace=7&#x27; to see all references
</pre>

zsnow
<pre>    exe.linkLibC();
    ~~~^~~~~~~~~
/nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/std/Build/Step/Compile.zig:1:1: note: struct declared here
const Compile = @This();
^~~~~
build.zig:42:8: note: method invocation only supports up to one level of implicit pointer dereferencing
build.zig:42:8: note: use &#x27;.*&#x27; to dereference pointer
referenced by:
    runBuild__anon_34216: /nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/std/Build.zig:2264:33
    main: /nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/compiler/build_runner.zig:463:29
    5 reference(s) hidden; use &#x27;-freference-trace=7&#x27; to see all references
zig-wayland/build.zig:42:12: error: no field or member function named &#x27;linkLibC&#x27; in &#x27;Build.Step.Compile&#x27;
        exe.linkLibC();
        ~~~^~~~~~~~~
/nix/store/5lgb3v9qkjbnzykccnjvrnmqq109c9h0-zig-0.16.0/lib/zig/std/Build/Step/Compile.zig:1:1: note: struct declared here
const Compile = @This();
^~~~~
zig-wayland/build.zig:42:12: note: method invocation only supports up to one level of implicit pointer dereferencing
zig-wayland/build.zig:42:12: note: use &#x27;.*&#x27; to dereference pointer
</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509719`
Commit: `8d47239bbc7ab2d4948cdb9fa084628bd2d8d28d`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- fast-cli-zig
- odiff
- pkl-lsp
- vimPlugins.fff-nvim
- zigfetch

  :white_check_mark: 7 packages built:

- cargo-zigbuild
- zig (zig_0_16)
- zig.doc (zig_0_16.doc)
- zigStdenv
- zls (zls_0_16)
- zls_0_14
- zls_0_15

---

Error logs: `aarch64-darwin`

fast-cli-zig
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/2f72v5waky0l3ai14rksizm27j89d944-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j10 -Dcpu=baseline --release=safe
/nix/var/nix/builds/nix-92481-1950305795/source/build.zig.zon:12:20: error: unable to connect to server: CertificateBundleLoadFailure
            .url = &quot;https://github.com/mnemnion/mvzr/archive/refs/tags/v0.3.7.tar.gz&quot;,
                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/var/nix/builds/nix-92481-1950305795/source/build.zig.zon:16:20: error: unable to connect to server: CertificateBundleLoadFailure
            .url = &quot;https://github.com/Hejsil/zig-clap/archive/refs/tags/0.11.0.tar.gz&quot;,
                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
</pre>

pkl-lsp
<pre>2026-04-16T22:26:51.075+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=ed693a88-fe63-425d-a99e-09ab93aaf076,javaHome=/nix/store/7i18bb3bda89an7n8w58kvn9brdfdygx-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-92481-1950305796/tmp.si1Izy27zk/daemon,pid=92686,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-92481-1950305796/tmp.1oopd4vfsj/keystore,-Djavax.net.ssl.trustStorePassword=AOXGKIC6XLMXYSAR,-Duser.country=AU,-Duser.language=en,-Duser.variant]
2026-04-16T22:26:51.075+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [4a1af8a4-583b-40a4-a569-b9db1e0357b7 port:62227, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=ed693a88-fe63-425d-a99e-09ab93aaf076,javaHome=/nix/store/7i18bb3bda89an7n8w58kvn9brdfdygx-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-92481-1950305796/tmp.si1Izy27zk/daemon,pid=92686,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-92481-1950305796/tmp.1oopd4vfsj/keystore,-Djavax.net.ssl.trustStorePassword=AOXGKIC6XLMXYSAR,-Duser.country=AU,-Duser.language=en,-Duser.variant]
2026-04-16T22:26:51.078+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-16T22:26:51.080+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-16T22:26:51.081+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-16T22:26:51.082+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-04-16T22:26:51.082+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-04-16T22:26:51.084+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-04-16T22:26:51.084+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-04-16T22:26:51.084+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-04-16T22:26:51.087+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-04-16T22:26:51.087+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-04-16T22:26:51.087+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>

zigfetch
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j10 -Dcpu=baseline --release=safe
build.zig:28:12: error: no field or member function named &#x27;linkFramework&#x27; in &#x27;Build.Step.Compile&#x27;
        exe.linkFramework(&quot;CoreFoundation&quot;);
        ~~~^~~~~~~~~~~~~~
/nix/store/cicg55pxnxik2iq4rdn4zgqm622v2f7d-zig-0.16.0/lib/zig/std/Build/Step/Compile.zig:1:1: note: struct declared here
const Compile = @This();
^~~~~
build.zig:28:12: note: method invocation only supports up to one level of implicit pointer dereferencing
build.zig:28:12: note: use &#x27;.*&#x27; to dereference pointer
referenced by:
    runBuild__anon_28487: /nix/store/cicg55pxnxik2iq4rdn4zgqm622v2f7d-zig-0.16.0/lib/zig/std/Build.zig:2264:33
    main: /nix/store/cicg55pxnxik2iq4rdn4zgqm622v2f7d-zig-0.16.0/lib/zig/compiler/build_runner.zig:463:29
    4 reference(s) hidden; use &#x27;-freference-trace=6&#x27; to see all references
</pre>
