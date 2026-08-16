From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 3.12.2 -> 3.13.0
Date: Sun, 16 Aug 2026 02:09:18 +0000
Message-ID: <553020.c5305273368@nixpkgs.nixlore.dev>
In-Reply-To: <553020@nixpkgs.nixlore.dev>
References: <553020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553020#issuecomment-5305273368
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553020`
Commit: `27c6d60102708a5c7c14f6f059b7f224e0507fa8`

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- dart_frog_cli
- discourse
- discourseAllPlugins
- jaspr_cli
- mono_repo
- redisinsight
- tuliprox
- voicevox
- webdev

  :white_check_mark: 41 packages built:

- adw-gtk3
- ags
- bazarr
- bitfocus-companion
- bitwarden-desktop
- cosmic-settings-daemon
- dart (dart-source)
- dart-bin
- dart-sass
- domine
- fvm
- gitbutler
- gitlab
- gitlab-ee
- homer
- jekyll
- jsonnet
- mealie
- melos
- misskey
- n8n
- pana
- peertube
- protoc-gen-dart
- quarkdown
- quarto
- quartoMinimal
- r2modman
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rustdesk-flutter
- serverpod_cli
- shopware-cli
- unsure
- vaultwarden-webvault
- vikunja
- vikunja-desktop
- vscode-runner
- zammad

---

Error logs: `aarch64-linux`

dart_frog_cli
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/l7089whs9yzijv4rkcghj1va45ary60s-source
source root is source/packages/dart_frog_cli
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

jaspr_cli
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/289hnn056izfa6bb58pa1rm3jqykarfl-source
source root is source/packages/jaspr_cli
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

mono_repo
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/f314rh41s9g3xgvazkc4fz9jfakiczwq-source
source root is source/mono_repo
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

redisinsight
<pre>}

  #  /nix/store/sfarb7dxih76ip67fp4i3qx4rbdpv5gj-nodejs-slim-24.19.0/bin/node[4046]: void node::RemoveEnvironmentCleanupHook(v8::Isolate*, CleanupHook, void*) at ../../src/api/hooks.cc:142
  #  Assertion failed: (env) != nullptr

----- Native stack trace -----

 1: 0xaaaaaafe5250 node::Assert(node::AssertionInfo const&amp;) [/nix/store/sfarb7dxih76ip67fp4i3qx4rbdpv5gj-nodejs-slim-24.19.0/bin/node]
 2: 0xaaaaaaecd694 node::RemoveEnvironmentCleanupHook(v8::Isolate*, void (*)(void*), void*) [/nix/store/sfarb7dxih76ip67fp4i3qx4rbdpv5gj-nodejs-slim-24.19.0/bin/node]
 3: 0xffffecd28760 Statement::~Statement() [/build/source/redisinsight/api/node_modules/better-sqlite3/build/Release/better_sqlite3.node]
 4: 0xffffecd28918 Statement::~Statement() [/build/source/redisinsight/api/node_modules/better-sqlite3/build/Release/better_sqlite3.node]
 5: 0xaaaaab55b098  [/nix/store/sfarb7dxih76ip67fp4i3qx4rbdpv5gj-nodejs-slim-24.19.0/bin/node]
 6: 0xaaaaab628fe0  [/nix/store/sfarb7dxih76ip67fp4i3qx4rbdpv5gj-nodejs-slim-24.19.0/bin/node]
 7: 0xaaaaab629e90  [/nix/store/sfarb7dxih76ip67fp4i3qx4rbdpv5gj-nodejs-slim-24.19.0/bin/node]
 8: 0xaaaaab62e264  [/nix/store/sfarb7dxih76ip67fp4i3qx4rbdpv5gj-nodejs-slim-24.19.0/bin/node]
 9: 0xaaaaac243360  [/nix/store/sfarb7dxih76ip67fp4i3qx4rbdpv5gj-nodejs-slim-24.19.0/bin/node]
error Command failed with signal &quot;SIGABRT&quot;.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

tuliprox
<pre>
warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 3m 50s
[parse exception: duplicate export name (at 0:23282)]
Fatal: error parsing wasm (try --debug for more info)
2026-08-16T01:23:09.833937Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable &#x27;/nix/store/25ykc1mcah5wqshqq6c69017gqk2gryi-binaryen-131/bin/wasm-opt&#x27; with args: &#x27;[&quot;--output=/build/source/target/wasm-opt/release/frontend_bg.wasm&quot;, &quot;-O&quot;, &quot;/build/source/frontend/dist/.stage/frontend-9f82af17bd96bc43_bg.wasm&quot;, &quot;--all-features&quot;]&#x27; returned a bad status: exit status: 1
2026-08-16T01:23:09.834028Z ERROR error from build pipeline</pre>

webdev
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/s39nc1p2ijs78f7f78wci9hlmky3lcj1-source
source root is source/webdev
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>
