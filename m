From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuastro: 0.23 -> 0.24
Date: Thu, 27 Nov 2025 13:34:21 +0000
Message-ID: <465588.c3585897875@nixpkgs.nixlore.dev>
In-Reply-To: <465588@nixpkgs.nixlore.dev>
References: <465588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465588#issuecomment-3585897875
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465588`
Commit: [`139bb540370aad989f9f4e6c7c059702a8aa3c38`](https://github.com/NixOS/nixpkgs/commit/139bb540370aad989f9f4e6c7c059702a8aa3c38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/139bb540370aad989f9f4e6c7c059702a8aa3c38..pull/465588/head))
Merge: [`965ae221e9a457412d26b21c44b6aa9e329b4caf`](https://github.com/NixOS/nixpkgs/commit/965ae221e9a457412d26b21c44b6aa9e329b4caf)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/19737461065

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gnuastro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gnuastro

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gnuastro

---

Error logs: `x86_64-darwin`

gnuastro
<pre>./error.h:506:39: note: expanded from macro &#x27;error&#x27;
  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |                                       ^
./error.h:446:51: note: expanded from macro &#x27;__gl_error_call&#x27;
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |                                                   ^
./error.h:431:26: note: expanded from macro &#x27;__gl_error_call1&#x27;
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
4 errors generated.
make[4]: *** [Makefile:4563: libgnu_la-openat-die.lo] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: Leaving directory &#x27;/nix/build/nix-10942-364872106/gnuastro-0.24/bootstrapped/lib&#x27;
make[3]: *** [Makefile:5227: all-recursive] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-10942-364872106/gnuastro-0.24/bootstrapped/lib&#x27;
make[2]: *** [Makefile:3455: all] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-10942-364872106/gnuastro-0.24/bootstrapped/lib&#x27;
make[1]: *** [Makefile:2850: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-10942-364872106/gnuastro-0.24&#x27;
make: *** [Makefile:2719: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gnuastro

---

Error logs: `aarch64-darwin`

gnuastro
<pre>  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |                                       ^
./error.h:446:51: note: expanded from macro &#x27;__gl_error_call&#x27;
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |                                                   ^
./error.h:431:26: note: expanded from macro &#x27;__gl_error_call1&#x27;
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
4 errors generated.
make[4]: *** [Makefile:4563: libgnu_la-openat-die.lo] Error 1
make[4]: *** Waiting for unfinished jobs....
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../.. -Wno-cast-qual -Wno-conversion -Wno-float-equal -Wno-sign-compare -Wno-undef -Wno-unused-function -Wno-unused-parameter -Wno-float-conversion -Wimplicit-fallthrough -Wno-pedantic -Wno-tautological-constant-out-of-range-compare -Wno-sign-conversion -Wno-type-limits -Wno-unused-const-variable -Wno-error -Wall -O3 -pthread -c rawmemchr.c  -fno-common -DPIC -o .libs/libgnu_la-rawmemchr.o
make[4]: Leaving directory &#x27;/nix/build/nix-19399-4206740553/gnuastro-0.24/bootstrapped/lib&#x27;
make[3]: *** [Makefile:5227: all-recursive] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-19399-4206740553/gnuastro-0.24/bootstrapped/lib&#x27;
make[2]: *** [Makefile:3455: all] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-19399-4206740553/gnuastro-0.24/bootstrapped/lib&#x27;
make[1]: *** [Makefile:2850: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-19399-4206740553/gnuastro-0.24&#x27;
make: *** [Makefile:2719: all] Error 2</pre>
