From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myman: init at 0.7
Date: Sat, 27 Sep 2025 20:39:52 +0000
Message-ID: <446654.c3342032241@nixpkgs.nixlore.dev>
In-Reply-To: <446654@nixpkgs.nixlore.dev>
References: <446654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446654#issuecomment-3342032241
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446654`
Commit: [`d715a182faff308831f039df3c5e82c8d2a17241`](https://github.com/NixOS/nixpkgs/commit/d715a182faff308831f039df3c5e82c8d2a17241) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d715a182faff308831f039df3c5e82c8d2a17241..pull/446654/head))
Merge: [`3f129d3071466859ca77acb7cf712a7c2c5d7c16`](https://github.com/NixOS/nixpkgs/commit/3f129d3071466859ca77acb7cf712a7c2c5d7c16)

Logs: https://github.com/Zaczero/nixpkgs-review-gha/actions/runs/18064379307

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- myman

---

Error logs: `x86_64-darwin`

myman
<pre>src/myman.c:3149:17: note: use &#x27;&amp;&#x27; for a bitwise operation
 3149 |     if ((! ret) &amp;&amp; (PRIVATEDATADIR)[0])
      |                 ^~
      |                 &amp;
src/myman.c:3149:17: note: remove constant to silence this warning
 3149 |     if ((! ret) &amp;&amp; (PRIVATEDATADIR)[0])
      |                 ^~~~~~~~~~~~~~~~~~~~~~
src/myman.c:4135:47: warning: logical not is only applied to the left hand side of this bitwise operator [-Wlogical-not-parentheses]
 4135 |                     if ((fgansi &lt; bgansi) &amp;&amp; (! pen[(16 * fgansi) + bgansi] &amp; A_REVERSE))
      |                                               ^                             ~
src/myman.c:4135:47: note: add parentheses after the &#x27;!&#x27; to evaluate the bitwise operator first
 4135 |                     if ((fgansi &lt; bgansi) &amp;&amp; (! pen[(16 * fgansi) + bgansi] &amp; A_REVERSE))
      |                                               ^
      |                                                 (                                      )
src/myman.c:4135:47: note: add parentheses around left hand side expression to silence this warning
 4135 |                     if ((fgansi &lt; bgansi) &amp;&amp; (! pen[(16 * fgansi) + bgansi] &amp; A_REVERSE))
      |                                               ^
      |                                               (                            )
2 warnings and 1 error generated.
make: *** [makefile.cp:4161: obj/game.o] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- myman

---

Error logs: `aarch64-darwin`

myman
<pre>src/myman.c:3149:17: note: use &#x27;&amp;&#x27; for a bitwise operation
 3149 |     if ((! ret) &amp;&amp; (PRIVATEDATADIR)[0])
      |                 ^~
      |                 &amp;
src/myman.c:3149:17: note: remove constant to silence this warning
 3149 |     if ((! ret) &amp;&amp; (PRIVATEDATADIR)[0])
      |                 ^~~~~~~~~~~~~~~~~~~~~~
src/myman.c:4135:47: warning: logical not is only applied to the left hand side of this bitwise operator [-Wlogical-not-parentheses]
 4135 |                     if ((fgansi &lt; bgansi) &amp;&amp; (! pen[(16 * fgansi) + bgansi] &amp; A_REVERSE))
      |                                               ^                             ~
src/myman.c:4135:47: note: add parentheses after the &#x27;!&#x27; to evaluate the bitwise operator first
 4135 |                     if ((fgansi &lt; bgansi) &amp;&amp; (! pen[(16 * fgansi) + bgansi] &amp; A_REVERSE))
      |                                               ^
      |                                                 (                                      )
src/myman.c:4135:47: note: add parentheses around left hand side expression to silence this warning
 4135 |                     if ((fgansi &lt; bgansi) &amp;&amp; (! pen[(16 * fgansi) + bgansi] &amp; A_REVERSE))
      |                                               ^
      |                                               (                            )
2 warnings and 1 error generated.
make: *** [makefile.cp:4161: obj/game.o] Error 1</pre>
