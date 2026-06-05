From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lean4: update leanPackages and lean4 4.29.0/1 -> 4.30.0
Date: Fri, 05 Jun 2026 04:51:31 +0000
Message-ID: <526718.c4628310535@nixpkgs.nixlore.dev>
In-Reply-To: <526718@nixpkgs.nixlore.dev>
References: <526718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526718#issuecomment-4628310535
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526718`
Commit: [`a26b66330f6fa572e7005ee2a1eb031093456e6e`](https://github.com/NixOS/nixpkgs/commit/a26b66330f6fa572e7005ee2a1eb031093456e6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a26b66330f6fa572e7005ee2a1eb031093456e6e..pull/526718/head))
Merge: [`e404cb3e2372caf525d82cfcd63ce726dcc127f2`](https://github.com/NixOS/nixpkgs/commit/e404cb3e2372caf525d82cfcd63ce726dcc127f2)

Logs: https://github.com/nadja-y/nixpkgs-review-gha/actions/runs/26994277397

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- lean4
- leanPackages.Cli
- leanPackages.LeanSearchClient
- leanPackages.Qq
- leanPackages.aesop
- leanPackages.batteries
- leanPackages.importGraph
- leanPackages.lean4
- leanPackages.mathlib
- leanPackages.plausible
- leanPackages.proofwidgets
- tests.lake.weak-minimax

  :white_check_mark: 1 package built:

- leangz

---

lean4
<pre>- Init:static
- Init:static
- Leanc:static
- LeanChecker:static
- Std:static
- Std:static
- LeanIR:static
- Lake:static
- Lake:static
- LakeMain:static
- Lean:static
- Lean:static
error: build failed
make[6]: *** [/nix/build/nix-8365-1278125509/source/build/stage1/stdlib.make:57: Init] Error 1
make[5]: *** [CMakeFiles/make_stdlib.dir/build.make:70: CMakeFiles/make_stdlib] Error 2
make[4]: *** [CMakeFiles/Makefile2:485: CMakeFiles/make_stdlib.dir/all] Error 2
make[3]: *** [Makefile:146: all] Error 2
make[2]: *** [CMakeFiles/stage1.dir/build.make:95: stage1-prefix/src/stage1-stamp/stage1-build] Error 2
make[1]: *** [CMakeFiles/Makefile2:172: CMakeFiles/stage1.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
