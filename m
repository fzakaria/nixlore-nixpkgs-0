From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] mprisence: 1.2.10 -> 1.2.13
Date: Sat, 15 Nov 2025 18:56:04 +0000
Message-ID: <462004.c3536776016@nixpkgs.nixlore.dev>
In-Reply-To: <462004@nixpkgs.nixlore.dev>
References: <462004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462004#issuecomment-3536776016
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462004`
Commit: [`9450229c6f9f37845f44b08ae4ce46c7c1943a0d`](https://github.com/NixOS/nixpkgs/commit/9450229c6f9f37845f44b08ae4ce46c7c1943a0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9450229c6f9f37845f44b08ae4ce46c7c1943a0d..pull/462004/head))
Merge: [`e0b17419e2b82ed4671d40d9e454ee68406e3a61`](https://github.com/NixOS/nixpkgs/commit/e0b17419e2b82ed4671d40d9e454ee68406e3a61)

Logs: https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/19393968069

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mprisence

---

Error logs: `x86_64-linux`

mprisence
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/mprisence-1.2.13-vendor/Cargo.lock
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
  smol_str@0.3.4 requires rustc 1.89
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.86.0
</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mprisence

---

Error logs: `aarch64-linux`

mprisence
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/mprisence-1.2.13-vendor/Cargo.lock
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
  smol_str@0.3.4 requires rustc 1.89
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.86.0
</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mprisence

---

Error logs: `x86_64-darwin`

mprisence
<pre>source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-12593-4007531801/source/Cargo.lock and /nix/build/nix-12593-4007531801/mprisence-1.2.13-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target x86_64-apple-darwin --offline --profile release
error: rustc 1.86.0 is not supported by the following package:
  smol_str@0.3.4 requires rustc 1.89
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.86.0
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mprisence

---

Error logs: `aarch64-darwin`

mprisence
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-15092-2350633965/source/Cargo.lock and /nix/build/nix-15092-2350633965/mprisence-1.2.13-vendor/Cargo.lock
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
  smol_str@0.3.4 requires rustc 1.89
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.86.0
</pre>
