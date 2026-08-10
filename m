From: "GBHU753" <GBHU753@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: 0-unstable-2025-05-15 -> 0-unstable-2026-07-19
Date: Mon, 10 Aug 2026 12:33:01 +0000
Message-ID: <542537.c5240297297@nixpkgs.nixlore.dev>
In-Reply-To: <542537@nixpkgs.nixlore.dev>
References: <542537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542537#issuecomment-5240297297
X-GitHub-Login: GBHU753
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542537`
Commit: `41934d7b661cfa5c8e8d6841d00daa6b14492677`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- ioquake3
- quake3arena
- quake3arena-hires
- quake3demo
- quake3demo-hires
- tests.config-nix-unit

---

ioquake3
<pre>-- Installing: /nix/store/h33icprdl1c7x0fkbkhk28hgyz57qs70-ioquake3-0-unstable-2026-07-09/share/ioquake3/baseq3/qagame.dylib
-- Installing: /nix/store/h33icprdl1c7x0fkbkhk28hgyz57qs70-ioquake3-0-unstable-2026-07-09/share/ioquake3/baseq3/ui.dylib
-- Installing: /nix/store/h33icprdl1c7x0fkbkhk28hgyz57qs70-ioquake3-0-unstable-2026-07-09/share/ioquake3/missionpack/cgame.dylib
-- Installing: /nix/store/h33icprdl1c7x0fkbkhk28hgyz57qs70-ioquake3-0-unstable-2026-07-09/share/ioquake3/missionpack/qagame.dylib
-- Installing: /nix/store/h33icprdl1c7x0fkbkhk28hgyz57qs70-ioquake3-0-unstable-2026-07-09/share/ioquake3/missionpack/ui.dylib

Builder called die: Cannot wrap &#x27;/nix/store/h33icprdl1c7x0fkbkhk28hgyz57qs70-ioquake3-0-unstable-2026-07-09/share/ioquake3/ioquake3&#x27; because it does not exist
Backtrace:
10 assertExecutable /nix/store/nmdbygylq7z9s23wdv0dr95jjam5riyl-make-binary-wrapper-hook/nix-support/setup-hook
49 makeBinaryWrapper /nix/store/nmdbygylq7z9s23wdv0dr95jjam5riyl-make-binary-wrapper-hook/nix-support/setup-hook
42 makeWrapper /nix/store/nmdbygylq7z9s23wdv0dr95jjam5riyl-make-binary-wrapper-hook/nix-support/setup-hook
276 _callImplicitHook /nix/store/gdi7ks4mqz7kfgaikfj1ry6r94bvnwa7-stdenv-darwin/setup
289 _eval /nix/store/gdi7ks4mqz7kfgaikfj1ry6r94bvnwa7-stdenv-darwin/setup
228 runHook /nix/store/gdi7ks4mqz7kfgaikfj1ry6r94bvnwa7-stdenv-darwin/setup
1618 installPhase /nix/store/gdi7ks4mqz7kfgaikfj1ry6r94bvnwa7-stdenv-darwin/setup
1778 runPhase /nix/store/gdi7ks4mqz7kfgaikfj1ry6r94bvnwa7-stdenv-darwin/setup
1833 genericBuild /nix/store/gdi7ks4mqz7kfgaikfj1ry6r94bvnwa7-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

tests.config-nix-unit
<pre>          108|           args&#x27;

       … in the right operand of the update (//) operator
         at /nix/store/c7c24dzxyxjn29nsdd22235303s3z0nx-source/pkgs/stdenv/booter.nix:90:48:
           89|     # for the final stage.
           90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
             |                                                ^
           91|   ) (lib.lists.reverseList stageFuns);

       … while evaluating the option `allowUnfree&#x27;:

       … while evaluating definitions from `nixpkgs.config&#x27;:

       (stack trace truncated; use &#x27;--show-trace&#x27; to show the full, detailed trace)

       error: infinite recursion encountered

😢 7/8 successful
error: Tests failed</pre>
