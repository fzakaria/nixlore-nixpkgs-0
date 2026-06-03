From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-bin: 3.11.6 -> 3.12.1
Date: Wed, 03 Jun 2026 17:21:16 +0000
Message-ID: <523467.c4614998847@nixpkgs.nixlore.dev>
In-Reply-To: <523467@nixpkgs.nixlore.dev>
References: <523467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523467#issuecomment-4614998847
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523467`
Commit: `229c8cdc50bf141560922c98ad1800a94b6fda5d`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- bitwarden-desktop
- redisinsight

  :x: 4 packages failed to build:

- dart_frog_cli
- jaspr_cli
- mono_repo
- webdev

  :white_check_mark: 45 packages built:

- adw-gtk3
- ags
- cosmic-settings-daemon
- dart (dart-source)
- dart-bin
- dart-sass
- discourse
- discourseAllPlugins
- domine
- feishin
- flutterPackages-source.v3_41 (flutterPackages-source.stable)
- flutterPackages-source.v3_32
- flutterPackages-source.v3_35
- flutterPackages-source.v3_38
- fvm
- gitbutler
- gitlab
- gitlab-ee
- homer
- hyprpanel
- jekyll
- jsonnet
- mealie
- melos
- n8n
- pana
- peertube
- protoc-gen-dart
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
- tuliprox
- unsure
- vaultwarden-webvault
- vikunja
- vikunja-desktop
- voicevox
- vscode-runner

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
