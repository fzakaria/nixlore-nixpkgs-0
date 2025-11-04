From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] television: 0.11.9 -> 0.13.2
Date: Tue, 04 Nov 2025 05:51:45 +0000
Message-ID: <432294.c3484023373@nixpkgs.nixlore.dev>
In-Reply-To: <432294@nixpkgs.nixlore.dev>
References: <432294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432294#issuecomment-3484023373
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432294`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/19059094095

---
### `x86_64-linux`

  :x: 1 package failed to build:

- television

---

Error logs: `x86_64-linux`

television
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/television-0.13.2-vendor/Cargo.lock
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
  television@0.13.2 requires rustc 1.87
  television@0.13.2 requires rustc 1.87
  television@0.13.2 requires rustc 1.87
  television@0.13.2 requires rustc 1.87
</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- television

---

Error logs: `aarch64-linux`

television
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/television-0.13.2-vendor/Cargo.lock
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
  television@0.13.2 requires rustc 1.87
  television@0.13.2 requires rustc 1.87
  television@0.13.2 requires rustc 1.87
  television@0.13.2 requires rustc 1.87
</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- television

---

Error logs: `x86_64-darwin`

television
<pre>source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-15707-2888902380/source/Cargo.lock and /nix/build/nix-15707-2888902380/television-0.13.2-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target x86_64-apple-darwin --offline --profile release
error: rustc 1.86.0 is not supported by the following packages:
  television@0.13.2 requires rustc 1.87
  television@0.13.2 requires rustc 1.87
  television@0.13.2 requires rustc 1.87
  television@0.13.2 requires rustc 1.87
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- television

---

Error logs: `aarch64-darwin`

television
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-5261-794922259/source/Cargo.lock and /nix/build/nix-5261-794922259/television-0.13.2-vendor/Cargo.lock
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
  television@0.13.2 requires rustc 1.87
  television@0.13.2 requires rustc 1.87
  television@0.13.2 requires rustc 1.87
  television@0.13.2 requires rustc 1.87
</pre>
