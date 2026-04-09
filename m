From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcal: 4.1 -> 4.2.0
Date: Thu, 09 Apr 2026 00:56:03 +0000
Message-ID: <507738.c4210728018@nixpkgs.nixlore.dev>
In-Reply-To: <507738@nixpkgs.nixlore.dev>
References: <507738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507738#issuecomment-4210728018
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507738`
Commit: [`2644083fc61d3102ecf502cc91665042711946a6`](https://github.com/NixOS/nixpkgs/commit/2644083fc61d3102ecf502cc91665042711946a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2644083fc61d3102ecf502cc91665042711946a6..pull/507738/head))
Merge: [`1633471a6a777c019d7b78c3585282a2979c32f9`](https://github.com/NixOS/nixpkgs/commit/1633471a6a777c019d7b78c3585282a2979c32f9)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/24166345224

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gcal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gcal

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gcal

---

Error logs: `x86_64-darwin`

gcal
<pre>./tailor.h:51:25: note: expanded from macro &#x27;_&#x27;
   51 | # define _(Str) gettext(Str)
      |                         ^~~
/nix/store/4dlf3659knm8b3qh55nb05fkkzvbdqd2-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_string.h:84:33: note: expanded from macro &#x27;strcpy&#x27;
   84 |                 __builtin___strcpy_chk (dest, __VA_ARGS__, __darwin_obsz (dest))
      |                                               ^~~~~~~~~~~
  CC       tty.o
2 warnings generated.
  CC       utils.o
tty.c:853:9: error: call to undeclared function &#x27;ioctl&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  853 |           if (!ioctl (1, TIOCGWINSZ, &amp;wsz) &amp;&amp; (wsz.ws_row &gt; 0))
      |                ^
  CC       rc-astro.o
1 error generated.
make[2]: *** [Makefile:2047: tty.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/nix/build/nix-9680-2738891831/gcal-4.2.0/src&#x27;
make[1]: *** [Makefile:1891: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-9680-2738891831/gcal-4.2.0&#x27;
make: *** [Makefile:1810: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gcal

---

Error logs: `aarch64-darwin`

gcal
<pre>  937 |               (&quot;          Provide eternal holiday list with Bah&lt;E1&gt;&#x27;i calendar months&quot;));
      |                                                                ^~~~
./tailor.h:51:25: note: expanded from macro &#x27;_&#x27;
   51 | # define _(Str) gettext(Str)
      |                         ^~~
/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_string.h:84:33: note: expanded from macro &#x27;strcpy&#x27;
   84 |                 __builtin___strcpy_chk (dest, __VA_ARGS__, __darwin_obsz (dest))
      |                                               ^~~~~~~~~~~
  CC       tty.o
tty.c:853:9: error: call to undeclared function &#x27;ioctl&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  853 |           if (!ioctl (1, TIOCGWINSZ, &amp;wsz) &amp;&amp; (wsz.ws_row &gt; 0))
      |                ^
1 error generated.
make[2]: *** [Makefile:2047: tty.o] Error 1
make[2]: *** Waiting for unfinished jobs....
2 warnings generated.
make[2]: Leaving directory &#x27;/nix/build/nix-8655-1613625838/gcal-4.2.0/src&#x27;
make[1]: *** [Makefile:1891: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-8655-1613625838/gcal-4.2.0&#x27;
make: *** [Makefile:1810: all] Error 2</pre>
