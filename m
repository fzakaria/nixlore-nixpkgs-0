From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport 25.11] macaulay2: init at 1.26.05
Date: Wed, 13 May 2026 23:49:05 +0000
Message-ID: <519886.c4446086291@nixpkgs.nixlore.dev>
In-Reply-To: <519886@nixpkgs.nixlore.dev>
References: <519886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519886#issuecomment-4446086291
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 519886 -p macaulay2.tests.core -p macaulay2.tests.all-packages` Commit: [`a2f6c4d02960badabe823279836ef955687f3b0c`](https://github.com/NixOS/nixpkgs/commit/a2f6c4d02960badabe823279836ef955687f3b0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2f6c4d02960badabe823279836ef955687f3b0c..pull/519886/head)) Merge: [`cf11fe91470763b3d207d0d8479a7df798cb9e69`](https://github.com/NixOS/nixpkgs/commit/cf11fe91470763b3d207d0d8479a7df798cb9e69)
> 
> Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/25828287888
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> 
>     * macaulay2.tests.all-packages
> 
> 
> ✅ 1 package built:
> 
> 
> Error logs: `x86_64-linux`
> macaulay2.tests.all-packages
> 
>  -- capturing check(14, "WittVectors")        -- .506632s elapsed
>  -- capturing check(15, "WittVectors")        -- .247454s elapsed
>  -- capturing check(16, "WittVectors")        -- .236019s elapsed
>  -- capturing check(17, "WittVectors")        -- .789336s elapsed
>  -- capturing check(18, "WittVectors")        -- 4.12267s elapsed
>  -- capturing check(19, "WittVectors")        -- .364094s elapsed
>  -- capturing check(20, "WittVectors")        -- .191423s elapsed
>  -- capturing check(21, "WittVectors")        -- .359268s elapsed
>  -- capturing check(22, "WittVectors")        -- 1.75041s elapsed
>  -- capturing check(23, "WittVectors")        -- .670433s elapsed
>  -- capturing check(24, "WittVectors")        -- 28.6119s elapsed
>  -- capturing check(25, "WittVectors")        -- .636685s elapsed
>  -- capturing check(26, "WittVectors")        -- 13.7057s elapsed
>  -- capturing check(27, "WittVectors")        -- .200108s elapsed
> # XML
> 
> -- capturing check(0, "XML")                 -- .177992s elapsed
> 
> -- package(s) with failing tests: AllMarkovBases, BernsteinSato, Binomials, FourTiTwo, GKMVarieties, HolonomicSystems, MatchingFields, PhylogeneticTrees, Quasidegrees, ReactionNetworks, WeylAlgebras
> 
> ### `aarch64-linux`
> ❌ 1 package failed to build:
> 
> 
> ✅ 1 package built:
> 
> 
> Error logs: `aarch64-linux`

@alejo7797 It looks like none of the checks can find `4ti2`.  Are the `passthru` tests using the wrapped `M2` executable?
