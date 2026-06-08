From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emacs
Date: Mon, 08 Jun 2026 14:37:41 +0000
Message-ID: <529554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529554
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Attempt to build emacs

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
emacs> In file included from nsterm.m:31:
emacs> In file included from ./config.h:3478:
emacs> ./conf_post.h:61:9: error: unknown type name 'bool'
emacs>    61 | typedef bool bool_bf;
emacs>       |         ^
emacs>   CC       nsimage.o
emacs> In file included from nsfns.m:31:
emacs> In file included from ./config.h:3478:
emacs> ./conf_post.h:61:9: error: unknown type name 'bool'
emacs>    61 | typedef bool bool_bf;
emacs>       |         ^
emacs> In file included from nsterm.m:41:
emacs> ../lib/c-ctype.h:169:16: error: unknown type name 'bool'
emacs>   169 | C_CTYPE_INLINE bool
emacs>       |                ^
emacs> ../lib/c-ctype.h:177:14: error: use of undeclared identifier 'true'
emacs>   177 |       return true;
emacs>       |              ^~~~
emacs> ../lib/c-ctype.h:179:14: error: use of undeclared identifier 'false'
emacs>   179 |       return false;
emacs>       |              ^~~~~
emacs> ../lib/c-ctype.h:183:16: error: unknown type name 'bool'
emacs>   183 | C_CTYPE_INLINE bool
emacs>       |                ^
emacs> ../lib/c-ctype.h:190:14: error: use of undeclared identifier 'true'
emacs>   190 |       return true;
emacs>       |              ^~~~
emacs> ../lib/c-ctype.h:192:14: error: use of undeclared identifier 'false'
emacs>   192 |       return false;
emacs>       |              ^~~~~
emacs> ../lib/c-ctype.h:198:16: error: unknown type name 'bool'
emacs>   198 | C_CTYPE_INLINE bool
emacs>       |                ^
emacs> ../lib/c-ctype.h:209:14: error: use of undeclared identifier 'true'
emacs>   209 |       return true;
emacs>       |              ^~~~
emacs> ../lib/c-ctype.h:211:14: error: use of undeclared identifier 'false'
emacs>   211 |       return false;
emacs>       |              ^~~~~
emacs> ../lib/c-ctype.h:215:16: error: unknown type name 'bool'
emacs>   215 | C_CTYPE_INLINE bool
emacs>       |                ^
emacs> ../lib/c-ctype.h:221:16: error: unknown type name 'bool'
emacs>   221 | C_CTYPE_INLINE bool
emacs>       |                ^
emacs> ../lib/c-ctype.h:227:14: error: use of undeclared identifier 'true'
emacs>   227 |       return true;
emacs>       |              ^~~~
emacs> ../lib/c-ctype.h:229:14: error: use of undeclared identifier 'false'
emacs>   229 |       return false;
emacs>       |              ^~~~~
emacs> ../lib/c-ctype.h:233:16: error: unknown type name 'bool'
emacs>   233 | C_CTYPE_INLINE bool
emacs>       |                ^
emacs> ../lib/c-ctype.h:239:14: error: use of undeclared identifier 'true'
emacs>   239 |       return true;
emacs>       |              ^~~~
emacs> ../lib/c-ctype.h:241:14: error: use of undeclared identifier 'false'
emacs>   241 |       return false;
emacs>       |              ^~~~~
emacs> ../lib/c-ctype.h:245:16: error: unknown type name 'bool'
emacs>   245 | C_CTYPE_INLINE bool
emacs>       |                ^
emacs> ../lib/c-ctype.h:254:14: error: use of undeclared identifier 'true'
emacs>   254 |       return true;
emacs>       |              ^~~~
emacs> fatal error: too many errors emitted, stopping now [-ferror-limit=]
emacs>   CC       macfont.o
emacs> In file included from nsmenu.m:26:
emacs> In file included from ./config.h:3478:
emacs> ./conf_post.h:61:9: error: unknown type name 'bool'
emacs>    61 | typedef bool bool_bf;
emacs>       |         ^
emacs> In file included from nsfns.m:36:
emacs> ./lisp.h:245:26: error: unknown type name 'bool'
emacs>   245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
emacs>       |                          ^
emacs> ./lisp.h:594:56: error: use of undeclared identifier 'false'
emacs>   594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
emacs>       |                                                        ^~~~~
emacs> ./lisp.h:628:8: error: unknown type name 'bool'
emacs>   628 | extern bool initialized;
emacs>       |        ^
emacs> ./lisp.h:633:3: error: unknown type name 'bool'
emacs>   633 |   bool will_dump_ : 1;
emacs>       |   ^
emacs> ./lisp.h:634:3: error: unknown type name 'bool'
emacs>   634 |   bool will_bootstrap_ : 1;
emacs>       |   ^
emacs> ./lisp.h:638:3: error: unknown type name 'bool'
emacs>   638 |   bool will_dump_with_pdumper_ : 1;
emacs>       |   ^
emacs> ./lisp.h:641:3: error: unknown type name 'bool'
emacs>   641 |   bool dumped_with_pdumper_ : 1;
emacs>       |   ^
emacs> ./lisp.h:653:8: error: unknown type name 'bool'
emacs>   653 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:663:8: error: unknown type name 'bool'
emacs>   663 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:673:8: error: unknown type name 'bool'
emacs>   673 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:683:8: error: unknown type name 'bool'
emacs>   683 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:693:8: error: unknown type name 'bool'
emacs>   693 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:699:10: error: use of undeclared identifier 'false'
emacs>   699 |   return false;
emacs>       |          ^~~~~
emacs> ./lisp.h:703:8: error: unknown type name 'bool'
emacs>   703 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:709:10: error: use of undeclared identifier 'false'
emacs>   709 |   return false;
emacs>       |          ^~~~~
emacs> ./lisp.h:716:8: error: unknown type name 'bool'
emacs>   716 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:722:10: error: use of undeclared identifier 'true'
emacs>   722 |   return true;
emacs>       |          ^~~~
emacs> ./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
emacs>   772 | (TAGGEDP) (Lisp_Object a, enum Lisp_Type tag)
emacs>       |  ^
emacs>   773 | {
emacs> fatal error: too many errors emitted, stopping now [-ferror-limit=]
emacs> In file included from nsmenu.m:28:
emacs> ./lisp.h:245:26: error: unknown type name 'bool'
emacs>   245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
emacs>       |                          ^
emacs> ./lisp.h:594:56: error: use of undeclared identifier 'false'
emacs>   594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
emacs>       |                                                        ^~~~~
emacs> ./lisp.h:628:8: error: unknown type name 'bool'
emacs>   628 | extern bool initialized;
emacs>       |        ^
emacs> ./lisp.h:633:3: error: unknown type name 'bool'
emacs>   633 |   bool will_dump_ : 1;
emacs>       |   ^
emacs> ./lisp.h:634:3: error: unknown type name 'bool'
emacs>   634 |   bool will_bootstrap_ : 1;
emacs>       |   ^
emacs> ./lisp.h:638:3: error: unknown type name 'bool'
emacs>   638 |   bool will_dump_with_pdumper_ : 1;
emacs>       |   ^
emacs> ./lisp.h:641:3: error: unknown type name 'bool'
emacs>   641 |   bool dumped_with_pdumper_ : 1;
emacs>       |   ^
emacs> ./lisp.h:653:8: error: unknown type name 'bool'
emacs>   653 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:663:8: error: unknown type name 'bool'
emacs>   663 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:673:8: error: unknown type name 'bool'
emacs>   673 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:683:8: error: unknown type name 'bool'
emacs>   683 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:693:8: error: unknown type name 'bool'
emacs>   693 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:699:10: error: use of undeclared identifier 'false'
emacs>   699 |   return false;
emacs>       |          ^~~~~
emacs> ./lisp.h:703:8: error: unknown type name 'bool'
emacs>   703 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:709:10: error: use of undeclared identifier 'false'
emacs>   709 |   return false;
emacs>       |          ^~~~~
emacs> ./lisp.h:716:8: error: unknown type name 'bool'
emacs>   716 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:722:10: error: use of undeclared identifier 'true'
emacs>   722 |   return true;
emacs>       |          ^~~~
emacs> ./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
emacs>   772 | (TAGGEDP) (Lisp_Object a, enum Lisp_Type tag)
emacs>       |  ^
emacs>   773 | {
emacs> fatal error: too many errors emitted, stopping now [-ferror-limit=]
emacs> In file included from nsselect.m:28:
emacs> In file included from ./config.h:3478:
emacs> ./conf_post.h:61:9: error: unknown type name 'bool'
emacs>    61 | typedef bool bool_bf;
emacs>       |         ^
emacs> In file included from nsselect.m:30:
emacs> ./lisp.h:245:26: error: unknown type name 'bool'
emacs>   245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
emacs>       |                          ^
emacs> ./lisp.h:594:56: error: use of undeclared identifier 'false'
emacs>   594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
emacs>       |                                                        ^~~~~
emacs> ./lisp.h:628:8: error: unknown type name 'bool'
emacs>   628 | extern bool initialized;
emacs>       |        ^
emacs> ./lisp.h:633:3: error: unknown type name 'bool'
emacs>   633 |   bool will_dump_ : 1;
emacs>       |   ^
emacs> ./lisp.h:634:3: error: unknown type name 'bool'
emacs>   634 |   bool will_bootstrap_ : 1;
emacs>       |   ^
emacs> ./lisp.h:638:3: error: unknown type name 'bool'
emacs>   638 |   bool will_dump_with_pdumper_ : 1;
emacs>       |   ^
emacs> ./lisp.h:641:3: error: unknown type name 'bool'
emacs>   641 |   bool dumped_with_pdumper_ : 1;
emacs>       |   ^
emacs> ./lisp.h:653:8: error: unknown type name 'bool'
emacs>   653 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:663:8: error: unknown type name 'bool'
emacs>   663 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:673:8: error: unknown type name 'bool'
emacs>   673 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:683:8: error: unknown type name 'bool'
emacs>   683 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:693:8: error: unknown type name 'bool'
emacs>   693 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:699:10: error: use of undeclared identifier 'false'
emacs>   699 |   return false;
emacs>       |          ^~~~~
emacs> ./lisp.h:703:8: error: unknown type name 'bool'
emacs>   703 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:709:10: error: use of undeclared identifier 'false'
emacs>   709 |   return false;
emacs>       |          ^~~~~
emacs> ./lisp.h:716:8: error: unknown type name 'bool'
emacs>   716 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:722:10: error: use of undeclared identifier 'true'
emacs>   722 |   return true;
emacs>       |          ^~~~
emacs> ./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
emacs>   772 | (TAGGEDP) (Lisp_Object a, enum Lisp_Type tag)
emacs>       |  ^
emacs>   773 | {
emacs> fatal error: too many errors emitted, stopping now [-ferror-limit=]
emacs> In file included from nsimage.m:30:
emacs> In file included from ./config.h:3478:
emacs> ./conf_post.h:61:9: error: unknown type name 'bool'
emacs>    61 | typedef bool bool_bf;
emacs>       |         ^
emacs> In file included from nsimage.m:32:
emacs> ./lisp.h:245:26: error: unknown type name 'bool'
emacs>   245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
emacs>       |                          ^
emacs> ./lisp.h:594:56: error: use of undeclared identifier 'false'
emacs>   594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
emacs>       |                                                        ^~~~~
emacs> ./lisp.h:628:8: error: unknown type name 'bool'
emacs>   628 | extern bool initialized;
emacs>       |        ^
emacs> ./lisp.h:633:3: error: unknown type name 'bool'
emacs>   633 |   bool will_dump_ : 1;
emacs>       |   ^
emacs> ./lisp.h:634:3: error: unknown type name 'bool'
emacs>   634 |   bool will_bootstrap_ : 1;
emacs>       |   ^
emacs> ./lisp.h:638:3: error: unknown type name 'bool'
emacs>   638 |   bool will_dump_with_pdumper_ : 1;
emacs>       |   ^
emacs> ./lisp.h:641:3: error: unknown type name 'bool'
emacs>   641 |   bool dumped_with_pdumper_ : 1;
emacs>       |   ^
emacs> ./lisp.h:653:8: error: unknown type name 'bool'
emacs>   653 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:663:8: error: unknown type name 'bool'
emacs>   663 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:673:8: error: unknown type name 'bool'
emacs>   673 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:683:8: error: unknown type name 'bool'
emacs>   683 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:693:8: error: unknown type name 'bool'
emacs>   693 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:699:10: error: use of undeclared identifier 'false'
emacs>   699 |   return false;
emacs>       |          ^~~~~
emacs> ./lisp.h:703:8: error: unknown type name 'bool'
emacs>   703 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:709:10: error: use of undeclared identifier 'false'
emacs>   709 |   return false;
emacs>       |          ^~~~~
emacs>   CC       nsxwidget.o
emacs> ./lisp.h:716:8: error: unknown type name 'bool'
emacs>   716 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:722:10: error: use of undeclared identifier 'true'
emacs>   722 |   return true;
emacs>       |          ^~~~
emacs> ./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
emacs>   772 | (TAGGEDP) (Lisp_Object a, enum Lisp_Type tag)
emacs>       |  ^
emacs>   773 | {
emacs> fatal error: too many errors emitted, stopping now [-ferror-limit=]
emacs> In file included from macfont.m:22:
emacs> In file included from ./config.h:3478:
emacs> ./conf_post.h:61:9: error: unknown type name 'bool'
emacs>    61 | typedef bool bool_bf;
emacs>       |         ^
emacs> In file included from macfont.m:24:
emacs> ./lisp.h:245:26: error: unknown type name 'bool'
emacs>   245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
emacs>       |                          ^
emacs> ./lisp.h:594:56: error: use of undeclared identifier 'false'
emacs>   594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
emacs>       |                                                        ^~~~~
emacs> ./lisp.h:628:8: error: unknown type name 'bool'
emacs>   628 | extern bool initialized;
emacs>       |        ^
emacs> ./lisp.h:633:3: error: unknown type name 'bool'
emacs>   633 |   bool will_dump_ : 1;
emacs>       |   ^
emacs> ./lisp.h:634:3: error: unknown type name 'bool'
emacs>   634 |   bool will_bootstrap_ : 1;
emacs>       |   ^
emacs> ./lisp.h:638:3: error: unknown type name 'bool'
emacs>   638 |   bool will_dump_with_pdumper_ : 1;
emacs>       |   ^
emacs> ./lisp.h:641:3: error: unknown type name 'bool'
emacs>   641 |   bool dumped_with_pdumper_ : 1;
emacs>       |   ^
emacs> ./lisp.h:653:8: error: unknown type name 'bool'
emacs>   653 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:663:8: error: unknown type name 'bool'
emacs>   663 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:673:8: error: unknown type name 'bool'
emacs>   673 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:683:8: error: unknown type name 'bool'
emacs>   683 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:693:8: error: unknown type name 'bool'
emacs>   693 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:699:10: error: use of undeclared identifier 'false'
emacs>   699 |   return false;
emacs>       |          ^~~~~
emacs> ./lisp.h:703:8: error: unknown type name 'bool'
emacs>   703 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:709:10: error: use of undeclared identifier 'false'
emacs>   709 |   return false;
emacs>       |          ^~~~~
emacs> ./lisp.h:716:8: error: unknown type name 'bool'
emacs>   716 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:722:10: error: use of undeclared identifier 'true'
emacs>   722 |   return true;
emacs>       |          ^~~~
emacs> ./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
emacs>   772 | (TAGGEDP) (Lisp_Object a, enum Lisp_Type tag)
emacs>       |  ^
emacs>   773 | {
emacs> fatal error: too many errors emitted, stopping now [-ferror-limit=]
emacs>   CC       terminfo.o
emacs>   CC       lastfile.o
emacs> In file included from nsxwidget.m:20:
emacs> In file included from ./config.h:3478:
emacs> ./conf_post.h:61:9: error: unknown type name 'bool'
emacs>    61 | typedef bool bool_bf;
emacs>       |         ^
emacs> In file included from nsxwidget.m:22:
emacs> ./lisp.h:245:26: error: unknown type name 'bool'
emacs>   245 | DEFINE_GDB_SYMBOL_BEGIN (bool, USE_LSB_TAG)
emacs>       |                          ^
emacs> ./lisp.h:594:56: error: use of undeclared identifier 'false'
emacs>   594 | enum CHECK_LISP_OBJECT_TYPE { CHECK_LISP_OBJECT_TYPE = false };
emacs>       |                                                        ^~~~~
emacs> ./lisp.h:628:8: error: unknown type name 'bool'
emacs>   628 | extern bool initialized;
emacs>       |        ^
emacs> ./lisp.h:633:3: error: unknown type name 'bool'
emacs>   633 |   bool will_dump_ : 1;
emacs>       |   ^
emacs> ./lisp.h:634:3: error: unknown type name 'bool'
emacs>   634 |   bool will_bootstrap_ : 1;
emacs>       |   ^
emacs> ./lisp.h:638:3: error: unknown type name 'bool'
emacs>   638 |   bool will_dump_with_pdumper_ : 1;
emacs>       |   ^
emacs> ./lisp.h:641:3: error: unknown type name 'bool'
emacs>   641 |   bool dumped_with_pdumper_ : 1;
emacs>       |   ^
emacs> ./lisp.h:653:8: error: unknown type name 'bool'
emacs>   653 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:663:8: error: unknown type name 'bool'
emacs>   663 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:673:8: error: unknown type name 'bool'
emacs>   673 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:683:8: error: unknown type name 'bool'
emacs>   683 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:693:8: error: unknown type name 'bool'
emacs>   693 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:699:10: error: use of undeclared identifier 'false'
emacs>   699 |   return false;
emacs>       |          ^~~~~
emacs> ./lisp.h:703:8: error: unknown type name 'bool'
emacs>   703 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:709:10: error: use of undeclared identifier 'false'
emacs>   709 |   return false;
emacs>       |          ^~~~~
emacs> ./lisp.h:716:8: error: unknown type name 'bool'
emacs>   716 | INLINE bool
emacs>       |        ^
emacs> ./lisp.h:722:10: error: use of undeclared identifier 'true'
emacs>   722 |   return true;
emacs>       |          ^~~~
emacs> ./lisp.h:772:2: error: parameter 'TAGGEDP' was not declared, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
emacs>   772 | (TAGGEDP) (Lisp_Object a, enum Lisp_Type tag)
emacs>       |  ^
emacs>   773 | {
emacs> fatal error: too many errors emitted, stopping now [-ferror-limit=]
emacs> 20 errors generated.
emacs> make[2]: *** [Makefile:459: nsmenu.o] Error 1
emacs> make[2]: *** Waiting for unfinished jobs....
emacs> 20 errors generated.
emacs> make[2]: *** [Makefile:459: nsfns.o] Error 1
emacs> 20 errors generated.
emacs> make[2]: *** [Makefile:459: nsselect.o] Error 1
emacs> 20 errors generated.
emacs> make[2]: *** [Makefile:459: nsterm.o] Error 1
emacs> 20 errors generated.
emacs> make[2]: *** [Makefile:459: nsimage.o] Error 1
emacs> 20 errors generated.
emacs> make[2]: *** [Makefile:459: macfont.o] Error 1
emacs> 20 errors generated.
emacs> make[2]: *** [Makefile:459: nsxwidget.o] Error 1
emacs> make[2]: Leaving directory '/nix/var/nix/builds/nix-13729-1563202155/emacs/src'
emacs> make[1]: *** [Makefile:554: src] Error 2
emacs> make[1]: Leaving directory '/nix/var/nix/builds/nix-13729-1563202155/emacs'
emacs> make[1]: Entering directory '/nix/var/nix/builds/nix-13729-1563202155/emacs'
emacs> ***
emacs> *** "make all" failed with exit status 2.
emacs> ***
emacs> *** You could try to:
emacs> *** - run "make bootstrap", which might fix the problem
emacs> *** - run "make V=1", which displays the full commands invoked by make,
emacs> ***   to further investigate the problem
emacs> ***
emacs> make[1]: *** [Makefile:418: advice-on-failure] Error 2
emacs> make[1]: Leaving directory '/nix/var/nix/builds/nix-13729-1563202155/emacs'
emacs> make: *** [Makefile:374: all] Error 2
error: Cannot build '/nix/store/z1sqm1h5ry2kal3kpqgx2pcf6y0yqhv2-emacs-30.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/dx8yfsy9dm1szrbp93n8yicvrvi8w7db-emacs-30.2
       Last 25 log lines:
       > 20 errors generated.
       > make[2]: *** [Makefile:459: nsselect.o] Error 1
       > 20 errors generated.
       > make[2]: *** [Makefile:459: nsterm.o] Error 1
       > 20 errors generated.
       > make[2]: *** [Makefile:459: nsimage.o] Error 1
       > 20 errors generated.
       > make[2]: *** [Makefile:459: macfont.o] Error 1
       > 20 errors generated.
       > make[2]: *** [Makefile:459: nsxwidget.o] Error 1
       > make[2]: Leaving directory '/nix/var/nix/builds/nix-13729-1563202155/emacs/src'
       > make[1]: *** [Makefile:554: src] Error 2
       > make[1]: Leaving directory '/nix/var/nix/builds/nix-13729-1563202155/emacs'
       > make[1]: Entering directory '/nix/var/nix/builds/nix-13729-1563202155/emacs'
       > ***
       > *** "make all" failed with exit status 2.
       > ***
       > *** You could try to:
       > *** - run "make bootstrap", which might fix the problem
       > *** - run "make V=1", which displays the full commands invoked by make,
       > ***   to further investigate the problem
       > ***
       > make[1]: *** [Makefile:418: advice-on-failure] Error 2
       > make[1]: Leaving directory '/nix/var/nix/builds/nix-13729-1563202155/emacs'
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
error: Cannot build '/nix/store/y11s8k7zsv3hqdza8xjm3c49z7k8skw2-system-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xm4nljmh075sh6nwbaq8aapvrfl31k4n-system-applications
error: Cannot build '/nix/store/63dl8rm8b89n9212cfzb4qk1d9pnj49a-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rsxpmkh42jci9jz4hdqq96x38i11y486-system-path
error: Build failed due to failed dependency
error: Cannot build '/nix/store/20xgzhbz4cyy1cvdlsd4kxb2n68w2f5j-darwin-system-26.05.56c666e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bj1gm726651vq01154vypigip3l9l93c-darwin-system-26.05.56c666e
error: Cannot build '/nix/store/59lb7xmaw71aqn4mxd1kh87i16kl4h4j-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mvk5gfbdyb6vjy7pwjh37vsqfd63k3a6-etc
┏━ 7 Errors:
 ⋮
┃        > make[2]: *** [Makefile:459: nsselect.o] Error 1
┃        > 20 errors generated.
┃        > make[2]: *** [Makefile:459: nsterm.o] Error 1
┃        > 20 errors generated.
┃        > make[2]: *** [Makefile:459: nsimage.o] Error 1
┃        > 20 errors generated.
┃        > make[2]: *** [Makefile:459: macfont.o] Error 1
┃        > 20 errors generated.
┃        > make[2]: *** [Makefile:459: nsxwidget.o] Error 1
┃        > make[2]: Leaving directory '/nix/var/nix/builds/nix-13729-1563202155/emacs/src'
┃        > make[1]: *** [Makefile:554: src] Error 2
┃        > make[1]: Leaving directory '/nix/var/nix/builds/nix-13729-1563202155/emacs'
┃        > make[1]: Entering directory '/nix/var/nix/builds/nix-13729-1563202155/emacs'
┃        > ***
┃        > *** "make all" failed with exit status 2.
┃        > ***
┃        > *** You could try to:
┃        > *** - run "make bootstrap", which might fix the problem
┃        > *** - run "make V=1", which displays the full commands invoked by make,
┃        > ***   to further investigate the problem
┃        > ***
┃        > make[1]: *** [Makefile:418: advice-on-failure] Error 2
┃        > make[1]: Leaving directory '/nix/var/nix/builds/nix-13729-1563202155/emacs'
┃        > make: *** [Makefile:374: all] Error 2
┃        For full logs, run:
┃          nix log /nix/store/z1sqm1h5ry2kal3kpqgx2pcf6y0yqhv2-emacs-30.2.drv
┣━ Dependency Graph:
┃ ┌─ ⏸ system-applications waiting for 1 ⏵
┃ │        ┌─ ⏸ notmuch-0.40 waiting for 1 ⏵
┃ │     ┌─ ⏸ neomutt-20260105
┃ │     ├─ ⏵ emacs-30.2 (buildPhase) ⏱ 2m19s
┃ │  ┌─ ⏸ system-path
┃ ├─ ⏸ etc
┃ ⏸ darwin-system-26.05.56c666e
┣━━━ Builds
┗━ ∑ ⏵ 1 │ ✔ 0 │ ⏸ 6 │ ⚠ Exited with 7 errors reported by nix at 08:32:52 after 2m28s
Error:
   0: Failed to build Darwin configuration
   1: Command exited with status ExitStatus(Exited(1))

Location:
   crates/nh-core/src/command.rs:879

░▒▓   smayer using zsh on heresy …/nix-darwin    master b2eae76  08:32  ❌1
❯
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
this path will be fetched (1.7 KiB download, 4.3 KiB unpacked):
  /nix/store/f04hvy1qylrvhpdwqwmpnshcvljf8s1j-nix-info
copying path '/nix/store/f04hvy1qylrvhpdwqwmpnshcvljf8s1j-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.0) 2.34.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/577kjzff3nrdfarj3jdk6haznqscss02-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/529554
