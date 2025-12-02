From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] hyperfine: 1.19.0 -> 1.20.0
Date: Tue, 02 Dec 2025 01:10:29 +0000
Message-ID: <466997.c3599662913@nixpkgs.nixlore.dev>
In-Reply-To: <466997@nixpkgs.nixlore.dev>
References: <466997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466997#issuecomment-3599662913
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466997`
Commit: [`d9510de3067849492cb0d4a05580185803c16d52`](https://github.com/NixOS/nixpkgs/commit/d9510de3067849492cb0d4a05580185803c16d52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9510de3067849492cb0d4a05580185803c16d52..pull/466997/head))
Merge: [`3ac59cd27b2b50e1007d328a9b9c49c7f1d8fdd3`](https://github.com/NixOS/nixpkgs/commit/3ac59cd27b2b50e1007d328a9b9c49c7f1d8fdd3)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19843005634

---
### `x86_64-linux`

  :x: 1 package failed to build:

- hyperfine

---

Error logs: `x86_64-linux`

hyperfine
<pre>Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/hyperfine-1.20.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
error: rustc 1.86.0 is not supported by the following packages:
  hyperfine@1.20.0 requires rustc 1.88.0
  hyperfine@1.20.0 requires rustc 1.88.0
  hyperfine@1.20.0 requires rustc 1.88.0
</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hyperfine

---

Error logs: `aarch64-linux`

hyperfine
<pre>Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/hyperfine-1.20.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target aarch64-unknown-linux-gnu --offline --profile release
error: rustc 1.86.0 is not supported by the following packages:
  hyperfine@1.20.0 requires rustc 1.88.0
  hyperfine@1.20.0 requires rustc 1.88.0
  hyperfine@1.20.0 requires rustc 1.88.0
</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hyperfine

---

Error logs: `x86_64-darwin`

hyperfine
<pre>unpacking source archive /nix/store/zwg2vlsc2pf7g5gi7kdvj4l8zpzp5cbn-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-4080-3238239640/source/Cargo.lock and /nix/build/nix-4080-3238239640/hyperfine-1.20.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target x86_64-apple-darwin --offline --profile release
error: rustc 1.86.0 is not supported by the following packages:
  hyperfine@1.20.0 requires rustc 1.88.0
  hyperfine@1.20.0 requires rustc 1.88.0
  hyperfine@1.20.0 requires rustc 1.88.0
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hyperfine

---

Error logs: `aarch64-darwin`

hyperfine
<pre>Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-7366-2088375990/source/Cargo.lock and /nix/build/nix-7366-2088375990/hyperfine-1.20.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target aarch64-apple-darwin --offline --profile release
error: rustc 1.86.0 is not supported by the following packages:
  hyperfine@1.20.0 requires rustc 1.88.0
  hyperfine@1.20.0 requires rustc 1.88.0
  hyperfine@1.20.0 requires rustc 1.88.0
</pre>
