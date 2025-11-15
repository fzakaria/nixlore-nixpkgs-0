From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: 1.81.6 -> 1.81.6-unstable-2024-12-28
Date: Sat, 15 Nov 2025 15:43:40 +0000
Message-ID: <461954.c3536606720@nixpkgs.nixlore.dev>
In-Reply-To: <461954@nixpkgs.nixlore.dev>
References: <461954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461954#issuecomment-3536606720
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461954`
Commit: [`d2fb93352585c1425843e2b48e4fe6ea8f6eb95b`](https://github.com/NixOS/nixpkgs/commit/d2fb93352585c1425843e2b48e4fe6ea8f6eb95b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2fb93352585c1425843e2b48e4fe6ea8f6eb95b..pull/461954/head))
Merge: [`0f80891cac07e97c02415c5911ae494fdc0152cd`](https://github.com/NixOS/nixpkgs/commit/0f80891cac07e97c02415c5911ae494fdc0152cd)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19391878736

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nvi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nvi

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nvi

---

Error logs: `x86_64-darwin`

nvi
<pre>      |                      ^                       ~~~~~~~~~
./../cl/../common/key.h:73:8: note: expanded from macro &#x27;INPUT2INT5&#x27;
   73 |     (w = n, wlen = nlen, 0)
      |        ^ ~
./../cl/cl_read.c:307:28: warning: passing &#x27;char[6]&#x27; to parameter of type &#x27;CHAR_T *&#x27; (aka &#x27;unsigned char *&#x27;) converts between pointers to integer types where one is of the unique plain &#x27;char&#x27; type and the other is not [-Wpointer-sign]
  307 |         rval = api_opts_set(sp, L(&quot;lines&quot;), NULL, lines, 0);
      |                                   ^~~~~~~
./../cl/../common/extern.h:23:38: note: passing argument to parameter here
   23 | int api_opts_set __P((SCR *, CHAR_T *, char *, u_long, int));
      |                                      ^
./../cl/cl_read.c:308:25: warning: passing &#x27;char[8]&#x27; to parameter of type &#x27;CHAR_T *&#x27; (aka &#x27;unsigned char *&#x27;) converts between pointers to integer types where one is of the unique plain &#x27;char&#x27; type and the other is not [-Wpointer-sign]
  308 |         if (api_opts_set(sp, L(&quot;columns&quot;), NULL, columns, 0))
      |                                ^~~~~~~~~
./../cl/../common/extern.h:23:38: note: passing argument to parameter here
   23 | int api_opts_set __P((SCR *, CHAR_T *, char *, u_long, int));
      |                                      ^
4 warnings and 3 errors generated.
make[1]: *** [Makefile:2810: vi-cl_read.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-9762-3607991272/nvi-957906b/dist&#x27;
make: *** [Makefile:1176: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nvi

---

Error logs: `aarch64-darwin`

nvi
<pre>In file included from /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:42:
In file included from /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/__wctype.h:72:
In file included from /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/ctype.h:69:
/nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_ctype.h:224:1: error: expected &#x27;)&#x27;
  224 | isblank(int _c)
      | ^
./../cl/../common/key.h:220:27: note: expanded from macro &#x27;isblank&#x27;
  220 | #define isblank(ch)     ((ch) == &#x27; &#x27; || (ch) == &#x27;\t&#x27;)
      |                               ^
/nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_ctype.h:224:1: note: to match this &#x27;(&#x27;
./../cl/../common/key.h:220:21: note: expanded from macro &#x27;isblank&#x27;
  220 | #define isblank(ch)     ((ch) == &#x27; &#x27; || (ch) == &#x27;\t&#x27;)
      |                         ^
1 warning generated.
1 warning and 3 errors generated.
make[1]: *** [Makefile:2796: vi-cl_main.o] Error 1
make[1]: *** Waiting for unfinished jobs....
1 warning generated.
make[1]: Leaving directory &#x27;/nix/build/nix-7747-3070365321/nvi-957906b/dist&#x27;
make: *** [Makefile:1176: all] Error 2</pre>
