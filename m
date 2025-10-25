From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] starship: 1.23.0 -> 1.24.0
Date: Sat, 25 Oct 2025 16:34:50 +0000
Message-ID: <455576.c3446885224@nixpkgs.nixlore.dev>
In-Reply-To: <455576@nixpkgs.nixlore.dev>
References: <455576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455576#issuecomment-3446885224
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455576`
Commit: [`5fd09e1ede77d4b65a27566bee5d8c923b89bc4c`](https://github.com/NixOS/nixpkgs/commit/5fd09e1ede77d4b65a27566bee5d8c923b89bc4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5fd09e1ede77d4b65a27566bee5d8c923b89bc4c..pull/455576/head))
Merge: [`645dc91417503cd901645ea5c5ef44e7dfcb5a7b`](https://github.com/NixOS/nixpkgs/commit/645dc91417503cd901645ea5c5ef44e7dfcb5a7b)

Logs: https://github.com/FlameFlag/nixpkgs-review-gha/actions/runs/18805574017

---
### `x86_64-linux`

  :x: 1 package failed to build:

- starship

---

Error logs: `x86_64-linux`

starship
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/starship-1.24.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
error: rustc 1.86.0 is not supported by the following package:
  home@0.5.12 requires rustc 1.88
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.86.0
</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- starship

---

Error logs: `aarch64-linux`

starship
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/starship-1.24.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target aarch64-unknown-linux-gnu --offline --profile release
error: rustc 1.86.0 is not supported by the following package:
  home@0.5.12 requires rustc 1.88
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.86.0
</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- starship

---

Error logs: `x86_64-darwin`

starship
<pre>source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-15192-3354322274/source/Cargo.lock and /nix/build/nix-15192-3354322274/starship-1.24.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target x86_64-apple-darwin --offline --profile release
error: rustc 1.86.0 is not supported by the following package:
  home@0.5.12 requires rustc 1.88
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.86.0
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- starship

---

Error logs: `aarch64-darwin`

starship
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-7967-124263426/source/Cargo.lock and /nix/build/nix-7967-124263426/starship-1.24.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target aarch64-apple-darwin --offline --profile release
error: rustc 1.86.0 is not supported by the following package:
  home@0.5.12 requires rustc 1.88
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.86.0
</pre>
