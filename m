From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.14.0 -> 3.14.1
Date: Wed, 25 Nov 2026 00:54:22 +0000
Message-ID: <592708.c7149010195@nixpkgs.nixlore.dev>
In-Reply-To: <592708@nixpkgs.nixlore.dev>
References: <592708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592708#issuecomment-7149010195
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592708`
Commit: `9e1b7471eb6c1fa8d5851541b07bac8263ce058f`

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- redisinsight

  ❌ 5 packages failed to build:

- mono_repo
- dart_frog_cli
- webdev
- jaspr_cli
- gitbutler

  ✅ 42 packages built:

- dart (dart-source)
- domine
- fvm
- melos
- protoc-gen-dart
- dart-sass
- peertube
- materia-theme-transparent
- adw-gtk3
- cosmic-settings-daemon
- gradient-frontend
- shopware-cli
- vikunja
- homer
- vaultwarden-webvault
- duplicati
- misskey
- unsure
- vscode-runner
- n8n
- cleanuparr
- home-assistant-custom-lovelace-modules.advanced-camera-card
- jekyll
- jsonnet
- pana
- tuliprox
- bazarr
- caelestia-cli
- caelestia-shell
- serverpod_cli
- r2modman
- bitwarden-desktop
- vikunja-desktop
- voicevox
- rustdesk-flutter
- zammad
- glitchtip
- gitlab-ee
- gitlab
- mealie
- quarkdown
- paperless-ngx

---

Error logs: `aarch64-linux`

mono_repo
<pre>Using versionCheckHook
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

dart_frog_cli
<pre>Using versionCheckHook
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

webdev
<pre>Using versionCheckHook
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

jaspr_cli
<pre>Using versionCheckHook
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

gitbutler
<pre>   8    8 | ├╯
   9    9 | ┊
  10      - ┊● d4cb681 (upstream: origin/main) 2 new commits (checked 0 seconds ago)
       10 + ┊● d4cb681 (upstream: origin/main) 2 new commits (checked 1 seconds ago)
  11   11 | ├╯ 0dc3733 (common base) 2000-01-02 add M
  12   12 |
  13   13 | Hint: origin/main moved ahead; run `but pull` to update the workspace
  14   14 | Hint: branches marked `(merged upstream)` have landed; run `but pull` to remove them, or start new work on another branch

Update with SNAPSHOTS=overwrite

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::pull::pull_check_uses_workspace_dry_run_for_partial_stack

test result: FAILED. 678 passed; 1 failed; 2 ignored; 0 measured; 18 filtered out; finished in 48.13s

error: test failed, to rerun pass `-p but --test but`</pre>
