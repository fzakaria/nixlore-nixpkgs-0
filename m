From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] zellij: 0.43.1 -> 0.44.0
Date: Thu, 23 Apr 2026 02:04:22 +0000
Message-ID: <511674.c4301241563@nixpkgs.nixlore.dev>
In-Reply-To: <511674@nixpkgs.nixlore.dev>
References: <511674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511674#issuecomment-4301241563
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511674`
Commit: [`0df05cc74f48a812a8fd40fa1b3b4521d590fef2`](https://github.com/NixOS/nixpkgs/commit/0df05cc74f48a812a8fd40fa1b3b4521d590fef2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0df05cc74f48a812a8fd40fa1b3b4521d590fef2..pull/511674/head))
Merge: [`6ec28331e94de3e6f4b05df7a92691dd97c51f7d`](https://github.com/NixOS/nixpkgs/commit/6ec28331e94de3e6f4b05df7a92691dd97c51f7d)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/24812485568

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- zellij
- zmate

---

Error logs: `x86_64-linux`

zellij
<pre>Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/zellij-0.44.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
error: rustc 1.91.1 is not supported by the following packages:
  zellij@0.44.0 requires rustc 1.92
  zellij@0.44.0 requires rustc 1.92
  zellij@0.44.0 requires rustc 1.92
</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- zellij
- zmate

---

Error logs: `aarch64-linux`

zellij
<pre>Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/zellij-0.44.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target aarch64-unknown-linux-gnu --offline --profile release
error: rustc 1.91.1 is not supported by the following packages:
  zellij@0.44.0 requires rustc 1.92
  zellij@0.44.0 requires rustc 1.92
  zellij@0.44.0 requires rustc 1.92
</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- zellij
- zmate

---

Error logs: `x86_64-darwin`

zellij
<pre>unpacking source archive /nix/store/d558vva66jngib3ahb3fj5xlcn5gsdka-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-4727-1290627382/source/Cargo.lock and /nix/build/nix-4727-1290627382/zellij-0.44.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target x86_64-apple-darwin --offline --profile release
error: rustc 1.91.1 is not supported by the following packages:
  zellij@0.44.0 requires rustc 1.92
  zellij@0.44.0 requires rustc 1.92
  zellij@0.44.0 requires rustc 1.92
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- zellij
- zmate

---

Error logs: `aarch64-darwin`

zellij
<pre>Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-68619-2504406501/source/Cargo.lock and /nix/build/nix-68619-2504406501/zellij-0.44.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target aarch64-apple-darwin --offline --profile release
error: rustc 1.91.1 is not supported by the following packages:
  zellij@0.44.0 requires rustc 1.92
  zellij@0.44.0 requires rustc 1.92
  zellij@0.44.0 requires rustc 1.92
</pre>
