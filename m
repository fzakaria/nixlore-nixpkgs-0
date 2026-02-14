From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] [Backport release-25.11] opencode,opencode-desktop: 1.1.14 -> 1.2.1
Date: Sat, 14 Feb 2026 12:05:54 +0000
Message-ID: <490360.c3901793084@nixpkgs.nixlore.dev>
In-Reply-To: <490360@nixpkgs.nixlore.dev>
References: <490360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490360#issuecomment-3901793084
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490360`
Commit: [`89778a7b557eb2b7351b7f0cad7d275bb51a6347`](https://github.com/NixOS/nixpkgs/commit/89778a7b557eb2b7351b7f0cad7d275bb51a6347) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89778a7b557eb2b7351b7f0cad7d275bb51a6347..pull/490360/head))
Merge: [`8439948ef8ae31d7f3b3e83c1a80c62a27d521d4`](https://github.com/NixOS/nixpkgs/commit/8439948ef8ae31d7f3b3e83c1a80c62a27d521d4)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/22016807547

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opencode-desktop

  :white_check_mark: 1 package built:

- opencode

---

Error logs: `x86_64-linux`

opencode-desktop
<pre>    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: function `export_types` is never used
   --&gt; src/lib.rs:528:4
    |
528 | fn export_types(builder: &amp;tauri_specta::Builder&lt;tauri::Wry&gt;) {
    |    ^^^^^^^^^^^^
    |
    = note: `#[warn(dead_code)]` (part of `#[warn(unused)]`) on by default

warning: `opencode-desktop` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 10m 32s
       Built application at: /build/source/target/x86_64-unknown-linux-gnu/release/OpenCode
        Info Patching binary &quot;/build/source/target/x86_64-unknown-linux-gnu/release/OpenCode&quot; for type deb
    Bundling OpenCode_1.2.1_amd64.deb (/build/source/target/x86_64-unknown-linux-gnu/release/bundle/deb/OpenCode_1.2.1_amd64.deb)
    Finished 1 bundle at:
        /build/source/target/x86_64-unknown-linux-gnu/release/bundle/deb/OpenCode_1.2.1_amd64.deb

       Error A public key has been found, but no private key. Make sure to set `TAURI_SIGNING_PRIVATE_KEY` environment variable.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- opencode-desktop

  :white_check_mark: 1 package built:

- opencode

---

Error logs: `aarch64-linux`

opencode-desktop
<pre>    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: function `export_types` is never used
   --&gt; src/lib.rs:528:4
    |
528 | fn export_types(builder: &amp;tauri_specta::Builder&lt;tauri::Wry&gt;) {
    |    ^^^^^^^^^^^^
    |
    = note: `#[warn(dead_code)]` (part of `#[warn(unused)]`) on by default

warning: `opencode-desktop` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 6m 39s
       Built application at: /build/source/target/aarch64-unknown-linux-gnu/release/OpenCode
        Info Patching binary &quot;/build/source/target/aarch64-unknown-linux-gnu/release/OpenCode&quot; for type deb
    Bundling OpenCode_1.2.1_arm64.deb (/build/source/target/aarch64-unknown-linux-gnu/release/bundle/deb/OpenCode_1.2.1_arm64.deb)
    Finished 1 bundle at:
        /build/source/target/aarch64-unknown-linux-gnu/release/bundle/deb/OpenCode_1.2.1_arm64.deb

       Error A public key has been found, but no private key. Make sure to set `TAURI_SIGNING_PRIVATE_KEY` environment variable.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- opencode
- opencode-desktop

---

Error logs: `x86_64-darwin`

opencode
<pre>    &quot;thdxr&quot;,
    &quot;kommander&quot;,
    &quot;jayair&quot;,
    &quot;fwang&quot;,
    &quot;adamdotdevin&quot;,
    &quot;iamdavidhill&quot;,
    &quot;opencode-agent[bot]&quot;,
    &quot;R44VC0RP&quot;
  ]
}
Generated models-snapshot.ts
Loaded 3 migrations
building opencode-darwin-x64
warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:
  https://github.com/oven-sh/bun/releases/download/bun-v1.3.3/bun-darwin-x64-baseline.zip
schema.json
ERROR 2026-02-14T11:57:18 +305ms service=models.dev error=Unable to connect. Is the computer able to access the url? Failed to fetch models.dev
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/bs9zsmj9ghnybwkkznrvvkxjzzd6q0f6-opencode-1.2.1/share/bash-completion/completions/opencode.bash&#x27; does not exist or has zero size</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- opencode
- opencode-desktop

---

Error logs: `aarch64-darwin`

opencode
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/bhg0fhnjcq2v49a7xgfpj0hz32j2rj5j-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }</pre>
