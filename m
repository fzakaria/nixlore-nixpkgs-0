From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-bin: 3.13.0 -> 3.14.0
Date: Tue, 17 Nov 2026 21:15:41 +0000
Message-ID: <555016.c6961228381@nixpkgs.nixlore.dev>
In-Reply-To: <555016@nixpkgs.nixlore.dev>
References: <555016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555016#issuecomment-6961228381
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555016`
Commit: `571c73c3926af53800ac0e5ec844730976ce9002`

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- redisinsight

  ❌ 8 packages failed to build:

- mono_repo
- dart_frog_cli
- vikunja
- jaspr_cli
- webdev
- tuliprox
- gitbutler
- vikunja-desktop

  ✅ 49 packages built:

- dart-bin
- dart (dart-source)
- dart-sass
- protoc-gen-dart
- materia-theme-transparent
- homer
- gradient-frontend
- adw-gtk3
- peertube
- domine
- misskey
- melos
- home-assistant-custom-lovelace-modules.advanced-camera-card
- n8n
- cleanuparr
- shopware-cli
- jekyll
- jsonnet
- unsure
- vaultwarden-webvault
- vscode-runner
- fvm
- quartoMinimal
- pana
- cosmic-settings-daemon
- serverpod_cli
- caelestia-cli
- bazarr
- bitwarden-desktop
- r2modman
- bitfocus-companion
- caelestia-shell
- mealie
- voicevox
- glitchtip
- duplicati
- rustdesk-flutter
- zammad
- quarkdown
- quarto
- rstudio-server
- rstudioServerWrapper
- rstudio
- rstudioWrapper
- python314Packages.otter-grader
- gitlab-ee
- gitlab
- paperless-ngx
- python313Packages.otter-grader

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

tuliprox
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (2708) panicked at /build/tuliprox-3.2.0-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config:
  pkg-config exited with status code 1
  &gt; PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  The PKG_CONFIG_PATH environment variable is not set.

  HINT: if you have installed the library, try setting PKG_CONFIG_PATH to the directory containing `libzstd.pc`.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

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

test result: FAILED. 678 passed; 1 failed; 2 ignored; 0 measured; 18 filtered out; finished in 55.14s

error: test failed, to rerun pass `-p but --test but`</pre>
