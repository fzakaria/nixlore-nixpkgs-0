From: "savedra1" <savedra1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: 1.1.0 -> 1.2.1
Date: Mon, 30 Mar 2026 20:02:02 +0000
Message-ID: <484504.c4157817973@nixpkgs.nixlore.dev>
In-Reply-To: <484504@nixpkgs.nixlore.dev>
References: <484504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484504#issuecomment-4157817973
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 484504` Commit: [`d4ce9e6e9efab8189b7faab50ba4cc67bced7161`](https://github.com/NixOS/nixpkgs/commit/d4ce9e6e9efab8189b7faab50ba4cc67bced7161) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4ce9e6e9efab8189b7faab50ba4cc67bced7161..pull/484504/head)) Merge: [`48710380d18bd1fcde153c4ab261e93e49464a7e`](https://github.com/NixOS/nixpkgs/commit/48710380d18bd1fcde153c4ab261e93e49464a7e)
> 
> Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/23762846794
> 
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> * clipse-x11
> 
> ✅ 1 package built:
> * clipse
> 
> Error logs: `x86_64-linux`
> clipse-x11
> Running phase: unpackPhase
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking source archive /nix/store/8dzpda368k9nc4swp86h1x90ss8j0wfa-source
> source root is source
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "patchPhase" }
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
> Running phase: configurePhase
> @nix { "action": "setPhase", "phase": "configurePhase" }
> Running phase: buildPhase
> @nix { "action": "setPhase", "phase": "buildPhase" }
> Building subPackage .
> # github.com/go-vgo/robotgo
> vendor/github.com/go-vgo/robotgo/key.go:16:10: fatal error: key/keypress_c.h: No such file or directory
>    16 | #include "key/keypress_c.h"
>       |          ^~~~~~~~~~~~~~~~~~
> compilation terminated.
> ### `aarch64-linux`
> ❌ 1 package failed to build:
> * clipse-x11
> 
> ✅ 1 package built:
> * clipse
> 
> Error logs: `aarch64-linux`
> clipse-x11
> Running phase: unpackPhase
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking source archive /nix/store/8dzpda368k9nc4swp86h1x90ss8j0wfa-source
> source root is source
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "patchPhase" }
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
> Running phase: configurePhase
> @nix { "action": "setPhase", "phase": "configurePhase" }
> Running phase: buildPhase
> @nix { "action": "setPhase", "phase": "buildPhase" }
> Building subPackage .
> # github.com/go-vgo/robotgo
> vendor/github.com/go-vgo/robotgo/key.go:16:10: fatal error: key/keypress_c.h: No such file or directory
>    16 | #include "key/keypress_c.h"
>       |          ^~~~~~~~~~~~~~~~~~
> compilation terminated.
> ### `x86_64-darwin` (sandbox = relaxed)
> ❌ 2 packages failed to build:
> * clipse
> * clipse-x11
> 
> Error logs: `x86_64-darwin`
> clipse
> Running phase: unpackPhase
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking source archive /nix/store/8dzpda368k9nc4swp86h1x90ss8j0wfa-source
> source root is source
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "patchPhase" }
> Running phase: configurePhase
> @nix { "action": "setPhase", "phase": "configurePhase" }
> Running phase: buildPhase
> @nix { "action": "setPhase", "phase": "buildPhase" }
> Building subPackage .
> # github.com/go-vgo/robotgo
> vendor/github.com/go-vgo/robotgo/key.go:16:10: fatal error: 'key/keypress_c.h' file not found
>    16 | #include "key/keypress_c.h"
>       |          ^~~~~~~~~~~~~~~~~~
> 1 error generated.
> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 2 packages failed to build:
> * clipse
> * clipse-x11
> 
> Error logs: `aarch64-darwin`

@drupol Assuming this is only due to missing deps from the `nixpkgs-review-gh` local run? As the package builds succeeded the PR CI checks.
