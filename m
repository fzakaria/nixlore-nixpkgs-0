From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.diffutils
Date: Fri, 30 Oct 2026 11:51:16 +0000
Message-ID: <580949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580949
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Run `nix build nixpkgs/nixos-unstable#pkgsStatic.diffutils`. The build will fail in gnulib tests.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[snip]

make[4]: 'libtests.a' is up to date.
make[4]: Leaving directory '/build/diffutils-3.12/gnulib-tests'
make  check-TESTS
make[4]: Entering directory '/build/diffutils-3.12/gnulib-tests'
make[5]: Entering directory '/build/diffutils-3.12/gnulib-tests'
[0;32mPASS[m: test-accept
[0;32mPASS[m: test-alignasof
[0;32mPASS[m: test-alloca-opt
[0;32mPASS[m: test-argmatch
[0;32mPASS[m: test-arpa_inet-h
[0;32mPASS[m: test-assert
[0;32mPASS[m: test-binary-io.sh
[0;32mPASS[m: test-bind
[0;32mPASS[m: test-bitrotate
[0;32mPASS[m: test-bool
[0;32mPASS[m: test-btoc32-1.sh
[1;34mSKIP[m: test-btoc32-2.sh
[0;32mPASS[m: test-btoc32-3.sh
[0;32mPASS[m: test-btowc-1.sh
[1;34mSKIP[m: test-btowc-2.sh
[0;32mPASS[m: test-btowc-3.sh
[0;32mPASS[m: test-c-ctype
[0;32mPASS[m: test-c-stack.sh
[0;32mPASS[m: test-c-stack2.sh
[0;32mPASS[m: test-c-strcasecmp.sh
[0;32mPASS[m: test-c-strcasestr
[0;32mPASS[m: test-c-strncasecmp.sh
[0;32mPASS[m: test-c32_apply_type_test
[0;32mPASS[m: test-c32_get_type_test
[0;32mPASS[m: test-c32isalnum.sh
[0;32mPASS[m: test-c32isalpha.sh
[0;32mPASS[m: test-c32isblank.sh
[0;32mPASS[m: test-c32iscntrl.sh
[0;32mPASS[m: test-c32isdigit.sh
[0;32mPASS[m: test-c32isgraph.sh
[0;32mPASS[m: test-c32islower.sh
[0;32mPASS[m: test-c32isprint.sh
[0;32mPASS[m: test-c32ispunct.sh
[0;32mPASS[m: test-c32isspace.sh
[0;32mPASS[m: test-c32isupper.sh
[0;32mPASS[m: test-c32isxdigit.sh
[0;32mPASS[m: test-c32rtomb.sh
[1;34mSKIP[m: test-c32rtomb-w32-2.sh
[1;34mSKIP[m: test-c32rtomb-w32-3.sh
[1;34mSKIP[m: test-c32rtomb-w32-4.sh
[1;34mSKIP[m: test-c32rtomb-w32-5.sh
[1;34mSKIP[m: test-c32rtomb-w32-6.sh
[1;34mSKIP[m: test-c32rtomb-w32-7.sh
[1;34mSKIP[m: test-c32rtomb-w32-8.sh
[0;32mPASS[m: test-c32tolower.sh
[0;32mPASS[m: test-c32width
[0;32mPASS[m: test-calloc-gnu
[0;32mPASS[m: test-calloc-posix
[0;32mPASS[m: test-chdir
[0;32mPASS[m: test-cloexec
[0;32mPASS[m: test-close
[0;32mPASS[m: test-connect
[0;32mPASS[m: test-ctype-h
[0;32mPASS[m: test-dirent-h
[0;32mPASS[m: test-dirfd
[0;32mPASS[m: test-dirname
[0;32mPASS[m: test-dup
[0;32mPASS[m: test-dup2
[0;32mPASS[m: test-environ
[0;32mPASS[m: test-errno-h
[0;32mPASS[m: test-error.sh
[0;32mPASS[m: test-exclude1.sh
[0;32mPASS[m: test-exclude2.sh
[0;32mPASS[m: test-exclude3.sh
[0;32mPASS[m: test-exclude4.sh
[0;32mPASS[m: test-exclude5.sh
[0;32mPASS[m: test-exclude6.sh
[0;32mPASS[m: test-exclude7.sh
[0;32mPASS[m: test-exclude8.sh
[0;32mPASS[m: test-fchdir
[0;32mPASS[m: test-fcntl-h
[0;32mPASS[m: test-fcntl
[0;32mPASS[m: test-fdopen
[0;32mPASS[m: test-fdopendir
[0;32mPASS[m: test-fgetc
[0;32mPASS[m: test-filenamecat
[0;32mPASS[m: test-float-h
[0;32mPASS[m: test-fnmatch-h
[0;32mPASS[m: test-fnmatch-1.sh
[1;34mSKIP[m: test-fnmatch-2.sh
[0;32mPASS[m: test-fnmatch-3.sh
[1;34mSKIP[m: test-fnmatch-4.sh
[1;34mSKIP[m: test-fnmatch-5.sh
[1;34mSKIP[m: test-fnmatch-w32-2.sh
[1;34mSKIP[m: test-fnmatch-w32-3.sh
[1;34mSKIP[m: test-fnmatch-w32-4.sh
[1;34mSKIP[m: test-fnmatch-w32-5.sh
[1;34mSKIP[m: test-fnmatch-w32-6.sh
[1;34mSKIP[m: test-fnmatch-w32-7.sh
[1;34mSKIP[m: test-fnmatch-w32-8.sh
[0;32mPASS[m: test-fopen-gnu
[0;32mPASS[m: test-fopen
[0;32mPASS[m: test-fputc
[0;32mPASS[m: test-fread
[0;32mPASS[m: test-free
[0;32mPASS[m: test-freopen
[0;32mPASS[m: test-fstat
[0;32mPASS[m: test-fstatat
[0;32mPASS[m: test-ftruncate.sh
[0;32mPASS[m: test-fwrite
[0;32mPASS[m: test-getcwd-lgpl
[0;32mPASS[m: test-getdtablesize
[0;32mPASS[m: test-getopt-gnu
[0;32mPASS[m: test-getopt-posix
[0;32mPASS[m: test-getprogname
[0;32mPASS[m: test-getrandom
[0;32mPASS[m: test-gettext-h
[0;32mPASS[m: test-gettimeofday
[0;32mPASS[m: test-dynarray
[0;32mPASS[m: test-hard-locale
[0;32mPASS[m: test-hash
[0;32mPASS[m: test-ignore-value
[0;32mPASS[m: test-inet_pton
[0;32mPASS[m: test-intprops
[0;32mPASS[m: test-inttostr
[0;32mPASS[m: test-inttypes-h
[0;32mPASS[m: test-ioctl
[0;32mPASS[m: test-isblank
[0;32mPASS[m: test-isnand-nolibm
[0;32mPASS[m: test-isnanf-nolibm
[0;32mPASS[m: test-isnanl-nolibm
[0;32mPASS[m: test-iswblank
[0;32mPASS[m: test-iswctype
[0;32mPASS[m: test-iswdigit.sh
[0;32mPASS[m: test-iswpunct.sh
[0;32mPASS[m: test-iswxdigit.sh
[0;32mPASS[m: test-langinfo-h
[0;32mPASS[m: test-largefile
[0;32mPASS[m: test-limits-h
[0;32mPASS[m: test-listen
[0;32mPASS[m: test-locale-h
[0;32mPASS[m: test-localeconv
[0;32mPASS[m: test-lstat
[0;32mPASS[m: test-malloc-gnu
[0;32mPASS[m: test-malloc-posix
[0;32mPASS[m: test-malloca
[0;32mPASS[m: test-math-h
[0;32mPASS[m: test-mbrtoc32-1.sh
[1;34mSKIP[m: test-mbrtoc32-2.sh
[0;32mPASS[m: test-mbrtoc32-3.sh
[1;34mSKIP[m: test-mbrtoc32-4.sh
[1;34mSKIP[m: test-mbrtoc32-5.sh
[1;34mSKIP[m: test-mbrtoc32-w32-2.sh
[1;34mSKIP[m: test-mbrtoc32-w32-3.sh
[1;34mSKIP[m: test-mbrtoc32-w32-4.sh
[1;34mSKIP[m: test-mbrtoc32-w32-5.sh
[1;34mSKIP[m: test-mbrtoc32-w32-6.sh
[1;34mSKIP[m: test-mbrtoc32-w32-7.sh
[1;34mSKIP[m: test-mbrtoc32-w32-8.sh
[0;32mPASS[m: test-mbrtowc-1.sh
[1;34mSKIP[m: test-mbrtowc-2.sh
[0;32mPASS[m: test-mbrtowc-3.sh
[1;34mSKIP[m: test-mbrtowc-4.sh
[1;34mSKIP[m: test-mbrtowc-5.sh
[1;34mSKIP[m: test-mbrtowc-w32-2.sh
[1;34mSKIP[m: test-mbrtowc-w32-3.sh
[1;34mSKIP[m: test-mbrtowc-w32-4.sh
[1;34mSKIP[m: test-mbrtowc-w32-5.sh
[1;34mSKIP[m: test-mbrtowc-w32-6.sh
[1;34mSKIP[m: test-mbrtowc-w32-7.sh
[1;34mSKIP[m: test-mbrtowc-w32-8.sh
[1;34mSKIP[m: test-mbscasecmp.sh
[0;32mPASS[m: test-mbsinit.sh
[0;32mPASS[m: test-mbsrtoc32s-1.sh
[1;34mSKIP[m: test-mbsrtoc32s-2.sh
[0;32mPASS[m: test-mbsrtoc32s-3.sh
[1;34mSKIP[m: test-mbsrtoc32s-4.sh
[1;34mSKIP[m: test-mbsrtoc32s-5.sh
[0;32mPASS[m: test-mbsrtowcs-1.sh
[1;34mSKIP[m: test-mbsrtowcs-2.sh
[0;32mPASS[m: test-mbsrtowcs-3.sh
[1;34mSKIP[m: test-mbsrtowcs-4.sh
[1;34mSKIP[m: test-mbsrtowcs-5.sh
[0;32mPASS[m: test-mcel-1.sh
[1;34mSKIP[m: test-mcel-2.sh
[0;32mPASS[m: test-mcel-3.sh
[1;34mSKIP[m: test-mcel-4.sh
[1;34mSKIP[m: test-mcel-5.sh
[0;32mPASS[m: test-memchr
[0;32mPASS[m: test-memrchr
[0;32mPASS[m: test-mkdir
[0;32mPASS[m: test-nanosleep
[0;32mPASS[m: test-netinet_in-h
[0;32mPASS[m: test-nl_langinfo1.sh
[0;32mPASS[m: test-nl_langinfo2.sh
../build-aux/test-driver: line 119: 19210 Aborted                    (core dumped) "$@" >> "$log_file" 2>&1
[0;31mFAIL[m: test-nl_langinfo-mt
[0;32mPASS[m: test-nstrftime-1.sh
[1;34mSKIP[m: test-nstrftime-2.sh
[0;32mPASS[m: test-nullptr
[0;32mPASS[m: test-once1
[0;32mPASS[m: test-once2
[0;32mPASS[m: test-open
[0;32mPASS[m: test-openat
[0;32mPASS[m: test-pathmax
[0;32mPASS[m: test-perror.sh
[0;32mPASS[m: test-perror2
[0;32mPASS[m: test-pipe
[0;32mPASS[m: test-popen
[0;32mPASS[m: test-priv-set
[0;32mPASS[m: test-pselect
[0;32mPASS[m: test-pthread-cond
[0;32mPASS[m: test-pthread
[0;32mPASS[m: test-pthread-mutex
[0;32mPASS[m: test-pthread-mutex-type
[0;32mPASS[m: test-pthread-once1
[0;32mPASS[m: test-pthread-once2
[0;32mPASS[m: test-pthread-rwlock
[0;32mPASS[m: test-pthread-thread
[0;32mPASS[m: test-pthread_sigmask1
[0;32mPASS[m: test-pthread_sigmask2
[0;32mPASS[m: test-putenv
[0;32mPASS[m: test-quotearg-simple
[0;32mPASS[m: test-raise
[0;32mPASS[m: test-random
../build-aux/test-driver: line 119: 19461 Aborted                    (core dumped) "$@" >> "$log_file" 2>&1
[0;31mFAIL[m: test-random-mt
[0;32mPASS[m: test-random_r
[0;32mPASS[m: test-rawmemchr
[0;32mPASS[m: test-readlink
[0;32mPASS[m: test-readlinkat
[0;32mPASS[m: test-realloc-posix
[0;32mPASS[m: test-reallocarray
[0;32mPASS[m: test-regex
[0;32mPASS[m: test-rmdir
[0;32mPASS[m: test-sched-h
[0;32mPASS[m: test-select
[0;32mPASS[m: test-select-in.sh
[0;32mPASS[m: test-select-out.sh
[0;32mPASS[m: test-setenv
[0;32mPASS[m: test-setlocale_null
../build-aux/test-driver: line 119: 19571 Aborted                    (core dumped) "$@" >> "$log_file" 2>&1
[0;31mFAIL[m: test-setlocale_null-mt-one
../build-aux/test-driver: line 119: 19576 Aborted                    (core dumped) "$@" >> "$log_file" 2>&1
[0;31mFAIL[m: test-setlocale_null-mt-all
[0;32mPASS[m: test-setlocale_null-unlocked
[0;32mPASS[m: test-setsockopt
[0;32mPASS[m: test-sh-quote
[0;32mPASS[m: test-sigaction
[0;32mPASS[m: test-signal-h
[0;32mPASS[m: test-signbit
[0;32mPASS[m: test-sigprocmask
[0;32mPASS[m: test-sigsegv-catch-segv1
[0;32mPASS[m: test-sigsegv-catch-segv2
[0;32mPASS[m: test-sigsegv-catch-stackoverflow1
[0;32mPASS[m: test-sigsegv-catch-stackoverflow2
[0;32mPASS[m: test-sleep
[0;32mPASS[m: test-snprintf
[0;32mPASS[m: test-sockets
[0;32mPASS[m: test-stat
[0;32mPASS[m: test-stat-time
[0;32mPASS[m: test-stdbit-h
[0;32mPASS[m: test-stdc_bit_width
[0;32mPASS[m: test-stdc_leading_zeros
[0;32mPASS[m: test-stdckdint-h
[0;32mPASS[m: test-stddef-h
[0;32mPASS[m: test-stdint-h
[0;32mPASS[m: test-stdio-h
[0;32mPASS[m: test-stdlib-h
[0;32mPASS[m: test-str_startswith
[0;32mPASS[m: test-strcasecmp-1.sh
[1;34mSKIP[m: test-strcasecmp-2.sh
[0;32mPASS[m: test-strerror
[0;32mPASS[m: test-strerror_r
[0;32mPASS[m: test-string-h
[0;32mPASS[m: test-strings-h
[0;32mPASS[m: test-strncasecmp-1.sh
[1;34mSKIP[m: test-strncasecmp-2.sh
[0;32mPASS[m: test-strnlen
[0;32mPASS[m: test-strtoimax
[0;32mPASS[m: test-strtoll
[0;32mPASS[m: test-symlink
[0;32mPASS[m: test-symlinkat
[0;32mPASS[m: test-sys_ioctl-h
[0;32mPASS[m: test-sys_random-h
[0;32mPASS[m: test-sys_select-h
[0;32mPASS[m: test-sys_socket-h
[0;32mPASS[m: test-sys_stat-h
[0;32mPASS[m: test-sys_time-h
[0;32mPASS[m: test-sys_types-h
[0;32mPASS[m: test-sys_uio-h
[0;32mPASS[m: test-sys_wait-h
[0;32mPASS[m: test-init.sh
[0;32mPASS[m: test-thread_self
[0;31mFAIL[m: test-thread_create
[0;32mPASS[m: test-time-h
[0;32mPASS[m: test-time
[0;32mPASS[m: test-gmtime_r
../build-aux/test-driver: line 119: 19894 Aborted                    (core dumped) "$@" >> "$log_file" 2>&1
[0;31mFAIL[m: test-gmtime_r-mt
[1;34mSKIP[m: test-localtime_r
[1;34mSKIP[m: test-localtime_r-mt
[0;32mPASS[m: test-timespec
[0;32mPASS[m: test-timespec_get
[0;32mPASS[m: test-uchar-h
[0;32mPASS[m: test-uc_tolower
[0;32mPASS[m: test-ctype_alnum
[0;32mPASS[m: test-ctype_alpha
[0;32mPASS[m: test-ctype_blank
[0;32mPASS[m: test-ctype_cntrl
[0;32mPASS[m: test-ctype_digit
[0;32mPASS[m: test-ctype_graph
[0;32mPASS[m: test-ctype_lower
[0;32mPASS[m: test-ctype_print
[0;32mPASS[m: test-ctype_punct
[0;32mPASS[m: test-ctype_space
[0;32mPASS[m: test-ctype_upper
[0;32mPASS[m: test-ctype_xdigit
[0;32mPASS[m: test-unistd-h
[0;32mPASS[m: test-u32-chr
[0;32mPASS[m: test-u32-cpy
[0;32mPASS[m: test-u32-pcpy
[0;32mPASS[m: test-u32-set
[0;32mPASS[m: test-u32-strcat
[0;32mPASS[m: test-u32-strlen
[0;32mPASS[m: test-uc_width
[0;32mPASS[m: uniwidth/test-uc_width2.sh
[0;32mPASS[m: test-unlink
[0;32mPASS[m: test-unlinkat
[0;32mPASS[m: test-unsetenv
[1;34mSKIP[m: test-update-copyright.sh
[0;32mPASS[m: test-vasnprintf
[1;34mSKIP[m: test-vc-list-files-git.sh
[1;34mSKIP[m: test-vc-list-files-cvs.sh
[0;32mPASS[m: test-verify
[0;32mPASS[m: test-verify.sh
[0;32mPASS[m: test-version-etc.sh
[0;32mPASS[m: test-wchar-h
[0;32mPASS[m: test-wcrtomb.sh
[1;34mSKIP[m: test-wcrtomb-w32-2.sh
[1;34mSKIP[m: test-wcrtomb-w32-3.sh
[1;34mSKIP[m: test-wcrtomb-w32-4.sh
[1;34mSKIP[m: test-wcrtomb-w32-5.sh
[1;34mSKIP[m: test-wcrtomb-w32-6.sh
[1;34mSKIP[m: test-wcrtomb-w32-7.sh
[1;34mSKIP[m: test-wcrtomb-w32-8.sh
[0;32mPASS[m: test-wctype-h
[0;32mPASS[m: test-wctype
[0;32mPASS[m: test-wcwidth
[1;34mSKIP[m: test-windows-mutex-type
[1;34mSKIP[m: test-windows-recmutex-type
[1;34mSKIP[m: test-windows-timedmutex-type
[1;34mSKIP[m: test-windows-timedrecmutex-type
[0;32mPASS[m: test-wmemchr
[0;32mPASS[m: test-xalloc-die.sh
[0;32mPASS[m: test-xstdopen.sh
[0;32mPASS[m: test-xstrtoimax.sh
[0;32mPASS[m: test-xstrtol.sh
[0;32mPASS[m: test-year2038
=====================================================
   GNU diffutils 3.12: gnulib-tests/test-suite.log
=====================================================

# TOTAL: 344
# PASS:  270
# SKIP:  68
# XFAIL: 0
# FAIL:  6
# XPASS: 0
# ERROR: 0

System information (uname -a): Linux 6.18.55 #1-NixOS SMP PREEMPT_DYNAMIC Sat Oct 3 10:39:03 UTC 2026 x86_64

.. contents:: :depth: 2

FAIL: test-nl_langinfo-mt
=========================

FAIL test-nl_langinfo-mt (exit status: 134)

FAIL: test-random-mt
====================

FAIL test-random-mt (exit status: 134)

FAIL: test-setlocale_null-mt-one
================================

FAIL test-setlocale_null-mt-one (exit status: 134)

FAIL: test-setlocale_null-mt-all
================================

FAIL test-setlocale_null-mt-all (exit status: 134)

FAIL: test-thread_create
========================

glthread_create failed
FAIL test-thread_create (exit status: 1)

FAIL: test-gmtime_r-mt
======================

FAIL test-gmtime_r-mt (exit status: 134)

[0;31m============================================================================[m
[0;31mTestsuite summary for GNU diffutils 3.12[m
[0;31m============================================================================[m
[1m# TOTAL: 344[m
[0;32m# PASS:  270[m
[1;34m# SKIP:  68[m
# XFAIL: 0
[0;31m# FAIL:  6[m
# XPASS: 0
# ERROR: 0
[0;31m============================================================================[m
[0;31mSee gnulib-tests/test-suite.log for debugging.[m
[0;31mSome test(s) failed.  Please report this to bug-diffutils@gnu.org,[m
[0;31mtogether with the test-suite.log file (gzipped) and your system[m
[0;31minformation.  Thanks.[m
[0;31m============================================================================[m
make[5]: *** [Makefile:7156: test-suite.log] Error 1
make[5]: Leaving directory '/build/diffutils-3.12/gnulib-tests'
make[4]: *** [Makefile:7291: check-TESTS] Error 2
make[4]: Leaving directory '/build/diffutils-3.12/gnulib-tests'
make[3]: *** [Makefile:9803: check-am] Error 2
make[3]: Leaving directory '/build/diffutils-3.12/gnulib-tests'
make[2]: *** [Makefile:7049: check-recursive] Error 1
make[2]: Leaving directory '/build/diffutils-3.12/gnulib-tests'
make[1]: *** [Makefile:9805: check] Error 2
make[1]: Leaving directory '/build/diffutils-3.12/gnulib-tests'
make: *** [Makefile:2437: check-recursive] Error 1
```

### Additional context

Hydra does not build this package AFAIK. I'm surprised, because Hydra does build `pkgsStatic.stdenv`, but maybe the dependency diffutils there is built differently?

Reproducible on both nixos-unstable and nixos-26.05.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.05 (Yarara), 26.05.20261021.da6dc0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux, riscv32-linux, riscv64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/aleksi/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/aleksi/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/aleksi/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/aleksi/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/aleksi/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6hsl20r0dbsxp1vwcvlcp0ihvdqijkrh-lix-2.95.4/share`
 - channels(root): `""`
 - channels(aleksi): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/store/79yk23h8x7vyv0z38xdjx46ddcj0nglv-source`

### Notify maintainers

@dasJ 
@helsinki-Jo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/580949
