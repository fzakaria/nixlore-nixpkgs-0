From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] beamPackages.mixRelease: refactor phases into hooks
Date: Tue, 22 Sep 2026 15:55:07 +0000
Message-ID: <563431.c5779644736@nixpkgs.nixlore.dev>
In-Reply-To: <563431@nixpkgs.nixlore.dev>
References: <563431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563431#issuecomment-5779644736
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563431 --additional-package pleroma.tests --additional-package mobilizon.tests --additional-package plausible.tests`
Commit: `6dd5adf4e7153735be369a6aedf8a4785d499e71`

---
### `x86_64-linux`

  ✅ 4 tests built:

- plausible.tests.declarative-admin-user
- plausible.tests.basic
- mobilizon.tests.mobilizon
- pleroma.tests.pleroma

  ✅ 68 packages built:

- beam27Packages.mixEscriptSetupHook (beam28Packages.mixEscriptSetupHook, beam29Packages.mixEscriptSetupHook, beamMinimal27Packages.mixEscriptSetupHook, beamMinimal28Packages.mixEscriptSetupHook, beamMinimal29Packages.mixEscriptSetupHook)
- beam27Packages.mixNixDepsSetupHook (beam28Packages.mixNixDepsSetupHook, beam29Packages.mixNixDepsSetupHook, beamMinimal27Packages.mixNixDepsSetupHook, beamMinimal28Packages.mixNixDepsSetupHook, beamMinimal29Packages.mixNixDepsSetupHook)
- beam28Packages.mixAppConfigPatchHook (beam27Packages.mixAppConfigPatchHook, beam29Packages.mixAppConfigPatchHook, beamMinimal27Packages.mixAppConfigPatchHook, beamMinimal28Packages.mixAppConfigPatchHook, beamMinimal29Packages.mixAppConfigPatchHook)
- beam28Packages.mixBuildDirHook (beam27Packages.mixBuildDirHook, beam29Packages.mixBuildDirHook, beamMinimal27Packages.mixBuildDirHook, beamMinimal28Packages.mixBuildDirHook, beamMinimal29Packages.mixBuildDirHook)
- beam28Packages.mixDepsCompileHook (beam27Packages.mixDepsCompileHook, beam29Packages.mixDepsCompileHook, beamMinimal27Packages.mixDepsCompileHook, beamMinimal28Packages.mixDepsCompileHook, beamMinimal29Packages.mixDepsCompileHook)
- beam28Packages.mixFodDepsSetupHook (beam27Packages.mixFodDepsSetupHook, beam29Packages.mixFodDepsSetupHook, beamMinimal27Packages.mixFodDepsSetupHook, beamMinimal28Packages.mixFodDepsSetupHook, beamMinimal29Packages.mixFodDepsSetupHook)
- beam28Packages.mixReleaseSetupHook (beam27Packages.mixReleaseSetupHook, beam29Packages.mixReleaseSetupHook, beamMinimal27Packages.mixReleaseSetupHook, beamMinimal28Packages.mixReleaseSetupHook, beamMinimal29Packages.mixReleaseSetupHook)
- beam27Packages.beamCopySourceHook (beam29Packages.beamCopySourceHook, beam28Packages.beamCopySourceHook, beamMinimal27Packages.beamCopySourceHook, beamMinimal28Packages.beamCopySourceHook, beamMinimal29Packages.beamCopySourceHook)
- beam27Packages.rebarDevendorPatchHook (beam28Packages.rebarDevendorPatchHook, beam29Packages.rebarDevendorPatchHook, beamMinimal27Packages.rebarDevendorPatchHook, beamMinimal28Packages.rebarDevendorPatchHook, beamMinimal29Packages.rebarDevendorPatchHook)
- akkoma
- beam27Packages.livebook
- beam29Packages.rebar3-proper
- beam29Packages.elvis-erlang
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.expert
- beamMinimal27Packages.lfe
- beamMinimal27Packages.livebook
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar3-nix
- beam28Packages.expert
- beamMinimal27Packages.rebar3-proper
- beam27Packages.elvis-erlang
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.lfe
- beamMinimal28Packages.elvis-erlang
- livebook (beamMinimal28Packages.livebook)
- beamMinimal27Packages.ex_doc
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.lfe
- beamMinimal29Packages.livebook
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- beamMinimal28Packages.expert
- beam29Packages.rebar3-nix
- beam29Packages.expert
- elvis-erlang (beam28Packages.elvis-erlang)
- firezone-server-api
- firezone-server (firezone-server-domain)
- firezone-server-web
- paseo-relay
- ejabberd
- beam27Packages.lfe
- plausible
- beam28Packages.ex_doc
- protoc-gen-elixir
- beam29Packages.lfe
- beam27Packages.rebar3-nix
- beam27Packages.ex_doc
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam27Packages.rebar3-proper
- beam28Packages.pc
- beam29Packages.ex_doc
- beam27Packages.expert
- beam27Packages.pc
- beam28Packages.lfe
- beam28Packages.livebook
- beam29Packages.livebook
- beam29Packages.pc
- mobilizon
- pleroma
- pinchflat
