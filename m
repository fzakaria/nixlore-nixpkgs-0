From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: 0.0.6 -> 0.1.0
Date: Mon, 13 Apr 2026 16:11:39 +0000
Message-ID: <509594.c4237895632@nixpkgs.nixlore.dev>
In-Reply-To: <509594@nixpkgs.nixlore.dev>
References: <509594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509594#issuecomment-4237895632
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#509594](https://github.com/NixOS/nixpkgs/pull/509594)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509594`
Commit: [`72f9a5a94dbaf7108b883c798b577b8966462b4a`](https://github.com/NixOS/nixpkgs/commit/72f9a5a94dbaf7108b883c798b577b8966462b4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72f9a5a94dbaf7108b883c798b577b8966462b4a..pull/509594/head))
Merge: [`2acbd811e025635ca7a8dca78a85f53dff7ff6e6`](https://github.com/NixOS/nixpkgs/commit/2acbd811e025635ca7a8dca78a85f53dff7ff6e6)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/24350629634

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- servo

---
### `aarch64-linux`

  :x: 1 package failed to build:

- servo

---

Error logs: `aarch64-linux`

servo
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wdwy0dqjhjv9vsizll5krxshrqx6ln9y-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/servo-0.1.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target aarch64-unknown-linux-gnu --offline --profile release --features=servo_allocator/use-system-allocator
error: the package &#x27;servoshell&#x27; does not contain this feature: servo_allocator/use-system-allocator</pre>
