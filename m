From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport 25.11] macaulay2: init at 1.26.05
Date: Wed, 13 May 2026 23:21:47 +0000
Message-ID: <519886.c4445941763@nixpkgs.nixlore.dev>
In-Reply-To: <519886@nixpkgs.nixlore.dev>
References: <519886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519886#issuecomment-4445941763
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519886 -p macaulay2.tests.core -p macaulay2.tests.all-packages`
Commit: [`a2f6c4d02960badabe823279836ef955687f3b0c`](https://github.com/NixOS/nixpkgs/commit/a2f6c4d02960badabe823279836ef955687f3b0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2f6c4d02960badabe823279836ef955687f3b0c..pull/519886/head))
Merge: [`cf11fe91470763b3d207d0d8479a7df798cb9e69`](https://github.com/NixOS/nixpkgs/commit/cf11fe91470763b3d207d0d8479a7df798cb9e69)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/25828287888

---
### `x86_64-linux`

  :x: 1 package failed to build:

- macaulay2.tests.all-packages

  :white_check_mark: 1 package built:

- macaulay2.tests.core

---

Error logs: `x86_64-linux`

macaulay2.tests.all-packages
<pre> -- capturing check(14, &quot;WittVectors&quot;)        -- .506632s elapsed
 -- capturing check(15, &quot;WittVectors&quot;)        -- .247454s elapsed
 -- capturing check(16, &quot;WittVectors&quot;)        -- .236019s elapsed
 -- capturing check(17, &quot;WittVectors&quot;)        -- .789336s elapsed
 -- capturing check(18, &quot;WittVectors&quot;)        -- 4.12267s elapsed
 -- capturing check(19, &quot;WittVectors&quot;)        -- .364094s elapsed
 -- capturing check(20, &quot;WittVectors&quot;)        -- .191423s elapsed
 -- capturing check(21, &quot;WittVectors&quot;)        -- .359268s elapsed
 -- capturing check(22, &quot;WittVectors&quot;)        -- 1.75041s elapsed
 -- capturing check(23, &quot;WittVectors&quot;)        -- .670433s elapsed
 -- capturing check(24, &quot;WittVectors&quot;)        -- 28.6119s elapsed
 -- capturing check(25, &quot;WittVectors&quot;)        -- .636685s elapsed
 -- capturing check(26, &quot;WittVectors&quot;)        -- 13.7057s elapsed
 -- capturing check(27, &quot;WittVectors&quot;)        -- .200108s elapsed

XML
===
 -- capturing check(0, &quot;XML&quot;)                 -- .177992s elapsed

 -- package(s) with failing tests: AllMarkovBases, BernsteinSato, Binomials, FourTiTwo, GKMVarieties, HolonomicSystems, MatchingFields, PhylogeneticTrees, Quasidegrees, ReactionNetworks, WeylAlgebras</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- macaulay2.tests.all-packages

  :white_check_mark: 1 package built:

- macaulay2.tests.core

---

Error logs: `aarch64-linux`

macaulay2.tests.all-packages
<pre> -- capturing check(14, &quot;WittVectors&quot;)        -- .590091s elapsed
 -- capturing check(15, &quot;WittVectors&quot;)        -- .285631s elapsed
 -- capturing check(16, &quot;WittVectors&quot;)        -- .26939s elapsed
 -- capturing check(17, &quot;WittVectors&quot;)        -- .907249s elapsed
 -- capturing check(18, &quot;WittVectors&quot;)        -- 4.87218s elapsed
 -- capturing check(19, &quot;WittVectors&quot;)        -- .412287s elapsed
 -- capturing check(20, &quot;WittVectors&quot;)        -- .214628s elapsed
 -- capturing check(21, &quot;WittVectors&quot;)        -- .406892s elapsed
 -- capturing check(22, &quot;WittVectors&quot;)        -- 2.03567s elapsed
 -- capturing check(23, &quot;WittVectors&quot;)        -- .776159s elapsed
 -- capturing check(24, &quot;WittVectors&quot;)        -- 37.1896s elapsed
 -- capturing check(25, &quot;WittVectors&quot;)        -- .722416s elapsed
 -- capturing check(26, &quot;WittVectors&quot;)        -- 16.073s elapsed
 -- capturing check(27, &quot;WittVectors&quot;)        -- .227558s elapsed

XML
===
 -- capturing check(0, &quot;XML&quot;)                 -- .197878s elapsed

 -- package(s) with failing tests: AllMarkovBases, BernsteinSato, Binomials, DeterminantalRepresentations, FourTiTwo, GKMVarieties, HolonomicSystems, MatchingFields, PhylogeneticTrees, Quasidegrees, ReactionNetworks, WeylAlgebras</pre>
