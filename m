From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aerc
Date: Mon, 08 Jun 2026 14:30:06 +0000
Message-ID: <529547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529547
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```console
$ nix-shell \
  --include nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz \
  --packages aerc \
  --run "aerc --version"
...
In file included from ./config.h:3478:
./conf_post.h:61:9: error: unknown type name 'bool'
   61 | typedef bool bool_bf;
      |         ^
In file included from nsfns.m:31:
In file included from ./config.h:3478:
./conf_post.h:61:9: error: unknown type name 'bool'
   61 | typedef bool bool_bf;
      |         ^
In file included from nsterm.m:41:
../lib/c-ctype.h:169:16: error: unknown type name 'bool'
  169 | C_CTYPE_INLINE bool
      |                ^
../lib/c-ctype.h:177:14: error: use of undeclared identifier 'true'
  177 |       return true;
      |              ^~~~
../lib/c-ctype.h:179:14: error: use of undeclared identifier 'false'
  179 |       return false;
      |              ^~~~~
../lib/c-ctype.h:183:16: error: unknown type name 'bool'
  183 | C_CTYPE_INLINE bool
      |                ^
../lib/c-ctype.h:190:14: error: use of undeclared identifier 'true'
  190 |       return true;
      |              ^~~~
../lib/c-ctype.h:192:14: error: use of undeclared identifier 'false'
  192 |       return false;
      |              ^~~~~
In file included from nsmenu.m:26:
In file included from ./config.h:3478:
./conf_post.h:61:9: error: unknown type name 'bool'
   61 | typedef ../lib/c-ctype.h:198:16: error: unknown type name 'bool'
  198 | C_CTYPE_INLINE bool
      |                ^
../lib/c-ctype.h:209:14: error: use of undeclared identifier 'true'
  209 |       return true;
      |              ^~~~
../lib/c-ctype.h:211:14: error: use of undeclared identifier 'false'
  211 |       return false;
      |              ^~~~~
../lib/c-ctype.h:215:16: error: unknown type name 'bool'
  215 | C_CTYPE_INLINE bool
      |                ^
../lib/c-ctype.h:221:16: error: unknownIn file included from nsfns.m:36:
./lisp.h:245:26: error: unknown type name 'bool'
b  245 | DoEol bool_bf;
      |         ^
 type name 'bool'
  221 | C_CTYPE_INLINE bool
      |                ^
../lib/c-ctype.h:227:14: error: use of undeclared identifier 'true'
  227 |       return true;
      |              ^~~~
FINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
      |                          ^
../lib/c-ctype.h:229:14: error: use of undeclared identifier 'false'
  229 |       return false;
      |              ^~~~~
../lib/c-ctype.h:233:16: error: unknown type name 'bool'
  233 | C_CTYPE_INLINE bool
      |                ^
./lisp.h:594:56: error: use of undeclared identifier 'false'
  594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
      |                                                        ^~~~~
../lib/c-ctype.h:239:14: error: use of undeclared identifier 'true'
  239 |       retur./lisp.h:628:8: error: unknown type name 'bool'
  628 | extern bool initialized;
      |        ^
./lisp.h:633:3: error: unknown type name 'bool'
  633 |   bool will_dump_ : 1;
      |   ^
./lisp.h:634:3: error: unknown type name 'bool'
  634 |   bool will_bootstrap_ : 1;
      |   ^
./lisp.h:638:3: error: unknown type name 'bool'
  638 |   bool will_dump_with_pdumper_ : 1;
      |   ^
./lisp.h:641:3: error: unknown type name 'bool'
  641 |   bool dumped_with_pdumper_ : 1;
      |   ^
./lisp.h:653:8: error: unknown type name 'bool'
  653 | INLINE bool
      |        ^
./lisp.h:663:8: error: unknown type name 'bool'
  663 | INLINE bool
      |        ^
./lisp.h:673:8: error: unknown type name 'bool'
  673 | INLINE bool
      |        ^
n./lisp.h:683:8: error: unknown type name 'bool'
  683 | INLINE bool
      |        ^
 true;./lisp.h:693:8: error: unknown type name 'bool'
  693 | INLINE bool
      |        ^
./lisp.h:699:10: error: use of undeclared identifier 'false'
  699 |   return false;
      |          ^~~~~

      |              ^~~~
./lisp.h:703:8: error: unknown type name 'bool'
  703 | INLINE bool
      |        ^
../lib/c-ctype.h:241:14: error: use of undeclared identifier 'false'
  241 |       return false;
      |              ^~~~~
./lisp.h:709:10: error: use of undeclared identifier 'false'
../lib/c-ctype.h:245:16: error: unknown type name 'bool'  709
 |   retur  n245 |  C_fCaTlYsPeE_;IN
L      I| NE         ^~~~~
bool
      |                ^
./lisp.h:716:8: error: unknown type name 'bool'
  716 | INLINE bool
      |        ^
../lib/c-ctype.h:254:14: error: use of undeclared identifier 'true'
  254 |       return true;
      |              ^~~~
./lisp.h:722:10: error: use of undeclared identifier 'true'
  722 |   return true;
      |          ^~~~
fatal error: too many errors emitted, stopping now [-ferror-limit=]
./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
  772 | (TAGGEDP) (Lisp_Object a, enum Lisp_Type tag)
      |  ^
  773 | {
fatal error: too many errors emitted, stopping now [-ferror-limit=]
In file included from nsselect.m:28:
In file included from ./config.h:3478:
./conf_post.h:61:9: error: unknown type name 'bool'
   61 | typedef bool bool_bf;
      |         ^
  CC       nsxwidget.o
In file included from nsimage.m:30:
In file included from ./config.h:3478:
./conf_post.h:61:9: error: unknown type name 'bool'
   61 | typedef bool bool_bf;
      |         ^
In file included from nsmenu.m:28:
./lisp.h:245:26: error: unknown type name 'bool'
  245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
      |                          ^
./lisp.h:594:56: error: use of undeclared identifier 'false'
  594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
      |                                                        ^~~~~
./lisp.h:628:8: error: unknown type name 'bool'
  628 | extern bool initialized;
      |        ^
./lisp.h:633:3: error: unknown type name 'bool'
  633 |   bool will_dump_ : 1;
      |   ^
./lisp.h:634:3: error: unknown type name 'bool'
  634 |   bool will_bootstrap_ : 1;
      |   ^
./lisp.h:638:3: error: unknown type name 'bool'
  638 |   bool will_dump_with_pdumper_ : 1;
      |   ^
./lisp.h:641:3: error: unknown type name 'bool'
  641 |   bool dumped_with_pdumper_ : 1;
      |   ^
./lisp.h:653:8: error: unknown type name 'bool'
  653 | INLINE bool
      |        ^
./lisp.h:663:8: error: unknown type name 'bool'
  663 | INLINE bool
      |        ^
./lisp.h:673:8: error: unknown type name 'bool'
  673 | INLINE bool
      |        ^
./lisp.h:683:8: error: unknown type name 'bool'
  683 | INLINE bool
      | In file included from        ^nsselect.m
:30:
./lisp.h:245:26: error: unknown type name 'bool'
  245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
      |                          ^
./lisp.h:594:56: error: use of undeclared identifier 'false'
./lisp.h:  693594: | 8:e error: unknown type name 'bool'num CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJE
CT_TYPE = false };
      |                                                        ^~~~~
  693 | INLINE bool
      |        ^
./lisp.h:628:8: error: unknown type name 'bool'
  628 | extern bool initialized;
      |        ^
./lisp.h:633:3: error: unknown type name 'bool'
  633 |   bool will_dump_ : 1;
      |   ^
./lisp.h:699:10: error: use of undeclared identifier 'false'
./lisp.h:634:3: error: unknown type name 'bool'
  634 |   bool will_bootstrap_ : 1;
      |   ^
  699 |   return false;
      |          ^~~~~
./lisp.h:638:3: error: unknown type name 'bool'
  638 |   bool will_dump_with_pdumper_ : 1;
      |   ^
./lisp.h:641:3: error: unknown type name 'bool'
  641 |   bool dumped_with_pdumper_ : 1;
      |   ^
./lisp.h:703:8: error: unknown type name 'bool'
./lisp.h:653:8: error: unknown type name 'bool'
  653 | INLINE bool
      |        ^
  703 | INLINE bool
      |        ^
./lisp.h:663:8: error: unknown type name 'bool'
  663 | INLINE bool
      |        ^
./lisp.h:673:8: error: unknown type name 'bool'
  673 | INLINE bool
      |        ^
./lisp.h:709:10: error: use of undeclared identifier 'false'
./lisp.h:683:8: error: unknown type name 'bool'
  683 | INLINE bool
      |        ^
  709 |   return false;
      |          ^~~~~
./lisp.h:693:8: error: unknown type name 'bool'
  693 | INLINE bool
      |        ^
./lisp.h:699:10: error: use of undeclared identifier 'false'
  699 |   return false;
      |          ^~~~~
./lisp.h:716:8: error: unknown type name 'bool'
  716 | INLINE boo./lisp.h:703:8: error: unknown type name 'bool'
  703 | INLINE bool
      |        ^
l
      |        ^
./lisp.h:709:10: error: use of undeclared identifier 'false'
  709 |   return false;
      |          ^~~~~
./lisp.h:716:8: error: unknown type name 'bool'
  716 | INLINE bool
      |        ^
./lisp.h:722:10: error: use of undeclared identifier 'true'
./lisp.h:722:10: error: use of undeclared identifier 'true'
  722 |   return true;
      |          ^~~~
  722 |   return ./lisp.h:t772r:u2e: ;
error:       | parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
         ^~~~
  772 | (TAGGEDP./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
  )772  | (TAGGEDP) (Lisp_Object a, enum(L isp_Object a, enum Lisp_Type tag)
      |  ^
  773 | {
fatal error: too many errors emitted, stopping now [-ferror-limit=]
Lisp_Type tag)
      |  ^
  773 | {
fatal error: too many errors emitted, stopping now [-ferror-limit=]
In file included from nsimage.m:32:
./lisp.h:245:26: error: unknown type name 'bool'
  245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
      |                          ^
./lisp.h:594:56: error: use of undeclared identifier 'false'
  594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
      |                                                        ^~~~~
./lisp.h:628:8: error: unknown type name 'bool'
  628 | extern bool initialized;
      |        ^
./lisp.h:633:3: error: unknown type name 'bool'
  633 |   bool will_dump_ : 1;
      |   ^
./lisp.h:634:3: error: unknown type name 'bool'
  634 |   bool will_bootstrap_ : 1;
      |   ^
./lisp.h:638:3: error: unknown type name 'bool'
  638 |   bool will_dump_with_pdumper_ : 1;
      |   ^
./lisp.h:641:3: error: unknown type name 'bool'
  641 |   bool dumped_with_pdumper_ : 1;
      |   ^
./lisp.h:653:8: error: unknown type name 'bool'
  653 | INLINE bool
      |        ^
./lisp.h:663:8: error: unknown type name 'bool'
  663 | INLINE bool
      |        ^
./lisp.h:673:8: error: unknown type name 'bool'
  673 | INLINE bool
      |        ^
./lisp.h:683:8: error: unknown type name 'bool'
  683 | INLINE bool
      |        ^
./lisp.h:693:8: error: unknown type name 'bool'
  693 | INLINE bool
      |        ^
./lisp.h:699:10: error: use of undeclared identifier 'false'
  699 |   return false;
      |          ^~~~~
./lisp.h:703:8: error: unknown type name 'bool'
  703 | INLINE bool
      |        ^
./lisp.h:709:10: error: use of undeclared identifier 'false'
  709 |   return false;
      |          ^~~~~
./lisp.h:716:8: error: unknown type name 'bool'
  716 | INLINE bool
      |        ^
./lisp.h:722:10: error: use of undeclared identifier 'true'
  722 |   return true;
      |          ^~~~
./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
  772 | (TAGGEDP) (Lisp_Object a, enum Lisp_Type tag)
      |  ^
  773 | {
fatal error: too many errors emitted, stopping now [-ferror-limit=]
In file included from macfont.m:22:
In file included from ./config.h:3478:
./conf_post.h:61:9: error: unknown type name 'bool'
   61 | typedef bool bool_bf;
      |         ^
  CC       terminfo.o
In file included from macfont.m:24:
./lisp.h:245:26: error: unknown type name 'bool'
  245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
      |                          ^
./lisp.h:594:56: error: use of undeclared identifier 'false'
  594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
      |                                                        ^~~~~
./lisp.h:628:8: error: unknown type name 'bool'
  628 | extern bool initialized;
      |        ^
./lisp.h:633:3: error: unknown type name 'bool'
  633 |   bool will_dump_ : 1;
      |   ^
./lisp.h:634:3: error: unknown type name 'bool'
  634 |   bool will_bootstrap_ : 1;
      |   ^
./lisp.h:638:3: error: unknown type name 'bool'
  638 |   bool will_dump_with_pdumper_ : 1;
      |   ^
./lisp.h:641:3: error: unknown type name 'bool'
  641 |   bool dumped_with_pdumper_ : 1;
      |   ^
./lisp.h:653:8: error: unknown type name 'bool'
  653 | INLINE bool
      |        ^
./lisp.h:663:8: error: unknown type name 'bool'
  663 | INLINE bool
      |        ^
./lisp.h:673:8: error: unknown type name 'bool'
  673 | INLINE bool
      |        ^
./lisp.h:683:8: error: unknown type name 'bool'
  683 | INLINE bool
      |        ^
./lisp.h:693:8: error: unknown type name 'bool'
  693 | INLINE bool
      |        ^
./lisp.h:699:10: error: use of undeclared identifier 'false'
  699 |   return false;
      |          ^~~~~
./lisp.h:703:8: error: unknown type name 'bool'
  703 | INLINE bool
      |        ^
./lisp.h:709:10: error: use of undeclared identifier 'false'
  709 |   return false;
      |          ^~~~~
./lisp.h:716:8: error: unknown type name 'bool'
  716 | INLINE bool
      |        ^
./lisp.h:722:10: error: use of undeclared identifier 'true'
  722 |   return true;
      |          ^~~~
./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
  772 | (TAGGEDP) (Lisp_Object a, enum Lisp_Type tag)
      |  ^
  773 | {
fatal error: too many errors emitted, stopping now [-ferror-limit=]
  CC       lastfile.o
In file included from nsxwidget.m:20:
In file included from ./config.h:3478:
./conf_post.h:61:9: error: unknown type name 'bool'
   61 | typedef bool bool_bf;
      |         ^
In file included from nsxwidget.m:22:
./lisp.h:245:26: error: unknown type name 'bool'
  245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
      |                          ^
./lisp.h:594:56: error: use of undeclared identifier 'false'
  594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
      |                                                        ^~~~~
./lisp.h:628:8: error: unknown type name 'bool'
  628 | extern bool initialized;
      |        ^
./lisp.h:633:3: error: unknown type name 'bool'
  633 |   bool will_dump_ : 1;
      |   ^
./lisp.h:634:3: error: unknown type name 'bool'
  634 |   bool will_bootstrap_ : 1;
      |   ^
./lisp.h:638:3: error: unknown type name 'bool'
  638 |   bool will_dump_with_pdumper_ : 1;
      |   ^
./lisp.h:641:3: error: unknown type name 'bool'
  641 |   bool dumped_with_pdumper_ : 1;
      |   ^
./lisp.h:653:8: error: unknown type name 'bool'
  653 | INLINE bool
      |        ^
./lisp.h:663:8: error: unknown type name 'bool'
  663 | INLINE bool
      |        ^
./lisp.h:673:8: error: unknown type name 'bool'
  673 | INLINE bool
      |        ^
./lisp.h:683:8: error: unknown type name 'bool'
  683 | INLINE bool
      |        ^
./lisp.h:693:8: error: unknown type name 'bool'
  693 | INLINE bool
      |        ^
./lisp.h:699:10: error: use of undeclared identifier 'false'
  699 |   return false;
      |          ^~~~~
./lisp.h:703:8: error: unknown type name 'bool'
  703 | INLINE bool
      |        ^
./lisp.h:709:10: error: use of undeclared identifier 'false'
  709 |   return false;
      |          ^~~~~
./lisp.h:716:8: error: unknown type name 'bool'
  716 | INLINE bool
      |        ^
./lisp.h:722:10: error: use of undeclared identifier 'true'
  722 |   return true;
      |          ^~~~
./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
  772 | (TAGGEDP) (Lisp_Object a, enum Lisp_Type tag)
      |  ^
  773 | {
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
20 errors generated.
make[2]: *** [Makefile:459: nsselect.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [Makefile:459: nsimage.o] Error 1
20 errors generated.
make[2]: *** [Makefile:459: nsmenu.o] Error 1
20 errors generated.
make[2]: *** [Makefile:459: macfont.o] Error 1
20 errors generated.
make[2]: *** [Makefile:459: nsfns.o] Error 1
20 errors generated.
make[2]: *** [Makefile:459: nsterm.o] Error 1
20 errors generated.
make[2]: *** [Makefile:459: nsxwidget.o] Error 1
make[2]: Leaving directory '/nix/var/nix/builds/nix-23934-4056146769/emacs/src'
make[1]: *** [Makefile:554: src] Error 2
make[1]: Leaving directory '/nix/var/nix/builds/nix-23934-4056146769/emacs'
make[1]: Entering directory '/nix/var/nix/builds/nix-23934-4056146769/emacs'
***
*** "make all" failed with exit status 2.
***
*** You could try to:
*** - run "make bootstrap", which might fix the problem
*** - run "make V=1", which displays the full commands invoked by make,
***   to further investigate the problem
***
make[1]: *** [Makefile:418: advice-on-failure] Error 2
make[1]: Leaving directory '/nix/var/nix/builds/nix-23934-4056146769/emacs'
make: *** [Makefile:374: all] Error 2
error: Cannot build '/nix/store/z1sqm1h5ry2kal3kpqgx2pcf6y0yqhv2-emacs-30.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/dx8yfsy9dm1szrbp93n8yicvrvi8w7db-emacs-30.2
       Last 25 log lines:
       > 20 errors generated.
       > make[2]: *** [Makefile:459: nsmenu.o] Error 1
       > 20 errors generated.
       > make[2]: *** [Makefile:459: macfont.o] Error 1
       > 20 errors generated.
       > make[2]: *** [Makefile:459: nsfns.o] Error 1
       > 20 errors generated.
       > make[2]: *** [Makefile:459: nsterm.o] Error 1
       > 20 errors generated.
       > make[2]: *** [Makefile:459: nsxwidget.o] Error 1
       > make[2]: Leaving directory '/nix/var/nix/builds/nix-23934-4056146769/emacs/src'
       > make[1]: *** [Makefile:554: src] Error 2
       > make[1]: Leaving directory '/nix/var/nix/builds/nix-23934-4056146769/emacs'
       > make[1]: Entering directory '/nix/var/nix/builds/nix-23934-4056146769/emacs'
       > ***
       > *** "make all" failed with exit status 2.
       > ***
       > *** You could try to:
       > *** - run "make bootstrap", which might fix the problem
       > *** - run "make V=1", which displays the full commands invoked by make,
       > ***   to further investigate the problem
       > ***
       > make[1]: *** [Makefile:418: advice-on-failure] Error 2
       > make[1]: Leaving directory '/nix/var/nix/builds/nix-23934-4056146769/emacs'
       > make: *** [Makefile:374: all] Error 2
       For full logs, run:
         nix log /nix/store/z1sqm1h5ry2kal3kpqgx2pcf6y0yqhv2-emacs-30.2.drv
error: Cannot build '/nix/store/y3pwsv6yx0qicbfwanvcq89dq579z4v5-notmuch-0.40.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dsbh772wi9nf9aa15l7y7d10mriwryca-notmuch-0.40-vim
         /nix/store/li46ds0m9kbr7vshs8kjjaxmk1k63gza-notmuch-0.40-emacs
         /nix/store/lirdxs4pf8kjvq8ngxhrl2dk1fx2dnxv-notmuch-0.40-man
         /nix/store/pd97zr2md7a4kv0zbd5yiwzkbmkbrpk2-notmuch-0.40-info
         /nix/store/s1iv9bi3x4by6k86m3panr136a5i65b5-notmuch-0.40
         /nix/store/zmsvll87wdg1rp1gb36xaa6jyd2xm6k6-notmuch-0.40-bindingconfig
error: Build failed due to failed dependency
error: Cannot build '/nix/store/f3hsh9hri09qc4ig12rk77wpmyxqgl0a-aerc-0.21.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/42saz0k9g2iwy3k8032lc59lbhn13dph-aerc-0.21.0
error: Build failed due to failed dependency
```


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/eval/1826077?filter=aerc

### Relevant log output

```console
In file included from nsterm.m:31:
In file included from ./config.h:3478:
./conf_post.h:61:9: error: unknown type name 'bool'
   61 | typedef bool bool_bf;
      |         ^
In file included from nsfns.m:31:
In file included from ./config.h:3478:
./conf_post.h:61:9: error: unknown type name 'bool'
   61 | typedef bool bool_bf;
      |         ^
In file included from nsterm.m:41:
../lib/c-ctype.h:169:16: error: unknown type name 'bool'
  169 | C_CTYPE_INLINE bool
      |                ^
../lib/c-ctype.h:177:14: error: use of undeclared identifier 'true'
  177 |       return true;
      |              ^~~~
../lib/c-ctype.h:179:14: error: use of undeclared identifier 'false'
  179 |       return false;
      |              ^~~~~
../lib/c-ctype.h:183:16: error: unknown type name 'bool'
  183 | C_CTYPE_INLINE bool
      |                ^
../lib/c-ctype.h:190:14: error: use of undeclared identifier 'true'
  190 |       return true;
      |              ^~~~
../lib/c-ctype.h:192:14: error: use of undeclared identifier 'false'
  192 |       return false;
      |              ^~~~~
../lib/c-ctype.h:198:16: error: unknown type name 'bool'
  198 | C_CTYPE_INLINE bool
      |                ^
../lib/c-ctype.h:209:14: error: use of undeclared identifier 'true'
  209 |       return true;
      |              ^~~~
../lib/c-ctype.h:211:14: error: use of undeclared identifier 'false'
  211 |       return false;
      |              ^~~~~
../lib/c-ctype.h:215:16: error: unknown type name 'bool'
  215 | C_CTYPE_INLINE bool
      |                ^
../lib/c-ctype.h:221:16: error: unknown type name 'bool'
  221 | C_CTYPE_INLINE bool
      |                ^
../lib/c-ctype.h:227:14: error: use of undeclared identifier 'true'
  227 |       return true;
      |              ^~~~
../lib/c-ctype.h:229:14: error: use of undeclared identifier 'false'
  229 |       return false;
      |              ^~~~~
../lib/c-ctype.h:233:16: error: unknown type name 'bool'
  233 | C_CTYPE_INLINE bool
      |                ^
../lib/c-ctype.h:239:14: error: use of undeclared identifier 'true'
  239 |       return true;
      |              ^~~~
../lib/c-ctype.h:241:14: error: use of undeclared identifier 'false'
  241 |       return false;
      |              ^~~~~
../lib/c-ctype.h:245:16: error: unknown type name 'bool'
  245 | C_CTYPE_INLINE bool
      |                ^
../lib/c-ctype.h:254:14: error: use of undeclared identifier 'true'
  254 |       return true;
      |              ^~~~
fatal error: too many errors emitted, stopping now [-ferror-limit=]
In file included from nsfns.m:36:
./lisp.h:245:26: error: unknown type name 'bool'
  245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
      |                          ^
./lisp.h:594:56: error: use of undeclared identifier 'false'
  594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
      |                                                        ^~~~~
./lisp.h:628:8: error: unknown type name 'bool'
  628 | extern bool initialized;
      |        ^
./lisp.h:633:3: error: unknown type name 'bool'
  633 |   bool will_dump_ : 1;
      |   ^
./lisp.h:634:3: error: unknown type name 'bool'
  634 |   bool will_bootstrap_ : 1;
      |   ^
./lisp.h:638:3: error: unknown type name 'bool'
  638 |   bool will_dump_with_pdumper_ : 1;
      |   ^
./lisp.h:641:3: error: unknown type name 'bool'
  641 |   bool dumped_with_pdumper_ : 1;
      |   ^
./lisp.h:653:8: error: unknown type name 'bool'
  653 | INLINE bool
      |        ^
./lisp.h:663:8: error: unknown type name 'bool'
  663 | INLINE bool
      |        ^
./lisp.h:673:8: error: unknown type name 'bool'
  673 | INLINE bool
      |        ^
./lisp.h:683:8: error: unknown type name 'bool'
  683 | INLINE bool
      |        ^
./lisp.h:693:8: error: unknown type name 'bool'
  693 | INLINE bool
      |        ^
./lisp.h:699:10: error: use of undeclared identifier 'false'
  699 |   return false;
      |          ^~~~~
./lisp.h:703:8: error: unknown type name 'bool'
  703 | INLINE bool
      |        ^
./lisp.h:709:10: error: use of undeclared identifier 'false'
  709 |   return false;
      |          ^~~~~
./lisp.h:716:8: error: unknown type name 'bool'
  716 | INLINE bool
      |        ^
./lisp.h:722:10: error: use of undeclared identifier 'true'
  722 |   return true;
      |          ^~~~
./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
  772 | (TAGGEDP) (Lisp_Object a, enum Lisp_Type tag)
      |  ^
  773 | {
fatal error: too many errors emitted, stopping now [-ferror-limit=]
  CC       nsselect.o
In file included from nsmenu.m:26:
In file included from ./config.h:3478:
./conf_post.h:61:9: error: unknown type name 'bool'
   61 | typedef bool bool_bf;
      |         ^
In file included from nsmenu.m:28:
./lisp.h:245:26: error: unknown type name 'bool'
  245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
      |                          ^
./lisp.h:594:56: error: use of undeclared identifier 'false'
  594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
      |                                                        ^~~~~
./lisp.h:628:8: error: unknown type name 'bool'
  628 | extern bool initialized;
      |        ^
./lisp.h:633:3: error: unknown type name 'bool'
  633 |   bool will_dump_ : 1;
      |   ^
./lisp.h:634:3: error: unknown type name 'bool'
  634 |   bool will_bootstrap_ : 1;
      |   ^
./lisp.h:638:3: error: unknown type name 'bool'
  638 |   bool will_dump_with_pdumper_ : 1;
      |   ^
./lisp.h:641:3: error: unknown type name 'bool'
  641 |   bool dumped_with_pdumper_ : 1;
      |   ^
./lisp.h:653:8: error: unknown type name 'bool'
  653 | INLINE bool
      |        ^
./lisp.h:663:8: error: unknown type name 'bool'
  663 | INLINE bool
      |        ^
./lisp.h:673:8: error: unknown type name 'bool'
  673 | INLINE bool
      |        ^
./lisp.h:683:8: error: unknown type name 'bool'
  683 | INLINE bool
      |        ^
./lisp.h:693:8: error: unknown type name 'bool'
  693 | INLINE bool
      |        ^
./lisp.h:699:10: error: use of undeclared identifier 'false'
  699 |   return false;
      |          ^~~~~
./lisp.h:703:8: error: unknown type name 'bool'
  703 | INLINE bool
      |        ^
./lisp.h:709:10: error: use of undeclared identifier 'false'
  709 |   return false;
      |          ^~~~~
./lisp.h:716:8: error: unknown type name 'bool'
  716 | INLINE bool
      |        ^
./lisp.h:722:10: error: use of undeclared identifier 'true'
  722 |   return true;
      |          ^~~~
./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
  772 | (TAGGEDP) (Lisp_Object a, enum Lisp_Type tag)
      |  ^
  773 | {
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [Makefile:459: nsfns.o] Error 1
make[2]: *** Waiting for unfinished jobs....
20 errors generated.
make[2]: *** [Makefile:459: nsterm.o] Error 1
20 errors generated.
make[2]: *** [Makefile:459: nsmenu.o] Error 1
make[2]: Leaving directory '/nix/var/nix/builds/nix-45537-4234997616/emacs/src'
make[1]: *** [Makefile:554: src] Error 2
make[1]: Leaving directory '/nix/var/nix/builds/nix-45537-4234997616/emacs'
make[1]: Entering directory '/nix/var/nix/builds/nix-45537-4234997616/emacs'
***
*** "make all" failed with exit status 2.
***
*** You could try to:
*** - run "make bootstrap", which might fix the problem
*** - run "make V=1", which displays the full commands invoked by make,
***   to further investigate the problem
***
make[1]: *** [Makefile:418: advice-on-failure] Error 2
make[1]: Leaving directory '/nix/var/nix/builds/nix-45537-4234997616/emacs'
make: *** [Makefile:374: all] Error 2
```

### Additional context

_No response_

### System metadata

```console
$ nix-shell --packages nix-info --run "nix-info --markdown"

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - nixpkgs: `/nix/store/577kjzff3nrdfarj3jdk6haznqscss02-source`
```

```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`

 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - nixpkgs: `/nix/store/577kjzff3nrdfarj3jdk6haznqscss02-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529547
