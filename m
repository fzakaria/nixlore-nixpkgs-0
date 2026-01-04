From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile_1_8, guile_2_0: set std=gnu17 to fix build with gcc15
Date: Sun, 04 Jan 2026 14:58:36 +0000
Message-ID: <476723.c3708157445@nixpkgs.nixlore.dev>
In-Reply-To: <476723@nixpkgs.nixlore.dev>
References: <476723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476723#issuecomment-3708157445
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476723`
Commit: `885e8eb4d9db264e8d0881b307311c964566d2d0`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- liquidwar

  :white_check_mark: 7 packages built:

- guile_1_8
- guile_1_8.dev
- guile_1_8.info
- guile_2_0
- guile_2_0.dev
- guile_2_0.info
- texmacs

---
### `aarch64-linux`

  :x: 1 package failed to build:

- liquidwar

  :white_check_mark: 7 packages built:

- guile_1_8
- guile_1_8.dev
- guile_1_8.info
- guile_2_0
- guile_2_0.dev
- guile_2_0.info
- texmacs

---
### `x86_64-darwin`

  :white_check_mark: 7 packages built:

- guile_1_8
- guile_1_8.dev
- guile_1_8.info
- guile_2_0
- guile_2_0.dev
- guile_2_0.info
- texmacs

---
### `aarch64-darwin`

  :white_check_mark: 7 packages built:

- guile_1_8
- guile_1_8.dev
- guile_1_8.info
- guile_2_0
- guile_2_0.dev
- guile_2_0.info
- texmacs

---

Error logs: `x86_64-linux`

liquidwar
<pre>/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../..    -Wall  -DLW6_AMD64=1   -DLW6_OPENMP=1 -fopenmp        -DLW6_GNU -Werror -DLW6_UNIX     -DLW6_CUNIT -DLW6_CONSOLE=1     -DMOD_CACA=1  -DMOD_OGG=1 -DMOD_HTTP=1 -DLW6_ABS_SRCDIR=\&quot;/build/liquidwar6-0.6.3902\&quot; -DLW6_TOP_SRCDIR=\&quot;../../..\&quot; -DLW6_PREFIX=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902\&quot; -DLW6_DATADIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/share\&quot; -DLW6_LIBDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/lib\&quot; -DLW6_INCLUDEDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/include\&quot; -DLW6_LOCALEDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/share/locale\&quot; -DLW6_DOCDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/share/doc/liquidwar6\&quot; -I/nix/store/n0hrja8p5gmmbb1flylzx55azm41b7rh-SDL_compat-1.2.72/include/SDL -c -o sys-spinlock.lo sys-spinlock.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../.. -Wall -DLW6_AMD64=1 -DLW6_OPENMP=1 -fopenmp -DLW6_GNU -Werror -DLW6_UNIX -DLW6_CUNIT -DLW6_CONSOLE=1 -DMOD_CACA=1 -DMOD_OGG=1 -DMOD_HTTP=1 -DLW6_ABS_SRCDIR=\&quot;/build/liquidwar6-0.6.3902\&quot; -DLW6_TOP_SRCDIR=\&quot;../../..\&quot; -DLW6_PREFIX=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902\&quot; -DLW6_DATADIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/share\&quot; -DLW6_LIBDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/lib\&quot; -DLW6_INCLUDEDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/include\&quot; -DLW6_LOCALEDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/share/locale\&quot; -DLW6_DOCDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/share/doc/liquidwar6\&quot; -I/nix/store/n0hrja8p5gmmbb1flylzx55azm41b7rh-SDL_compat-1.2.72/include/SDL -c sys-spinlock.c  -fPIC -DPIC -o .libs/sys-spinlock.o
/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../..    -Wall  -DLW6_AMD64=1   -DLW6_OPENMP=1 -fopenmp        -DLW6_GNU -Werror -DLW6_UNIX     -DLW6_CUNIT -DLW6_CONSOLE=1     -DMOD_CACA=1  -DMOD_OGG=1 -DMOD_HTTP=1 -DLW6_ABS_SRCDIR=\&quot;/build/liquidwar6-0.6.3902\&quot; -DLW6_TOP_SRCDIR=\&quot;../../..\&quot; -DLW6_PREFIX=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902\&quot; -DLW6_DATADIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/share\&quot; -DLW6_LIBDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/lib\&quot; -DLW6_INCLUDEDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/include\&quot; -DLW6_LOCALEDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/share/locale\&quot; -DLW6_DOCDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/share/doc/liquidwar6\&quot; -I/nix/store/n0hrja8p5gmmbb1flylzx55azm41b7rh-SDL_compat-1.2.72/include/SDL -c -o sys-str.lo sys-str.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../.. -Wall -DLW6_AMD64=1 -DLW6_OPENMP=1 -fopenmp -DLW6_GNU -Werror -DLW6_UNIX -DLW6_CUNIT -DLW6_CONSOLE=1 -DMOD_CACA=1 -DMOD_OGG=1 -DMOD_HTTP=1 -DLW6_ABS_SRCDIR=\&quot;/build/liquidwar6-0.6.3902\&quot; -DLW6_TOP_SRCDIR=\&quot;../../..\&quot; -DLW6_PREFIX=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902\&quot; -DLW6_DATADIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/share\&quot; -DLW6_LIBDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/lib\&quot; -DLW6_INCLUDEDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/include\&quot; -DLW6_LOCALEDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/share/locale\&quot; -DLW6_DOCDIR=\&quot;/nix/store/jjfab6avy0lnind3mq46ikql6l9vnxwv-liquidwar6-0.6.3902/share/doc/liquidwar6\&quot; -I/nix/store/n0hrja8p5gmmbb1flylzx55azm41b7rh-SDL_compat-1.2.72/include/SDL -c sys-str.c  -fPIC -DPIC -o .libs/sys-str.o
sys-str.c:727:1: error: conflicting types for &#x27;lw6sys_eol&#x27;; have &#x27;char *(lw6sys_context_t *)&#x27; {aka &#x27;char *(struct lw6sys_context_s *)&#x27;}
  727 | lw6sys_eol (lw6sys_context_t * sys_context)
      | ^~~~~~~~~~
In file included from sys-str.c:29:
sys.h:1304:14: note: previous declaration of &#x27;lw6sys_eol&#x27; with type &#x27;char *(void)&#x27;
 1304 | extern char *lw6sys_eol ();
      |              ^~~~~~~~~~
make[4]: *** [Makefile:904: sys-str.lo] Error 1
make[4]: Leaving directory &#x27;/build/liquidwar6-0.6.3902/src/lib/sys&#x27;
make[3]: *** [Makefile:990: all-recursive] Error 1
make[3]: Leaving directory &#x27;/build/liquidwar6-0.6.3902/src/lib&#x27;
make[2]: *** [Makefile:617: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/liquidwar6-0.6.3902/src&#x27;
make[1]: *** [Makefile:527: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/liquidwar6-0.6.3902&#x27;
make: *** [Makefile:456: all] Error 2</pre>

---

Error logs: `aarch64-linux`

liquidwar
<pre>/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/bash ../../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../..    -Wall     -DLW6_OPENMP=1 -fopenmp        -DLW6_GNU -Werror -DLW6_UNIX     -DLW6_CUNIT -DLW6_CONSOLE=1     -DMOD_CACA=1  -DMOD_OGG=1 -DMOD_HTTP=1 -DLW6_ABS_SRCDIR=\&quot;/build/liquidwar6-0.6.3902\&quot; -DLW6_TOP_SRCDIR=\&quot;../../..\&quot; -DLW6_PREFIX=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902\&quot; -DLW6_DATADIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/share\&quot; -DLW6_LIBDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/lib\&quot; -DLW6_INCLUDEDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/include\&quot; -DLW6_LOCALEDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/share/locale\&quot; -DLW6_DOCDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/share/doc/liquidwar6\&quot; -I/nix/store/ix7ln0rdhl6615ir8kvw0271ka9iwzmg-SDL_compat-1.2.72/include/SDL -c -o sys-spinlock.lo sys-spinlock.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../.. -Wall -DLW6_OPENMP=1 -fopenmp -DLW6_GNU -Werror -DLW6_UNIX -DLW6_CUNIT -DLW6_CONSOLE=1 -DMOD_CACA=1 -DMOD_OGG=1 -DMOD_HTTP=1 -DLW6_ABS_SRCDIR=\&quot;/build/liquidwar6-0.6.3902\&quot; -DLW6_TOP_SRCDIR=\&quot;../../..\&quot; -DLW6_PREFIX=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902\&quot; -DLW6_DATADIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/share\&quot; -DLW6_LIBDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/lib\&quot; -DLW6_INCLUDEDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/include\&quot; -DLW6_LOCALEDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/share/locale\&quot; -DLW6_DOCDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/share/doc/liquidwar6\&quot; -I/nix/store/ix7ln0rdhl6615ir8kvw0271ka9iwzmg-SDL_compat-1.2.72/include/SDL -c sys-spinlock.c  -fPIC -DPIC -o .libs/sys-spinlock.o
/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/bash ../../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../..    -Wall     -DLW6_OPENMP=1 -fopenmp        -DLW6_GNU -Werror -DLW6_UNIX     -DLW6_CUNIT -DLW6_CONSOLE=1     -DMOD_CACA=1  -DMOD_OGG=1 -DMOD_HTTP=1 -DLW6_ABS_SRCDIR=\&quot;/build/liquidwar6-0.6.3902\&quot; -DLW6_TOP_SRCDIR=\&quot;../../..\&quot; -DLW6_PREFIX=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902\&quot; -DLW6_DATADIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/share\&quot; -DLW6_LIBDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/lib\&quot; -DLW6_INCLUDEDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/include\&quot; -DLW6_LOCALEDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/share/locale\&quot; -DLW6_DOCDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/share/doc/liquidwar6\&quot; -I/nix/store/ix7ln0rdhl6615ir8kvw0271ka9iwzmg-SDL_compat-1.2.72/include/SDL -c -o sys-str.lo sys-str.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../.. -Wall -DLW6_OPENMP=1 -fopenmp -DLW6_GNU -Werror -DLW6_UNIX -DLW6_CUNIT -DLW6_CONSOLE=1 -DMOD_CACA=1 -DMOD_OGG=1 -DMOD_HTTP=1 -DLW6_ABS_SRCDIR=\&quot;/build/liquidwar6-0.6.3902\&quot; -DLW6_TOP_SRCDIR=\&quot;../../..\&quot; -DLW6_PREFIX=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902\&quot; -DLW6_DATADIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/share\&quot; -DLW6_LIBDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/lib\&quot; -DLW6_INCLUDEDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/include\&quot; -DLW6_LOCALEDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/share/locale\&quot; -DLW6_DOCDIR=\&quot;/nix/store/93sb2x32fwqypjgpjd5x9ns0mcsk3l63-liquidwar6-0.6.3902/share/doc/liquidwar6\&quot; -I/nix/store/ix7ln0rdhl6615ir8kvw0271ka9iwzmg-SDL_compat-1.2.72/include/SDL -c sys-str.c  -fPIC -DPIC -o .libs/sys-str.o
sys-str.c:727:1: error: conflicting types for &#x27;lw6sys_eol&#x27;; have &#x27;char *(lw6sys_context_t *)&#x27; {aka &#x27;char *(struct lw6sys_context_s *)&#x27;}
  727 | lw6sys_eol (lw6sys_context_t * sys_context)
      | ^~~~~~~~~~
In file included from sys-str.c:29:
sys.h:1304:14: note: previous declaration of &#x27;lw6sys_eol&#x27; with type &#x27;char *(void)&#x27;
 1304 | extern char *lw6sys_eol ();
      |              ^~~~~~~~~~
make[4]: *** [Makefile:904: sys-str.lo] Error 1
make[4]: Leaving directory &#x27;/build/liquidwar6-0.6.3902/src/lib/sys&#x27;
make[3]: *** [Makefile:990: all-recursive] Error 1
make[3]: Leaving directory &#x27;/build/liquidwar6-0.6.3902/src/lib&#x27;
make[2]: *** [Makefile:617: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/liquidwar6-0.6.3902/src&#x27;
make[1]: *** [Makefile:527: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/liquidwar6-0.6.3902&#x27;
make: *** [Makefile:456: all] Error 2</pre>
