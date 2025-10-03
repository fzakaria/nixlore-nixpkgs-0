From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 2.10.38 -> 3.0.4
Date: Fri, 03 Oct 2025 19:08:37 +0000
Message-ID: <448263.c3366891775@nixpkgs.nixlore.dev>
In-Reply-To: <448263@nixpkgs.nixlore.dev>
References: <448263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448263#issuecomment-3366891775
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448263`
Commit: `dbafee5cd0f18d715418a7c1f06416fbfc160f29`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- toppler

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

toppler
<pre>In file included from datafile/graphics.c:7:
datafile/colorreduction.h: In function &#x27;Uint32 count(SDL_Surface*)&#x27;:
datafile/colorreduction.h:15:17: warning: comparison of integer expressions of different signedness: &#x27;Uint32&#x27; {aka &#x27;unsigned int&#x27;} and &#x27;int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
   15 |   for (y = 0; y &lt; s-&gt;h; y++) {
      |               ~~^~~~~~
datafile/colorreduction.h:17:19: warning: comparison of integer expressions of different signedness: &#x27;Uint32&#x27; {aka &#x27;unsigned int&#x27;} and &#x27;int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
   17 |     for (x = 0; x &lt; s-&gt;w; x++) {
      |                 ~~^~~~~~
In file included from datafile/menu_pov/tower2inc.cc:9:
src/archi.cc:26:17: warning: &#x27;uint32_t byteswap(uint32_t)&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-function-Wunused-function8;;]
   26 | static uint32_t byteswap(uint32_t v)
      |                 ^~~~~~~~
datafile/graphics.c: In function &#x27;void putstein_pinacle(short unsigned int, short unsigned int, short unsigned int, double, double, double)&#x27;:
datafile/graphics.c:349:14: warning: variable &#x27;b3&#x27; set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable-Wunused-but-set-variable8;;]
  349 |   static int b3 = 0;
      |              ^~
datafile/graphics.c: In function &#x27;void createzinne(short unsigned int, double)&#x27;:
datafile/graphics.c:518:19: warning: variable &#x27;xl&#x27; set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable-Wunused-but-set-variable8;;]
  518 |   long t, x1, x2, xl;
      |                   ^~</pre>
