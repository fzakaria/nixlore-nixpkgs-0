From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] motif: fix build with GCC 15
Date: Thu, 18 Dec 2025 06:32:16 +0000
Message-ID: <471861.c3668614906@nixpkgs.nixlore.dev>
In-Reply-To: <471861@nixpkgs.nixlore.dev>
References: <471861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471861#issuecomment-3668614906
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471861`
Commit: `0c90beea4c56b907fb1ee26a2ffed92905996672`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- alliance
- cdesktopenv
- cernlib
- nedit
- xastir
- xephem

  :white_check_mark: 6 packages built:

- catclock
- ddd
- motif
- snd
- soxt
- xbill

---

Error logs: `x86_64-linux`

alliance
<pre>/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DPACKAGE_NAME=\&quot;\&quot; -DPACKAGE_TARNAME=\&quot;\&quot; -DPACKAGE_VERSION=\&quot;\&quot; -DPACKAGE_STRING=\&quot;\&quot; -DPACKAGE_BUGREPORT=\&quot;\&quot; -DPACKAGE_URL=\&quot;\&quot; -DPACKAGE=\&quot;alliance\&quot; -DVERSION=\&quot;5.0\&quot; -DYYTEXT_POINTER=1 -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\&quot;.libs/\&quot; -DHAVE_FCNTL_H=1 -DHAVE_MALLOC_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_TIME_H=1 -DHAVE_UNISTD_H=1 -DHAVE_STRINGS_H=1 -DHAVE_UNISTD_H=1 -DHAVE_LIBM=1 -DHAVE_LIBM=1 -DHAVE_LIBM=1 -DHAVE_LIBM=1 -DHAVE_FORK=1 -DHAVE_VFORK=1 -DHAVE_WORKING_VFORK=1 -DHAVE_WORKING_FORK=1 -DHAVE_SYS_WAIT_H=1 -DRETSIGTYPE=void -DHAVE_MOTIF=1 -DHAVE_XPM=1 -DHAVE_XPM=1 -DHAVE_X11_XPM_H=1 -DHAVE_XP=1 -DHAVE_MOTIF=1 -DHAVE_XMUSEVERSION=1 -DHAVE_XMINSTALLIMAGE=1 -DALLIANCE_VERSION=\&quot;5.0\&quot; -DALLIANCE_TOP=\&quot;\&quot; -I.    -DTECHNO=\&quot;symbolic_cmos\&quot; -g -O2 -c -o mbk_sys.lo mbk_sys.c
libtool: compile:  gcc -DPACKAGE_NAME=\&quot;\&quot; -DPACKAGE_TARNAME=\&quot;\&quot; -DPACKAGE_VERSION=\&quot;\&quot; -DPACKAGE_STRING=\&quot;\&quot; -DPACKAGE_BUGREPORT=\&quot;\&quot; -DPACKAGE_URL=\&quot;\&quot; -DPACKAGE=\&quot;alliance\&quot; -DVERSION=\&quot;5.0\&quot; -DYYTEXT_POINTER=1 -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\&quot;.libs/\&quot; -DHAVE_FCNTL_H=1 -DHAVE_MALLOC_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_TIME_H=1 -DHAVE_UNISTD_H=1 -DHAVE_STRINGS_H=1 -DHAVE_UNISTD_H=1 -DHAVE_LIBM=1 -DHAVE_LIBM=1 -DHAVE_LIBM=1 -DHAVE_LIBM=1 -DHAVE_FORK=1 -DHAVE_VFORK=1 -DHAVE_WORKING_VFORK=1 -DHAVE_WORKING_FORK=1 -DHAVE_SYS_WAIT_H=1 -DRETSIGTYPE=void -DHAVE_MOTIF=1 -DHAVE_XPM=1 -DHAVE_XPM=1 -DHAVE_X11_XPM_H=1 -DHAVE_XP=1 -DHAVE_MOTIF=1 -DHAVE_XMUSEVERSION=1 -DHAVE_XMINSTALLIMAGE=1 -DALLIANCE_VERSION=\&quot;5.0\&quot; -DALLIANCE_TOP=\&quot;\&quot; -I. -DTECHNO=\&quot;symbolic_cmos\&quot; -g -O2 -c mbk_sys.c  -fPIC -DPIC -o .libs/mbk_sys.o
/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DPACKAGE_NAME=\&quot;\&quot; -DPACKAGE_TARNAME=\&quot;\&quot; -DPACKAGE_VERSION=\&quot;\&quot; -DPACKAGE_STRING=\&quot;\&quot; -DPACKAGE_BUGREPORT=\&quot;\&quot; -DPACKAGE_URL=\&quot;\&quot; -DPACKAGE=\&quot;alliance\&quot; -DVERSION=\&quot;5.0\&quot; -DYYTEXT_POINTER=1 -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\&quot;.libs/\&quot; -DHAVE_FCNTL_H=1 -DHAVE_MALLOC_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_TIME_H=1 -DHAVE_UNISTD_H=1 -DHAVE_STRINGS_H=1 -DHAVE_UNISTD_H=1 -DHAVE_LIBM=1 -DHAVE_LIBM=1 -DHAVE_LIBM=1 -DHAVE_LIBM=1 -DHAVE_FORK=1 -DHAVE_VFORK=1 -DHAVE_WORKING_VFORK=1 -DHAVE_WORKING_FORK=1 -DHAVE_SYS_WAIT_H=1 -DRETSIGTYPE=void -DHAVE_MOTIF=1 -DHAVE_XPM=1 -DHAVE_XPM=1 -DHAVE_X11_XPM_H=1 -DHAVE_XP=1 -DHAVE_MOTIF=1 -DHAVE_XMUSEVERSION=1 -DHAVE_XMINSTALLIMAGE=1 -DALLIANCE_VERSION=\&quot;5.0\&quot; -DALLIANCE_TOP=\&quot;\&quot; -I.    -DTECHNO=\&quot;symbolic_cmos\&quot; -g -O2 -c -o mbk_util.lo mbk_util.c
libtool: compile:  gcc -DPACKAGE_NAME=\&quot;\&quot; -DPACKAGE_TARNAME=\&quot;\&quot; -DPACKAGE_VERSION=\&quot;\&quot; -DPACKAGE_STRING=\&quot;\&quot; -DPACKAGE_BUGREPORT=\&quot;\&quot; -DPACKAGE_URL=\&quot;\&quot; -DPACKAGE=\&quot;alliance\&quot; -DVERSION=\&quot;5.0\&quot; -DYYTEXT_POINTER=1 -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\&quot;.libs/\&quot; -DHAVE_FCNTL_H=1 -DHAVE_MALLOC_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_TIME_H=1 -DHAVE_UNISTD_H=1 -DHAVE_STRINGS_H=1 -DHAVE_UNISTD_H=1 -DHAVE_LIBM=1 -DHAVE_LIBM=1 -DHAVE_LIBM=1 -DHAVE_LIBM=1 -DHAVE_FORK=1 -DHAVE_VFORK=1 -DHAVE_WORKING_VFORK=1 -DHAVE_WORKING_FORK=1 -DHAVE_SYS_WAIT_H=1 -DRETSIGTYPE=void -DHAVE_MOTIF=1 -DHAVE_XPM=1 -DHAVE_XPM=1 -DHAVE_X11_XPM_H=1 -DHAVE_XP=1 -DHAVE_MOTIF=1 -DHAVE_XMUSEVERSION=1 -DHAVE_XMINSTALLIMAGE=1 -DALLIANCE_VERSION=\&quot;5.0\&quot; -DALLIANCE_TOP=\&quot;\&quot; -I. -DTECHNO=\&quot;symbolic_cmos\&quot; -g -O2 -c mbk_util.c  -fPIC -DPIC -o .libs/mbk_util.o
mbk_util.c:1476:6: error: conflicting types for &#x27;viewht&#x27;; have &#x27;void(ht *, char * (*)(void *))&#x27; {aka &#x27;void(struct htable *, char * (*)(void *))&#x27;}
 1476 | void viewht(ht *pTable, char *(*pout)(void *))
      |      ^~~~~~
In file included from mbk_util.c:43:
mut.h:295:26: note: previous declaration of &#x27;viewht&#x27; with type &#x27;void(ht *, char * (*)(void))&#x27; {aka &#x27;void(struct htable *, char * (*)(void))&#x27;}
  295 |   extern           void  viewht __P((ht *pTable, char *(*pout)()));
      |                          ^~~~~~
mbk_util.c: In function &#x27;mbkexit&#x27;:
mbk_util.c:1731:6: error: too many arguments to function &#x27;MBK_EXIT_FUNCTION&#x27;; expected 0, have 1
 1731 |     (*MBK_EXIT_FUNCTION)( ExitValue );
      |     ~^~~~~~~~~~~~~~~~~~~  ~~~~~~~~~
make[2]: *** [Makefile:809: mbk_util.lo] Error 1
make[2]: Leaving directory &#x27;/build/src/mbk/src&#x27;
make[1]: *** [Makefile:530: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/src/mbk&#x27;
make: *** [Makefile:579: all-recursive] Error 1</pre>

cdesktopenv
<pre>   36 | typedef int bool;
      | ^~~~~~~
make[2]: *** [Makefile:462: directive.o] Error 1
make[2]: *** [Makefile:462: eval.o] Error 1
make[2]: *** [Makefile:462: place.o] Error 1
make[2]: *** [Makefile:462: main.o] Error 1
In file included from files.c:37:
bool.h:36:13: error: &#x27;bool&#x27; cannot be defined via &#x27;typedef&#x27;
   36 | typedef int bool;
      |             ^~~~
bool.h:36:13: note: &#x27;bool&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
bool.h:36:1: warning: useless type name in empty declaration
   36 | typedef int bool;
      | ^~~~~~~
make[2]: *** [Makefile:462: macro.o] Error 1
make[2]: *** [Makefile:462: files.o] Error 1
make[2]: Leaving directory &#x27;/build/cde-2.5.1/util/tradcpp&#x27;
make[1]: *** [Makefile:438: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/cde-2.5.1/util&#x27;
make: *** [Makefile:586: all-recursive] Error 1</pre>

cernlib
<pre>[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/gen/v/nranf.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/gen/v/norranux.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/gen/x/erprip.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/gen/x/pripar.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/gen/x/strag.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/gen/x/vomas.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/hbook/hdiff/hbnsum.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/hbook/hdiff/hdbaop.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/hbook/hdiff/hdbcop.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/hbook/hdiff/hdbini.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/hbook/hdiff/hdbprf.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/hbook/hdiff/hdbsop.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/hbook/hdiff/hdiff.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/hbook/hdiff/hdiffb.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/hbook/hdiff/hgcont.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/hbook/hdiff/hlbino.F.o
[ 12%] Building Fortran object mathlib/CMakeFiles/mathlib_static.dir/hbook/hdiff/hlnfct.F.o
[ 12%] Linking Fortran static library libmathlib.a
[ 12%] Built target mathlib_static
make: *** [Makefile:146: all] Error 2</pre>

nedit
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash linux
(cd util; \
    make -f Makefile.linux libNUtil.a)
make[1]: Entering directory &#x27;/build/nedit-5.7/util&#x27;
cc -O -I/usr/X11R6/include -DUSE_DIRENT -DUSE_LPR_PRINT_CMD   -c -o DialogF.o DialogF.c
cc -O -I/usr/X11R6/include -DUSE_DIRENT -DUSE_LPR_PRINT_CMD   -c -o getfiles.o getfiles.c
getfiles.c: In function &#x27;replacementDirSearchProc&#x27;:
getfiles.c:1076:6: error: too many arguments to function &#x27;OrigDirSearchProc&#x27;; expected 0, have 2
 1076 |     (*OrigDirSearchProc)(w, searchData);
      |     ~^~~~~~~~~~~~~~~~~~~ ~
getfiles.c: In function &#x27;replacementFileSearchProc&#x27;:
getfiles.c:1092:6: error: too many arguments to function &#x27;OrigFileSearchProc&#x27;; expected 0, have 2
 1092 |     (*OrigFileSearchProc)(w, searchData);
      |     ~^~~~~~~~~~~~~~~~~~~~ ~
make[1]: *** [&lt;builtin&gt;: getfiles.o] Error 1
make[1]: Leaving directory &#x27;/build/nedit-5.7/util&#x27;
make: *** [Makefile:25: linux] Error 2</pre>

xephem
<pre>explodegif.c:83:14: note: declared here
   83 | static void  DoInterlace();
      |              ^~~~~~~~~~~
explodegif.c:540:53: error: too many arguments to function &#x27;DoInterlace&#x27;; expected 0, have 1
  540 |                 else  for (i=OutCount-1; i&gt;=0; i--) DoInterlace(OutCode[i]);
      |                                                     ^~~~~~~~~~~ ~~~~~~~~~~
explodegif.c:83:14: note: declared here
   83 | static void  DoInterlace();
      |              ^~~~~~~~~~~
explodegif.c: In function &#x27;DoInterlace&#x27;:
explodegif.c:607:13: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
  607 | static void DoInterlace(Index)
      |             ^~~~~~~~~~~
explodegif.c: In function &#x27;gifError&#x27;:
explodegif.c:657:12: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
  657 | static int gifError(pinfo, st)
      |            ^~~~~~~~
make[1]: *** [&lt;builtin&gt;: explodegif.o] Error 1
make[1]: Leaving directory &#x27;/build/source/libip&#x27;
make: *** [Makefile:205: libs] Error 2</pre>
