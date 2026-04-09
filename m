From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcal: 4.1 -> 4.2.0
Date: Thu, 09 Apr 2026 18:40:33 +0000
Message-ID: <507738.c4216590711@nixpkgs.nixlore.dev>
In-Reply-To: <507738@nixpkgs.nixlore.dev>
References: <507738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507738#issuecomment-4216590711
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507738`
Commit: [`a23d2a6ad78030b92077e246ab231c07532862a5`](https://github.com/NixOS/nixpkgs/commit/a23d2a6ad78030b92077e246ab231c07532862a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a23d2a6ad78030b92077e246ab231c07532862a5..pull/507738/head))
Merge: [`8d021b4c559e64e78fe24ad005ac11318a20893a`](https://github.com/NixOS/nixpkgs/commit/8d021b4c559e64e78fe24ad005ac11318a20893a)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/24206574030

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
<pre>  CC       check_gcal-check_txt2gcal.o
  CC       check_gcal-check_utils.o
In file included from check_utils.c:1:
In file included from ../lib/stdlib.h:100:
../lib/unistd.h:663:3: error: &quot;Please include config.h first.&quot;
  663 |  #error &quot;Please include config.h first.&quot;
      |   ^
../lib/unistd.h:665:1: error: unknown type name &#x27;_GL_INLINE_HEADER_BEGIN&#x27;
  665 | _GL_INLINE_HEADER_BEGIN
      | ^
../lib/unistd.h:2815:1: error: unknown type name &#x27;_GL_INLINE_HEADER_END&#x27;
 2815 | _GL_INLINE_HEADER_END
      | ^
3 errors generated.
make[2]: *** [Makefile:2346: check_gcal-check_utils.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/nix/build/nix-7042-263095555/gcal-4.2.0/tests&#x27;
make[1]: *** [Makefile:1891: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-7042-263095555/gcal-4.2.0&#x27;
make: *** [Makefile:1810: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gcal

---

Error logs: `aarch64-darwin`

gcal
<pre>  CC       check_gcal-check_tty.o
  CC       check_gcal-check_txt2gcal.o
  CC       check_gcal-check_utils.o
In file included from check_utils.c:1:
In file included from ../lib/stdlib.h:100:
../lib/unistd.h:663:3: error: &quot;Please include config.h first.&quot;
  663 |  #error &quot;Please include config.h first.&quot;
      |   ^
../lib/unistd.h:665:1: error: unknown type name &#x27;_GL_INLINE_HEADER_BEGIN&#x27;
  665 | _GL_INLINE_HEADER_BEGIN
      | ^
../lib/unistd.h:2815:1: error: unknown type name &#x27;_GL_INLINE_HEADER_END&#x27;
 2815 | _GL_INLINE_HEADER_END
      | ^
3 errors generated.
make[2]: *** [Makefile:2346: check_gcal-check_utils.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-5277-2616941498/gcal-4.2.0/tests&#x27;
make[1]: *** [Makefile:1891: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-5277-2616941498/gcal-4.2.0&#x27;
make: *** [Makefile:1810: all] Error 2</pre>
