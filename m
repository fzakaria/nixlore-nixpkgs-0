From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] beamPackages.mixRelease: refactor phases into hooks
Date: Tue, 22 Sep 2026 13:32:27 +0000
Message-ID: <563431.c5777464015@nixpkgs.nixlore.dev>
In-Reply-To: <563431@nixpkgs.nixlore.dev>
References: <563431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563431#issuecomment-5777464015
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563431 --additional-package pleroma.tests --additional-package mobilizon.tests`
Commit: `392d5220015f553dacc84d79c25d807162959e00`

---
### `x86_64-linux`

  ✅ 2 tests built:

- mobilizon.tests.mobilizon
- pleroma.tests.pleroma

  ✅ 68 packages built:

- beam27Packages.mixEscriptSetupHook (beam28Packages.mixEscriptSetupHook, beam29Packages.mixEscriptSetupHook, beamMinimal27Packages.mixEscriptSetupHook, beamMinimal28Packages.mixEscriptSetupHook, beamMinimal29Packages.mixEscriptSetupHook)
- beam27Packages.mixReleaseSetupHook (beam28Packages.mixReleaseSetupHook, beam29Packages.mixReleaseSetupHook, beamMinimal27Packages.mixReleaseSetupHook, beamMinimal28Packages.mixReleaseSetupHook, beamMinimal29Packages.mixReleaseSetupHook)
- beam27Packages.mixAppConfigPatchHook (beam28Packages.mixAppConfigPatchHook, beam29Packages.mixAppConfigPatchHook, beamMinimal27Packages.mixAppConfigPatchHook, beamMinimal28Packages.mixAppConfigPatchHook, beamMinimal29Packages.mixAppConfigPatchHook)
- beam27Packages.beamCopySourceHook (beam29Packages.beamCopySourceHook, beam28Packages.beamCopySourceHook, beamMinimal27Packages.beamCopySourceHook, beamMinimal28Packages.beamCopySourceHook, beamMinimal29Packages.beamCopySourceHook)
- beam28Packages.mixBuildDirHook (beam27Packages.mixBuildDirHook, beam29Packages.mixBuildDirHook, beamMinimal27Packages.mixBuildDirHook, beamMinimal28Packages.mixBuildDirHook, beamMinimal29Packages.mixBuildDirHook)
- beam28Packages.mixDepsCompileHook (beam27Packages.mixDepsCompileHook, beam29Packages.mixDepsCompileHook, beamMinimal27Packages.mixDepsCompileHook, beamMinimal28Packages.mixDepsCompileHook, beamMinimal29Packages.mixDepsCompileHook)
- beam28Packages.mixFodDepsSetupHook (beam27Packages.mixFodDepsSetupHook, beam29Packages.mixFodDepsSetupHook, beamMinimal27Packages.mixFodDepsSetupHook, beamMinimal28Packages.mixFodDepsSetupHook, beamMinimal29Packages.mixFodDepsSetupHook)
- beam28Packages.mixNixDepsSetupHook (beam27Packages.mixNixDepsSetupHook, beam29Packages.mixNixDepsSetupHook, beamMinimal27Packages.mixNixDepsSetupHook, beamMinimal28Packages.mixNixDepsSetupHook, beamMinimal29Packages.mixNixDepsSetupHook)
- beam28Packages.rebarDevendorPatchHook (beam27Packages.rebarDevendorPatchHook, beam29Packages.rebarDevendorPatchHook, beamMinimal27Packages.rebarDevendorPatchHook, beamMinimal28Packages.rebarDevendorPatchHook, beamMinimal29Packages.rebarDevendorPatchHook)
- akkoma
- beam28Packages.rebar3-nix
- beam29Packages.pc
- beam29Packages.rebar3-nix
- beam28Packages.pc
- beam29Packages.rebar3-proper
- beamMinimal27Packages.elvis-erlang
- beam28Packages.expert
- beamMinimal27Packages.lfe
- beamMinimal27Packages.livebook
- beamMinimal27Packages.pc
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- beamMinimal27Packages.expert
- beamMinimal28Packages.expert
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.elvis-erlang
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal28Packages.lfe
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.lfe
- beamMinimal29Packages.livebook
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- beamMinimal29Packages.expert
- beam27Packages.elvis-erlang
- beam27Packages.livebook
- elvis-erlang (beam28Packages.elvis-erlang)
- beam27Packages.ex_doc
- beam27Packages.expert
- ejabberd
- firezone-server-api
- firezone-server (firezone-server-domain)
- paseo-relay
- plausible
- protoc-gen-elixir
- firezone-server-web
- beam28Packages.lfe
- beam27Packages.pc
- mobilizon
- beam27Packages.rebar3-proper
- beam28Packages.ex_doc
- beam28Packages.livebook
- pinchflat
- beam29Packages.ex_doc
- pleroma
- beam29Packages.lfe
- beam28Packages.rebar3-proper
- beam29Packages.livebook
- beam27Packages.rebar3-nix
- beam29Packages.elvis-erlang
- beam27Packages.lfe
- beam29Packages.expert
