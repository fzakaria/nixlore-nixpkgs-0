From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] servo: 0.0.6 -> 0.1.0
Date: Mon, 13 Apr 2026 18:01:15 +0000
Message-ID: <509609.c4238544651@nixpkgs.nixlore.dev>
In-Reply-To: <509609@nixpkgs.nixlore.dev>
References: <509609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509609#issuecomment-4238544651
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#509609](https://github.com/NixOS/nixpkgs/pull/509609)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509609`
Commit: [`4485f26dce2d5c62b63d11f89650df9f38fa62a9`](https://github.com/NixOS/nixpkgs/commit/4485f26dce2d5c62b63d11f89650df9f38fa62a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4485f26dce2d5c62b63d11f89650df9f38fa62a9..pull/509609/head))
Merge: [`ca36a12de061e173872905e857cceb2749013419`](https://github.com/NixOS/nixpkgs/commit/ca36a12de061e173872905e857cceb2749013419)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/24355901312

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
