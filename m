From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {zig, zls}: add 0.16.0 versions; default to v0.16.0
Date: Thu, 16 Apr 2026 23:03:12 +0000
Message-ID: <509719.c4264004176@nixpkgs.nixlore.dev>
In-Reply-To: <509719@nixpkgs.nixlore.dev>
References: <509719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509719#issuecomment-4264004176
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509719`
Commit: `8d47239bbc7ab2d4948cdb9fa084628bd2d8d28d`

---
### `aarch64-linux`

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

  :white_check_mark: 8 packages built:

- cargo-zigbuild
- owi
- pkl-lsp
- zig (zig_0_16)
- zigStdenv
- zls (zls_0_16)
- zls_0_14
- zls_0_15

---

Error logs: `aarch64-linux`

attyx
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j128 --system /nix/store/isgaz2y1r30z36mcl7y9hil3hiaibqb1-zig-packages -Dcpu=baseline --release=safe
build.zig:130:12: error: no field or member function named &#x27;addCSourceFile&#x27; in &#x27;Build.Step.Compile&#x27;
        exe.addCSourceFile(.{ .file = b.path(&quot;src/app/platform_macos.m&quot;),  .flags = macos_flags });
        ~~~^~~~~~~~~~~~~~~
/nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/std/Build/Step/Compile.zig:1:1: note: struct declared here
const Compile = @This();
^~~~~
build.zig:130:12: note: method invocation only supports up to one level of implicit pointer dereferencing
build.zig:130:12: note: use &#x27;.*&#x27; to dereference pointer
referenced by:
    runBuild__anon_33637: /nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/std/Build.zig:2264:33
    main: /nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/compiler/build_runner.zig:463:29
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
zig build flags: -j128 -Dcpu=baseline --release=safe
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
zig build flags: -j128 -Dcpu=baseline --release=safe
build.zig:27:8: error: no field or member function named &#x27;linkSystemLibrary&#x27; in &#x27;Build.Step.Compile&#x27;
    exe.linkSystemLibrary(&quot;lua5.4&quot;);
    ~~~^~~~~~~~~~~~~~~~~~
/nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/std/Build/Step/Compile.zig:1:1: note: struct declared here
const Compile = @This();
^~~~~
build.zig:27:8: note: method invocation only supports up to one level of implicit pointer dereferencing
build.zig:27:8: note: use &#x27;.*&#x27; to dereference pointer
referenced by:
    runBuild__anon_33628: /nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/std/Build.zig:2264:33
    main: /nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/compiler/build_runner.zig:463:29
    5 reference(s) hidden; use &#x27;-freference-trace=7&#x27; to see all references
</pre>

zigfetch
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j128 -Dcpu=baseline --release=safe
build.zig:28:12: error: no field or member function named &#x27;linkFramework&#x27; in &#x27;Build.Step.Compile&#x27;
        exe.linkFramework(&quot;CoreFoundation&quot;);
        ~~~^~~~~~~~~~~~~~
/nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/std/Build/Step/Compile.zig:1:1: note: struct declared here
const Compile = @This();
^~~~~
build.zig:28:12: note: method invocation only supports up to one level of implicit pointer dereferencing
build.zig:28:12: note: use &#x27;.*&#x27; to dereference pointer
referenced by:
    runBuild__anon_33628: /nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/std/Build.zig:2264:33
    main: /nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/compiler/build_runner.zig:463:29
    5 reference(s) hidden; use &#x27;-freference-trace=7&#x27; to see all references
</pre>

zsnow
<pre>    exe.linkLibC();
    ~~~^~~~~~~~~
/nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/std/Build/Step/Compile.zig:1:1: note: struct declared here
const Compile = @This();
^~~~~
build.zig:42:8: note: method invocation only supports up to one level of implicit pointer dereferencing
build.zig:42:8: note: use &#x27;.*&#x27; to dereference pointer
referenced by:
    runBuild__anon_33637: /nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/std/Build.zig:2264:33
    main: /nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/compiler/build_runner.zig:463:29
    5 reference(s) hidden; use &#x27;-freference-trace=7&#x27; to see all references
zig-wayland/build.zig:42:12: error: no field or member function named &#x27;linkLibC&#x27; in &#x27;Build.Step.Compile&#x27;
        exe.linkLibC();
        ~~~^~~~~~~~~
/nix/store/2nhlr1pvqx6lvijxr88ihd9jhiax826n-zig-0.16.0/lib/zig/std/Build/Step/Compile.zig:1:1: note: struct declared here
const Compile = @This();
^~~~~
zig-wayland/build.zig:42:12: note: method invocation only supports up to one level of implicit pointer dereferencing
zig-wayland/build.zig:42:12: note: use &#x27;.*&#x27; to dereference pointer
</pre>
