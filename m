From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: 1.26.05->1.26.06
Date: Wed, 10 Jun 2026 18:12:01 +0000
Message-ID: <530398.c4673064653@nixpkgs.nixlore.dev>
In-Reply-To: <530398@nixpkgs.nixlore.dev>
References: <530398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530398#issuecomment-4673064653
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 530398 -p macaulay2.tests`
Commit: [`4212c59d38a23003da12fc8fa7ba229a5b571f1e`](https://github.com/NixOS/nixpkgs/commit/4212c59d38a23003da12fc8fa7ba229a5b571f1e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4212c59d38a23003da12fc8fa7ba229a5b571f1e..pull/530398/head))
Merge: [`b5a40b4f3a9585acedadf03c17f9752e0a1cd9d7`](https://github.com/NixOS/nixpkgs/commit/b5a40b4f3a9585acedadf03c17f9752e0a1cd9d7)

Logs: https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/27286099229

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- macaulay2.tests.all-packages
- macaulay2.tests.core

---

macaulay2.tests.all-packages
<pre> -- capturing check(20, &quot;WittVectors&quot;)        -- .236419s elapsed
 -- capturing check(21, &quot;WittVectors&quot;)        -- .434805s elapsed
 -- capturing check(22, &quot;WittVectors&quot;)        -- 2.1074s elapsed
 -- capturing check(23, &quot;WittVectors&quot;)        -- .79464s elapsed
 -- capturing check(24, &quot;WittVectors&quot;)        -- 3.65908s elapsed
 -- capturing check(25, &quot;WittVectors&quot;)        -- .750214s elapsed
 -- capturing check(26, &quot;WittVectors&quot;)        -- 16.5692s elapsed
 -- capturing check(27, &quot;WittVectors&quot;)        -- .24514s elapsed
 -- capturing check(28, &quot;WittVectors&quot;)        -- .223095s elapsed
 -- capturing check(29, &quot;WittVectors&quot;)        -- .790586s elapsed
 -- capturing check(30, &quot;WittVectors&quot;)        -- .222051s elapsed

XML
===
 -- capturing check(0, &quot;XML&quot;)                 -- .218372s elapsed
 -- capturing check(1, &quot;XML&quot;)                 -- .202638s elapsed
 -- capturing check(2, &quot;XML&quot;)                 -- .203609s elapsed
 -- capturing check(3, &quot;XML&quot;)                 -- .206335s elapsed

 -- package(s) with failing tests: MonodromySolver, MultigradedImplicitization, PolyominoIdeals, StronglyStableIdeals, Tropical, TropicalToric, Valuations</pre>

macaulay2.tests.core
<pre> -- capturing check(374, &quot;Core&quot;)              -- .222729s elapsed
 -- running   check(375, &quot;Core&quot;)              -- .991978s elapsed
=============================================================================
/nix/store/6k4i9cqp32dw0yaykdzcw05zmc04mvfn-macaulay2-1.26.06/share/Macaulay2/Core/tests/schenck-book-3.m2:1:1-18:3 error:
 -- i2 : R=QQ[x,y]
 --
 -- o2 = R
 --
 -- o2 : PolynomialRing
 --
 -- i3 : assert( (I=ideal(x^7-1, y-x^5)) === ideal map((R)^1,(R)^{{-7},{-5}},{{x^7-1, -x^5+y}}) );
 --
 -- i4 : L1 = gfan I
 -- stdio:5:9:(3):[1]: error: found gfan, but version (0.6.2) is too low
 --
=============================================================================
 -- Summary: 1 test(s) failed in package Core:
 -- Test #299.  /nix/store/6k4i9cqp32dw0yaykdzcw05zmc04mvfn-macaulay2-1.26.06/share/Macaulay2/Core/tests/schenck-book-3.m2:1:1-18:3
stdio:1:5:(3):[1]: error: repeat failed tests with:
  check({299}, &quot;Core&quot;)</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- macaulay2.tests.all-packages
- macaulay2.tests.core

---

macaulay2.tests.all-packages
<pre> -- capturing check(20, &quot;WittVectors&quot;)        -- .213308s elapsed
 -- capturing check(21, &quot;WittVectors&quot;)        -- .412538s elapsed
 -- capturing check(22, &quot;WittVectors&quot;)        -- 2.03127s elapsed
 -- capturing check(23, &quot;WittVectors&quot;)        -- .798264s elapsed
 -- capturing check(24, &quot;WittVectors&quot;)        -- 3.47253s elapsed
 -- capturing check(25, &quot;WittVectors&quot;)        -- .724735s elapsed
 -- capturing check(26, &quot;WittVectors&quot;)        -- 16.1508s elapsed
 -- capturing check(27, &quot;WittVectors&quot;)        -- .225313s elapsed
 -- capturing check(28, &quot;WittVectors&quot;)        -- .205886s elapsed
 -- capturing check(29, &quot;WittVectors&quot;)        -- .748883s elapsed
 -- capturing check(30, &quot;WittVectors&quot;)        -- .19948s elapsed

XML
===
 -- capturing check(0, &quot;XML&quot;)                 -- .196994s elapsed
 -- capturing check(1, &quot;XML&quot;)                 -- .181675s elapsed
 -- capturing check(2, &quot;XML&quot;)                 -- .181909s elapsed
 -- capturing check(3, &quot;XML&quot;)                 -- .184336s elapsed

 -- package(s) with failing tests: MonodromySolver, MultigradedImplicitization, PolyominoIdeals, StronglyStableIdeals, Tropical, TropicalToric, Valuations</pre>

macaulay2.tests.core
<pre> -- capturing check(374, &quot;Core&quot;)              -- .194824s elapsed
 -- running   check(375, &quot;Core&quot;)              -- .911969s elapsed
=============================================================================
/nix/store/wqsjih6air5vnysjy7zx2b5cz1x96kx2-macaulay2-1.26.06/share/Macaulay2/Core/tests/schenck-book-3.m2:1:1-18:3 error:
 -- i2 : R=QQ[x,y]
 --
 -- o2 = R
 --
 -- o2 : PolynomialRing
 --
 -- i3 : assert( (I=ideal(x^7-1, y-x^5)) === ideal map((R)^1,(R)^{{-7},{-5}},{{x^7-1, -x^5+y}}) );
 --
 -- i4 : L1 = gfan I
 -- stdio:5:9:(3):[1]: error: found gfan, but version (0.6.2) is too low
 --
=============================================================================
 -- Summary: 1 test(s) failed in package Core:
 -- Test #299.  /nix/store/wqsjih6air5vnysjy7zx2b5cz1x96kx2-macaulay2-1.26.06/share/Macaulay2/Core/tests/schenck-book-3.m2:1:1-18:3
stdio:1:5:(3):[1]: error: repeat failed tests with:
  check({299}, &quot;Core&quot;)</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- macaulay2.tests.all-packages
- macaulay2.tests.core

---

macaulay2.tests.all-packages
<pre> -- capturing check(20, &quot;WittVectors&quot;)        -- .240655s elapsed
 -- capturing check(21, &quot;WittVectors&quot;)        -- .467041s elapsed
 -- capturing check(22, &quot;WittVectors&quot;)        -- 2.88767s elapsed
 -- capturing check(23, &quot;WittVectors&quot;)        -- .806795s elapsed
 -- capturing check(24, &quot;WittVectors&quot;)        -- 4.92279s elapsed
 -- capturing check(25, &quot;WittVectors&quot;)        -- .846611s elapsed
 -- capturing check(26, &quot;WittVectors&quot;)        -- 18.0569s elapsed
 -- capturing check(27, &quot;WittVectors&quot;)        -- .273477s elapsed
 -- capturing check(28, &quot;WittVectors&quot;)        -- .22959s elapsed
 -- capturing check(29, &quot;WittVectors&quot;)        -- .891224s elapsed
 -- capturing check(30, &quot;WittVectors&quot;)        -- .267909s elapsed

XML
===
 -- capturing check(0, &quot;XML&quot;)                 -- .23912s elapsed
 -- capturing check(1, &quot;XML&quot;)                 -- .221426s elapsed
 -- capturing check(2, &quot;XML&quot;)                 -- .194881s elapsed
 -- capturing check(3, &quot;XML&quot;)                 -- .205248s elapsed

 -- package(s) with failing tests: MonodromySolver, MultigradedImplicitization, PolyominoIdeals, StronglyStableIdeals, Tropical, TropicalToric, Valuations</pre>

macaulay2.tests.core
<pre> -- capturing check(374, &quot;Core&quot;)              -- .246629s elapsed
 -- running   check(375, &quot;Core&quot;)              -- 3.03965s elapsed
=============================================================================
/nix/store/xxhxva98g70cnq991n7nzy9p89qpsl8v-macaulay2-1.26.06/share/Macaulay2/Core/tests/schenck-book-3.m2:1:1-18:3 error:
 -- i2 : R=QQ[x,y]
 --
 -- o2 = R
 --
 -- o2 : PolynomialRing
 --
 -- i3 : assert( (I=ideal(x^7-1, y-x^5)) === ideal map((R)^1,(R)^{{-7},{-5}},{{x^7-1, -x^5+y}}) );
 --
 -- i4 : L1 = gfan I
 -- stdio:5:9:(3):[1]: error: found gfan, but version (0.6.2) is too low
 --
=============================================================================
 -- Summary: 1 test(s) failed in package Core:
 -- Test #299.  /nix/store/xxhxva98g70cnq991n7nzy9p89qpsl8v-macaulay2-1.26.06/share/Macaulay2/Core/tests/schenck-book-3.m2:1:1-18:3
stdio:1:5:(3):[1]: error: repeat failed tests with:
  check({299}, &quot;Core&quot;)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- macaulay2.tests.all-packages
- macaulay2.tests.core

---

macaulay2.tests.all-packages
<pre> -- capturing check(20, &quot;WittVectors&quot;)        -- .168922s elapsed
 -- capturing check(21, &quot;WittVectors&quot;)        -- .337668s elapsed
 -- capturing check(22, &quot;WittVectors&quot;)        -- 1.72478s elapsed
 -- capturing check(23, &quot;WittVectors&quot;)        -- .75057s elapsed
 -- capturing check(24, &quot;WittVectors&quot;)        -- 3.20117s elapsed
 -- capturing check(25, &quot;WittVectors&quot;)        -- .678743s elapsed
 -- capturing check(26, &quot;WittVectors&quot;)        -- 13.62s elapsed
 -- capturing check(27, &quot;WittVectors&quot;)        -- .201142s elapsed
 -- capturing check(28, &quot;WittVectors&quot;)        -- .189153s elapsed
 -- capturing check(29, &quot;WittVectors&quot;)        -- .636277s elapsed
 -- capturing check(30, &quot;WittVectors&quot;)        -- .199843s elapsed

XML
===
 -- capturing check(0, &quot;XML&quot;)                 -- .174257s elapsed
 -- capturing check(1, &quot;XML&quot;)                 -- .159635s elapsed
 -- capturing check(2, &quot;XML&quot;)                 -- .161387s elapsed
 -- capturing check(3, &quot;XML&quot;)                 -- .163812s elapsed

 -- package(s) with failing tests: MonodromySolver, MultigradedImplicitization, PolyominoIdeals, StronglyStableIdeals, Tropical, TropicalToric, Valuations</pre>

macaulay2.tests.core
<pre> -- capturing check(374, &quot;Core&quot;)              -- .182415s elapsed
 -- running   check(375, &quot;Core&quot;)              -- 1.51252s elapsed
=============================================================================
/nix/store/py17cxd07kqb791zmk8cxv1qfv7ps4n8-macaulay2-1.26.06/share/Macaulay2/Core/tests/schenck-book-3.m2:1:1-18:3 error:
 -- i2 : R=QQ[x,y]
 --
 -- o2 = R
 --
 -- o2 : PolynomialRing
 --
 -- i3 : assert( (I=ideal(x^7-1, y-x^5)) === ideal map((R)^1,(R)^{{-7},{-5}},{{x^7-1, -x^5+y}}) );
 --
 -- i4 : L1 = gfan I
 -- stdio:5:9:(3):[1]: error: found gfan, but version (0.6.2) is too low
 --
=============================================================================
 -- Summary: 1 test(s) failed in package Core:
 -- Test #299.  /nix/store/py17cxd07kqb791zmk8cxv1qfv7ps4n8-macaulay2-1.26.06/share/Macaulay2/Core/tests/schenck-book-3.m2:1:1-18:3
stdio:1:5:(3):[1]: error: repeat failed tests with:
  check({299}, &quot;Core&quot;)</pre>
