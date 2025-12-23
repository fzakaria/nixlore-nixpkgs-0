From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging-next] Build failure: icoutils
Date: Tue, 23 Dec 2025 11:34:35 +0000
Message-ID: <473553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473553
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build nixpkgs/staging-next#icoutils

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/316598564

### Relevant log output

```console
rm -f libgnu.a
ar cr libgnu.a dirname.o basename.o dirname-lgpl.o basename-lgpl.o stripslash.o exitfail.o getprogname.o malloca.o progname.o stat-time.o unistd.o version-etc.o xmalloc.o xalloc-die.o xsize.o xstrndup.o xvasprintf.o xasprintf.o asnprintf.o localtime-buffer.o printf-args.o printf-parse.o vasnprintf.o
ranlib libgnu.a
make[4]: Leaving directory '/build/icoutils-0.32.3/lib'
make[3]: Leaving directory '/build/icoutils-0.32.3/lib'
make[2]: Leaving directory '/build/icoutils-0.32.3/lib'
Making all in common
make[2]: Entering directory '/build/icoutils-0.32.3/common'
gcc -DHAVE_CONFIG_H -I. -I..  -I../lib -I../lib  -fno-common -W -Wabi -Waddress -Waggressive-loop-optimizations -Wall -Wattributes -Wbad-function-cast -Wbool-compare -Wbool-operation -Wbuiltin-declaration-mismatch -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts -Wchkp -Wclobbered -Wcomment -Wcomments -Wcoverage-mismatch -Wcpp -Wdangling-else -Wdate-time -Wdeprecated -Wdeprecated-declarations -Wdesignated-init -Wdisabled-optimization -Wdiscarded-array-qualifiers -Wdiscarded-qualifiers -Wdiv-by-zero -Wdouble-promotion -Wduplicated-branches -Wduplicated-cond -Wduplicate-decl-specifier -Wempty-body -Wendif-labels -Wenum-compare -Wexpansion-to-defined -Wextra -Wformat-contains-nul -Wformat-extra-args -Wformat-nonliteral -Wformat-security -Wformat-signedness -Wformat-y2k -Wformat-zero-length -Wframe-address -Wfree-nonheap-object -Whsa -Wignored-attributes -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wincompatible-pointer-types -Winit-self -Winline -Wint-conversion -Wint-in-bool-context -Wint-to-pointer-cast -Winvalid-memory-model -Winvalid-pch -Wjump-misses-init -Wlogical-not-parentheses -Wlogical-op -Wmain -Wmaybe-uninitialized -Wmemset-elt-size -Wmemset-transposed-args -Wmisleading-indentation -Wmissing-braces -Wmissing-field-initializers -Wmissing-include-dirs -Wmissing-parameter-type -Wmultichar -Wnarrowing -Wnested-externs -Wnonnull -Wnonnull-compare -Wnull-dereference -Wodr -Wold-style-declaration -Wold-style-definition -Wopenmp-simd -Woverflow -Woverlength-strings -Woverride-init -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-compare -Wpointer-sign -Wpointer-to-int-cast -Wpragmas -Wpsabi -Wrestrict -Wreturn-local-addr -Wreturn-type -Wscalar-storage-order -Wsequence-point -Wshadow -Wshift-count-negative -Wshift-count-overflow -Wshift-negative-value -Wsizeof-array-argument -Wsizeof-pointer-memaccess -Wstack-protector -Wstrict-aliasing -Wstrict-overflow -Wsuggest-attribute=noreturn -Wsuggest-final-methods -Wsuggest-final-types -Wswitch -Wswitch-bool -Wswitch-unreachable -Wsync-nand -Wsystem-headers -Wtautological-compare -Wtrampolines -Wtrigraphs -Wtype-limits -Wuninitialized -Wunknown-pragmas -Wunsafe-loop-optimizations -Wunused -Wunused-but-set-parameter -Wunused-but-set-variable -Wunused-function -Wunused-label -Wunused-local-typedefs -Wunused-parameter -Wunused-result -Wunused-value -Wunused-variable -Wvarargs -Wvariadic-macros -Wvector-operation-performance -Wvolatile-register-var -Wwrite-strings -Walloc-size-larger-than=9223372036854775807 -Warray-bounds=2 -Wformat-overflow=2 -Wformat-truncation=2 -Wimplicit-fallthrough=5 -Wnormalized=nfc -Wshift-overflow=2 -Wstringop-overflow=2 -Wunused-const-variable=2 -Wvla-larger-than=4031 -Wno-unused-parameter  -g -O2 -c -o error.o error.c
[01m[Kgcc:[m[K [01;35m[Kwarning: [m[Kswitch '[01m[K-Wchkp[m[K' is no longer supported
In file included from [01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/stdio.h:970[m[K,
                 from [01m[K../lib/stdio.h:43[m[K,
                 from [01m[Kerror.c:26[m[K:
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:[m[K In function '[01m[Ksprintf[m[K':
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:32:35:[m[K [01;35m[Kwarning: [m[Kformat not a string literal, argument types not checked [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wformat-nonliteral-Wformat-nonliteral]8;;[m[K]
   32 |                                   [01;35m[K__va_arg_pack[m[K ());
      |                                   [01;35m[K^~~~~~~~~~~~~[m[K
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:[m[K In function '[01m[Ksnprintf[m[K':
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:70:36:[m[K [01;35m[Kwarning: [m[Kformat not a string literal, argument types not checked [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wformat-nonliteral-Wformat-nonliteral]8;;[m[K]
   70 |                                    [01;35m[K__va_arg_pack[m[K ());
      |                                    [01;35m[K^~~~~~~~~~~~~[m[K
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:[m[K In function '[01m[Kfprintf[m[K':
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:112:25:[m[K [01;35m[Kwarning: [m[Kformat not a string literal, argument types not checked [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wformat-nonliteral-Wformat-nonliteral]8;;[m[K]
  112 |                         [01;35m[K__va_arg_pack[m[K ());
      |                         [01;35m[K^~~~~~~~~~~~~[m[K
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:[m[K In function '[01m[Kprintf[m[K':
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:118:3:[m[K [01;35m[Kwarning: [m[Kformat not a string literal, argument types not checked [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wformat-nonliteral-Wformat-nonliteral]8;;[m[K]
  118 |   [01;35m[Kreturn[m[K __printf_chk (__USE_FORTIFY_LEVEL - 1, __fmt, __va_arg_pack ());
      |   [01;35m[K^~~~~~[m[K
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:[m[K In function '[01m[Kdprintf[m[K':
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:175:25:[m[K [01;35m[Kwarning: [m[Kformat not a string literal, argument types not checked [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wformat-nonliteral-Wformat-nonliteral]8;;[m[K]
  175 |                         [01;35m[K__va_arg_pack[m[K ());
      |                         [01;35m[K^~~~~~~~~~~~~[m[K
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:[m[K In function '[01m[Kasprintf[m[K':
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:207:26:[m[K [01;35m[Kwarning: [m[Kformat not a string literal, argument types not checked [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wformat-nonliteral-Wformat-nonliteral]8;;[m[K]
  207 |                          [01;35m[K__va_arg_pack[m[K ());
      |                          [01;35m[K^~~~~~~~~~~~~[m[K
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:[m[K In function '[01m[K__asprintf[m[K':
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:215:26:[m[K [01;35m[Kwarning: [m[Kformat not a string literal, argument types not checked [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wformat-nonliteral-Wformat-nonliteral]8;;[m[K]
  215 |                          [01;35m[K__va_arg_pack[m[K ());
      |                          [01;35m[K^~~~~~~~~~~~~[m[K
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:[m[K In function '[01m[Kobstack_printf[m[K':
[01m[K/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/bits/stdio2.h:223:32:[m[K [01;35m[Kwarning: [m[Kformat not a string literal, argument types not checked [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wformat-nonliteral-Wformat-nonliteral]8;;[m[K]
  223 |                                [01;35m[K__va_arg_pack[m[K ());
      |                                [01;35m[K^~~~~~~~~~~~~[m[K
[01m[Kerror.c:[m[K In function '[01m[Kfree_error[m[K':
[01m[Kerror.c:80:53:[m[K [01;35m[Kwarning: [m[Kpointer '[01m[Khdr[m[K' used after '[01m[Kfree[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-use-after-free-Wuse-after-free]8;;[m[K]
   80 |         for (hdr = message_header; hdr != NULL; [01;35m[Khdr = hdr->old[m[K) {
      |                                                 [01;35m[K~~~~^~~~~~~~~~[m[K
[01m[Kerror.c:82:17:[m[K [01;36m[Knote: [m[Kcall to '[01m[Kfree[m[K' here
   82 |                 [01;36m[Kfree(hdr)[m[K;
      |                 [01;36m[K^~~~~~~~~[m[K
gcc -DHAVE_CONFIG_H -I. -I..  -I../lib -I../lib  -fno-common -W -Wabi -Waddress -Waggressive-loop-optimizations -Wall -Wattributes -Wbad-function-cast -Wbool-compare -Wbool-operation -Wbuiltin-declaration-mismatch -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts -Wchkp -Wclobbered -Wcomment -Wcomments -Wcoverage-mismatch -Wcpp -Wdangling-else -Wdate-time -Wdeprecated -Wdeprecated-declarations -Wdesignated-init -Wdisabled-optimization -Wdiscarded-array-qualifiers -Wdiscarded-qualifiers -Wdiv-by-zero -Wdouble-promotion -Wduplicated-branches -Wduplicated-cond -Wduplicate-decl-specifier -Wempty-body -Wendif-labels -Wenum-compare -Wexpansion-to-defined -Wextra -Wformat-contains-nul -Wformat-extra-args -Wformat-nonliteral -Wformat-security -Wformat-signedness -Wformat-y2k -Wformat-zero-length -Wframe-address -Wfree-nonheap-object -Whsa -Wignored-attributes -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wincompatible-pointer-types -Winit-self -Winline -Wint-conversion -Wint-in-bool-context -Wint-to-pointer-cast -Winvalid-memory-model -Winvalid-pch -Wjump-misses-init -Wlogical-not-parentheses -Wlogical-op -Wmain -Wmaybe-uninitialized -Wmemset-elt-size -Wmemset-transposed-args -Wmisleading-indentation -Wmissing-braces -Wmissing-field-initializers -Wmissing-include-dirs -Wmissing-parameter-type -Wmultichar -Wnarrowing -Wnested-externs -Wnonnull -Wnonnull-compare -Wnull-dereference -Wodr -Wold-style-declaration -Wold-style-definition -Wopenmp-simd -Woverflow -Woverlength-strings -Woverride-init -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-compare -Wpointer-sign -Wpointer-to-int-cast -Wpragmas -Wpsabi -Wrestrict -Wreturn-local-addr -Wreturn-type -Wscalar-storage-order -Wsequence-point -Wshadow -Wshift-count-negative -Wshift-count-overflow -Wshift-negative-value -Wsizeof-array-argument -Wsizeof-pointer-memaccess -Wstack-protector -Wstrict-aliasing -Wstrict-overflow -Wsuggest-attribute=noreturn -Wsuggest-final-methods -Wsuggest-final-types -Wswitch -Wswitch-bool -Wswitch-unreachable -Wsync-nand -Wsystem-headers -Wtautological-compare -Wtrampolines -Wtrigraphs -Wtype-limits -Wuninitialized -Wunknown-pragmas -Wunsafe-loop-optimizations -Wunused -Wunused-but-set-parameter -Wunused-but-set-variable -Wunused-function -Wunused-label -Wunused-local-typedefs -Wunused-parameter -Wunused-result -Wunused-value -Wunused-variable -Wvarargs -Wvariadic-macros -Wvector-operation-performance -Wvolatile-register-var -Wwrite-strings -Walloc-size-larger-than=9223372036854775807 -Warray-bounds=2 -Wformat-overflow=2 -Wformat-truncation=2 -Wimplicit-fallthrough=5 -Wnormalized=nfc -Wshift-overflow=2 -Wstringop-overflow=2 -Wunused-const-variable=2 -Wvla-larger-than=4031 -Wno-unused-parameter  -g -O2 -c -o hmap.o hmap.c
[01m[Kgcc:[m[K [01;35m[Kwarning: [m[Kswitch '[01m[K-Wchkp[m[K' is no longer supported
[01m[Khmap.c:[m[K In function '[01m[Khmap_foreach_value[m[K':
[01m[Khmap.c:374:13:[m[K [01;31m[Kerror: [m[Ktoo many arguments to function '[01m[Kiterator[m[K'; expected 0, have 1
  374 |             [01;31m[Kiterator[m[K([32m[Kentry->value[m[K);
      |             [01;31m[K^~~~~~~~[m[K [32m[K~~~~~~~~~~~~[m[K
[01m[Khmap.c:[m[K In function '[01m[Khmap_foreach_key[m[K':
[01m[Khmap.c:389:13:[m[K [01;31m[Kerror: [m[Ktoo many arguments to function '[01m[Kiterator[m[K'; expected 0, have 1
  389 |             [01;31m[Kiterator[m[K([32m[Kentry->key[m[K);
      |             [01;31m[K^~~~~~~~[m[K [32m[K~~~~~~~~~~[m[K
make[2]: *** [Makefile:1113: hmap.o] Error 1
make[2]: Leaving directory '/build/icoutils-0.32.3/common'
make[1]: *** [Makefile:1137: all-recursive] Error 1
make[1]: Leaving directory '/build/icoutils-0.32.3'
make: *** [Makefile:1076: all] Error 2
```

### Additional context

Likely GCC 15

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.17.12, NixOS, 26.05 (Yarara), 26.05.20251222.bc37e2b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20251217-dev_32d7c02
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/j3fiv25jhkvjxlllfj0z6ss79zv55ngc-lix-2.95.0-pre20251217-dev_32d7c02/share`
 - nixpkgs: `/nix/store/06r1pjygdm05qx4yc0959zb9wvny1x2g-source`



### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473553
