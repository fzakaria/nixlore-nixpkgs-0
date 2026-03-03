From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [Backport release-25.11] fresh-editor: init at 0.2.11
Date: Tue, 03 Mar 2026 07:59:22 +0000
Message-ID: <496105.c3989352932@nixpkgs.nixlore.dev>
In-Reply-To: <496105@nixpkgs.nixlore.dev>
References: <496105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496105#issuecomment-3989352932
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#496105](https://github.com/NixOS/nixpkgs/pull/496105)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496105`
Commit: [`e79f05d6590d39d071c62f5c1416582fc8498e3b`](https://github.com/NixOS/nixpkgs/commit/e79f05d6590d39d071c62f5c1416582fc8498e3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e79f05d6590d39d071c62f5c1416582fc8498e3b..pull/496105/head))
Merge: [`c8fa881e3f41a7d1a21ac4366d8112505b584067`](https://github.com/NixOS/nixpkgs/commit/c8fa881e3f41a7d1a21ac4366d8112505b584067)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/22612629963

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fresh-editor

---

Error logs: `x86_64-linux`

fresh-editor
<pre>Validating consistency between /build/source/Cargo.lock and /build/fresh-0.2.11-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
warning: /build/source/Cargo.toml: unused manifest key: profile.release.force-frame-pointers
error: rustc 1.91.1 is not supported by the following packages:
  ratatui-wgpu@0.4.1 requires rustc 1.92.0
  wgpu@28.0.0 requires rustc 1.92
  wgpu@28.0.0 requires rustc 1.92
  wgpu@28.0.0 requires rustc 1.92
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.91.1
</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- fresh-editor

---

Error logs: `aarch64-linux`

fresh-editor
<pre>Validating consistency between /build/source/Cargo.lock and /build/fresh-0.2.11-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target aarch64-unknown-linux-gnu --offline --profile release
warning: /build/source/Cargo.toml: unused manifest key: profile.release.force-frame-pointers
error: rustc 1.91.1 is not supported by the following packages:
  ratatui-wgpu@0.4.1 requires rustc 1.92.0
  wgpu@28.0.0 requires rustc 1.92
  wgpu@28.0.0 requires rustc 1.92
  wgpu@28.0.0 requires rustc 1.92
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.91.1
</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- fresh-editor

---

Error logs: `x86_64-darwin`

fresh-editor
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-3960-1951937830/source/Cargo.lock and /nix/build/nix-3960-1951937830/fresh-0.2.11-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target x86_64-apple-darwin --offline --profile release
warning: /nix/build/nix-3960-1951937830/source/Cargo.toml: unused manifest key: profile.release.force-frame-pointers
error: rustc 1.91.1 is not supported by the following packages:
  ratatui-wgpu@0.4.1 requires rustc 1.92.0
  wgpu@28.0.0 requires rustc 1.92
  wgpu@28.0.0 requires rustc 1.92
  wgpu@28.0.0 requires rustc 1.92
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.91.1
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- fresh-editor

---

Error logs: `aarch64-darwin`

fresh-editor
<pre>Validating consistency between /nix/build/nix-4375-542826237/source/Cargo.lock and /nix/build/nix-4375-542826237/fresh-0.2.11-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target aarch64-apple-darwin --offline --profile release
warning: /nix/build/nix-4375-542826237/source/Cargo.toml: unused manifest key: profile.release.force-frame-pointers
error: rustc 1.91.1 is not supported by the following packages:
  ratatui-wgpu@0.4.1 requires rustc 1.92.0
  wgpu@28.0.0 requires rustc 1.92
  wgpu@28.0.0 requires rustc 1.92
  wgpu@28.0.0 requires rustc 1.92
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.91.1
</pre>

the rustc's version is outdated in release-25.11 for fresh-editor 0.2.11
