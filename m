From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Fri, 15 May 2026 21:37:36 +0000
Message-ID: <519802.c4463826625@nixpkgs.nixlore.dev>
In-Reply-To: <519802@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#issuecomment-4463826625
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting some strange stuff when building/testing this:
## `nixpkgs-review` result for [#519802](https://github.com/NixOS/nixpkgs/pull/519802)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519802 -p macaulay2.tests.core -p macaulay2.tests.all-packages`
Commit: [`81ac065489a72b1926a37777f35a7535756b5624`](https://github.com/NixOS/nixpkgs/commit/81ac065489a72b1926a37777f35a7535756b5624) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81ac065489a72b1926a37777f35a7535756b5624..pull/519802/head))
Merge: [`5ac0bf06080088b800671bd66a914f485aefd103`](https://github.com/NixOS/nixpkgs/commit/5ac0bf06080088b800671bd66a914f485aefd103)

Logs: https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/25932311156

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- macaulay2.tests.all-packages
- macaulay2.tests.core

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- macaulay2.tests.all-packages
- macaulay2.tests.core

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- macaulay2.tests.all-packages
- macaulay2.tests.core

---

Error logs: `x86_64-darwin`

macaulay2.tests.all-packages
<pre> -- capturing check(14, &quot;WittVectors&quot;)        -- .615915s elapsed
 -- capturing check(15, &quot;WittVectors&quot;)        -- .30191s elapsed
 -- capturing check(16, &quot;WittVectors&quot;)        -- .272317s elapsed
 -- capturing check(17, &quot;WittVectors&quot;)        -- .975539s elapsed
 -- capturing check(18, &quot;WittVectors&quot;)        -- 4.16542s elapsed
 -- capturing check(19, &quot;WittVectors&quot;)        -- .408833s elapsed
 -- capturing check(20, &quot;WittVectors&quot;)        -- .219269s elapsed
 -- capturing check(21, &quot;WittVectors&quot;)        -- .396854s elapsed
 -- capturing check(22, &quot;WittVectors&quot;)        -- 2.40864s elapsed
 -- capturing check(23, &quot;WittVectors&quot;)        -- .697366s elapsed
 -- capturing check(24, &quot;WittVectors&quot;)        -- 43.454s elapsed
 -- capturing check(25, &quot;WittVectors&quot;)        -- .708058s elapsed
 -- capturing check(26, &quot;WittVectors&quot;)        -- 14.6233s elapsed
 -- capturing check(27, &quot;WittVectors&quot;)        -- .231806s elapsed

XML
===
 -- capturing check(0, &quot;XML&quot;)                 -- .301447s elapsed

 -- package(s) with failing tests: ForeignFunctions</pre>

macaulay2.tests.core
<pre> -- capturing check(371, &quot;Core&quot;)              -- .682937s elapsed
 -- running   check(372, &quot;Core&quot;)              -- 8.00695s elapsed
=============================================================================
/nix/store/rmb3052vfl4zj7s2jpxrs1p1x0n8kkqs-macaulay2-1.26.05/share/Macaulay2/Core/tests/release-checklist.m2:1:1-36:27 error:
 --       	rawdoc === null or rawdoc.Description === {}));
 -- -- storing configuration for package MapleInterface in /nix/build/nix-12479-2822119389/.home/Library/Application Support/Macaulay2/init-MapleInterface.m2
 -- -- storing configuration for package Bertini in /nix/build/nix-12479-2822119389/.home/Library/Application Support/Macaulay2/init-Bertini.m2
 -- -- storing configuration for package CharacteristicClasses in /nix/build/nix-12479-2822119389/.home/Library/Application Support/Macaulay2/init-CharacteristicClasses.m2
 -- -- storing configuration for package SRdeformations in /nix/build/nix-12479-2822119389/.home/Library/Application Support/Macaulay2/init-SRdeformations.m2
 -- -- storing configuration for package ConvexInterface in /nix/build/nix-12479-2822119389/.home/Library/Application Support/Macaulay2/init-ConvexInterface.m2
 -- -- storing configuration for package CohomCalg in /nix/build/nix-12479-2822119389/.home/Library/Application Support/Macaulay2/init-CohomCalg.m2
 --
 --
 --  *** out of memory trying to allocate 61625 bytes, exiting ***
 --
=============================================================================
 -- Summary: 1 test(s) failed in package Core:
 -- Test #261.  /nix/store/rmb3052vfl4zj7s2jpxrs1p1x0n8kkqs-macaulay2-1.26.05/share/Macaulay2/Core/tests/release-checklist.m2:1:1-36:27
stdio:1:5:(3):[1]: error: repeat failed tests with:
  check({261}, &quot;Core&quot;)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- macaulay2.tests.all-packages
- macaulay2.tests.core

---

Error logs: `aarch64-darwin`

macaulay2.tests.all-packages
<pre> -- capturing check(14, &quot;WittVectors&quot;)        -- .367266s elapsed
 -- capturing check(15, &quot;WittVectors&quot;)        -- .191067s elapsed
 -- capturing check(16, &quot;WittVectors&quot;)        -- .180824s elapsed
 -- capturing check(17, &quot;WittVectors&quot;)        -- .575759s elapsed
 -- capturing check(18, &quot;WittVectors&quot;)        -- 3.13072s elapsed
 -- capturing check(19, &quot;WittVectors&quot;)        -- .315799s elapsed
 -- capturing check(20, &quot;WittVectors&quot;)        -- .14246s elapsed
 -- capturing check(21, &quot;WittVectors&quot;)        -- .269753s elapsed
 -- capturing check(22, &quot;WittVectors&quot;)        -- 1.42537s elapsed
 -- capturing check(23, &quot;WittVectors&quot;)        -- .502735s elapsed
 -- capturing check(24, &quot;WittVectors&quot;)        -- 33.0905s elapsed
 -- capturing check(25, &quot;WittVectors&quot;)        -- .469035s elapsed
 -- capturing check(26, &quot;WittVectors&quot;)        -- 10.9514s elapsed
 -- capturing check(27, &quot;WittVectors&quot;)        -- .210971s elapsed

XML
===
 -- capturing check(0, &quot;XML&quot;)                 -- .198358s elapsed

 -- package(s) with failing tests: ForeignFunctions</pre>

macaulay2.tests.core
<pre> -- capturing check(371, &quot;Core&quot;)              -- .614935s elapsed
 -- running   check(372, &quot;Core&quot;)              -- 5.21243s elapsed
=============================================================================
/nix/store/10wk39baplxsvrdjcwwix4dkwk0g3nfz-macaulay2-1.26.05/share/Macaulay2/Core/tests/release-checklist.m2:1:1-36:27 error:
 --       	rawdoc === null or rawdoc.Description === {}));
 -- -- storing configuration for package MapleInterface in /nix/build/nix-4935-1271698518/.home/Library/Application Support/Macaulay2/init-MapleInterface.m2
 -- -- storing configuration for package Bertini in /nix/build/nix-4935-1271698518/.home/Library/Application Support/Macaulay2/init-Bertini.m2
 -- -- storing configuration for package CharacteristicClasses in /nix/build/nix-4935-1271698518/.home/Library/Application Support/Macaulay2/init-CharacteristicClasses.m2
 -- -- storing configuration for package SRdeformations in /nix/build/nix-4935-1271698518/.home/Library/Application Support/Macaulay2/init-SRdeformations.m2
 -- -- storing configuration for package ConvexInterface in /nix/build/nix-4935-1271698518/.home/Library/Application Support/Macaulay2/init-ConvexInterface.m2
 -- -- storing configuration for package CohomCalg in /nix/build/nix-4935-1271698518/.home/Library/Application Support/Macaulay2/init-CohomCalg.m2
 --
 --
 --  *** out of memory trying to allocate 22456 bytes, exiting ***
 --
=============================================================================
 -- Summary: 1 test(s) failed in package Core:
 -- Test #261.  /nix/store/10wk39baplxsvrdjcwwix4dkwk0g3nfz-macaulay2-1.26.05/share/Macaulay2/Core/tests/release-checklist.m2:1:1-36:27
stdio:1:5:(3):[1]: error: repeat failed tests with:
  check({261}, &quot;Core&quot;)</pre>

I imagine Core Test #261 failing because it can't allocate 62/22K is just a result of the limitations of the default Github builders, but the [ForeignFunctions error](https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/25932311156/job/76228975901#step:6:21255) is much stranger.  I think it might be that `LD_LIBRARY_PATH` should be `DYLD_LIBRARY_PATH` on Darwin.
