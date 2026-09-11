From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-bin: 3.13.0 -> 3.14.0
Date: Fri, 11 Sep 2026 17:43:39 +0000
Message-ID: <555016.c5638442103@nixpkgs.nixlore.dev>
In-Reply-To: <555016@nixpkgs.nixlore.dev>
References: <555016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555016#issuecomment-5638442103
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555016`
Commit: `ad5521cee143a47e35c8264c8793fd5f5680daef`

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- redisinsight
- rstudio
- rstudioWrapper

  :x: 6 packages failed to build:

- dart_frog_cli
- jaspr_cli
- mono_repo
- tuliprox
- voicevox
- webdev

  :white_check_mark: 43 packages built:

- adw-gtk3
- ags
- bazarr
- bitfocus-companion
- bitwarden-desktop
- caelestia-cli
- caelestia-shell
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
- python313Packages.otter-grader
- python314Packages.otter-grader
- quarkdown
- quarto
- quartoMinimal
- r2modman
- rstudio-server
- rstudioServerWrapper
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

tuliprox
<pre>
warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 4m 59s
[parse exception: duplicate export name (at 0:23512)]
Fatal: error parsing wasm (try --debug for more info)
2026-09-11T16:54:15.865661Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable &#x27;/nix/store/vg241v0n4a8nv60fach305r84xb8k5h5-binaryen-132/bin/wasm-opt&#x27; with args: &#x27;[&quot;--output=/build/source/target/wasm-opt/release/frontend_bg.wasm&quot;, &quot;-O&quot;, &quot;/build/source/frontend/dist/.stage/frontend-7d79f93b63e1ba58_bg.wasm&quot;, &quot;--all-features&quot;]&#x27; returned a bad status: exit status: 1
2026-09-11T16:54:15.866048Z ERROR error from build pipeline</pre>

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
