From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: time (aarch64-darwin)
Date: Wed, 15 Oct 2025 22:41:15 +0000
Message-ID: <452394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452394
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
$ nix build github:nixos/nixpkgs/c66bbc8382f06b5029d4dddd19014652f65bd7d7#time
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309188017

### Relevant log output
```console
this derivation will be built:
  /nix/store/wggi5xqxkj0lrvbm8jf0px5g32qsqr0w-time-1.9.drv
building '/nix/store/wggi5xqxkj0lrvbm8jf0px5g32qsqr0w-time-1.9.drv'...
time> Running phase: unpackPhase
time> unpacking source archive /nix/store/g1w7hilnvmb2dqb8xh78vagd99lahxbs-time-1.9.tar.gz
time> source root is time-1.9
time> setting SOURCE_DATE_EPOCH to timestamp 1520890787 of file "time-1.9/doc/time.info"
time> Running phase: patchPhase
time> applying patch /nix/store/lpf92dxfcn4zax1jyi3c0dllgwkpnkmq-time-1.9-implicit-func-decl-clang.patch
time> patching file src/resuse.c
time> applying patch /nix/store/5z76avx18aps6mipqjypy5g7a1ky3v8k-time-1.9-Fix-compiling-with-GCC15.patch
time> patching file src/time.c
time> Hunk #1 succeeded at 728 (offset -75 lines).
time> Running phase: updateAutotoolsGnuConfigScriptsPhase
time> Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
time> Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
time> Running phase: configurePhase
time> patching script interpreter paths in ./configure
time> ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/sh"
time> configure flags: --disable-dependency-tracking --prefix=/nix/store/58n84xakqxvs438wbwngzzp1fr6qdwbx-time-1.9
time> checking for a BSD-compatible install... /nix/store/mql535fpbrcjrq1b4bramynsdzxqqbf6-coreutils-9.7/bin/install -c
time> checking whether build environment is sane... yes
time> checking for a thread-safe mkdir -p... /nix/store/mql535fpbrcjrq1b4bramynsdzxqqbf6-coreutils-9.7/bin/mkdir -p
time> checking for gawk... gawk
time> checking whether make sets $(MAKE)... yes
time> checking whether make supports nested variables... yes
time> checking for style of include used by make... GNU
time> checking for gcc... clang
time> checking whether the C compiler works... yes
time> checking for C compiler default output file name... a.out
time> checking for suffix of executables...
time> checking whether we are cross compiling... no
time> checking for suffix of object files... o
time> checking whether we are using the GNU C compiler... yes
time> checking whether clang accepts -g... yes
time> checking for clang option to accept ISO C89... none needed
time> checking whether clang understands -c and -o together... yes
time> checking dependency style of clang... none
time> checking how to run the C preprocessor... clang -E
time> checking for grep that handles long lines and -e... /nix/store/d28b25lp4hjwnpavlp9acsgfzll1b5hb-gnugrep-3.12/bin/grep
time> checking for egrep... /nix/store/d28b25lp4hjwnpavlp9acsgfzll1b5hb-gnugrep-3.12/bin/grep -E
time> checking for ANSI C header files... yes
time> checking for sys/types.h... yes
time> checking for sys/stat.h... yes
time> checking for stdlib.h... yes
time> checking for string.h... yes
time> checking for memory.h... yes
time> checking for strings.h... yes
time> checking for inttypes.h... yes
time> checking for stdint.h... yes
time> checking for unistd.h... yes
time> checking minix/config.h usability... no
time> checking minix/config.h presence... no
time> checking for minix/config.h... no
time> checking whether it is safe to define __EXTENSIONS__... yes
time> checking whether _XOPEN_SOURCE should be defined... no
time> checking for clang option to accept ISO C99... none needed
time> checking for clang option to accept ISO Standard C... (cached) none needed
time> checking how to run the C preprocessor... clang -E
time> checking whether clang needs -traditional... no
time> checking for inline... inline
time> checking for Minix Amsterdam compiler... no
time> checking for ar... ar
time> checking build system type... aarch64-apple-darwin25.0.0
time> checking host system type... aarch64-apple-darwin25.0.0
time> checking whether // is distinct from /... no
time> checking whether the preprocessor supports include_next... yes
time> checking whether system header files limit the line length... no
time> checking for complete errno.h... yes
time> checking whether strerror_r is declared... yes
time> checking for strerror_r... yes
time> checking whether strerror_r returns char *... no
time> checking for getopt.h... yes
time> checking for sys/cdefs.h... yes
time> checking for sys/time.h... yes
time> checking for sys/socket.h... yes
time> checking for limits.h... yes
time> checking for wchar.h... yes
time> checking for stdint.h... (cached) yes
time> checking for inttypes.h... (cached) yes
time> checking for sys/resource.h... yes
time> checking for sys/wait.h... yes
time> checking for unistd.h... (cached) yes
time> checking for getopt.h... (cached) yes
time> checking for getopt_long_only... yes
time> checking whether getopt is POSIX compatible... no
time> checking for getprogname... yes
time> checking for getexecname... no
time> checking for getrusage... yes
time> checking for gettimeofday... yes
time> checking for _set_invalid_parameter_handler... no
time> checking for C/C++ restrict keyword... __restrict
time> checking for struct timeval... yes
time> checking for wide-enough struct timeval.tv_sec member... yes
time> checking whether gettimeofday is declared without a macro... yes
time> checking host CPU and C ABI... arm64
time> checking whether limits.h has ULLONG_WIDTH etc.... no
time> checking for wint_t... yes
time> checking whether wint_t is too small... no
time> checking for unsigned long long int... yes
time> checking for long long int... yes
time> checking whether stdint.h conforms to C99... yes
time> checking whether stdint.h predates C++11... no
time> checking whether stdint.h has UINTMAX_WIDTH etc.... no
time> checking whether imaxabs is declared without a macro... yes
time> checking whether imaxdiv is declared without a macro... yes
time> checking whether strtoimax is declared without a macro... yes
time> checking whether strtoumax is declared without a macro... yes
time> checking for inttypes.h... (cached) yes
time> checking whether the inttypes.h PRIxNN macros are broken... no
time> checking for a sed that does not truncate output... /nix/store/2ani2c18qsy26rl75d0qfynwsx5xjb5p-gnused-4.9/bin/sed
time> checking whether malloc, realloc, calloc are POSIX compliant... yes
time> checking for sigset_t... yes
time> checking for pid_t... yes
time> checking for uid_t in sys/types.h... yes
time> checking for stdbool.h that conforms to C99... yes
time> checking for _Bool... yes
time> checking for wchar_t... yes
time> checking whether strerror(0) succeeds... no
time> checking whether ffsl is declared without a macro... yes
time> checking whether ffsll is declared without a macro... yes
time> checking whether memmem is declared without a macro... yes
time> checking whether mempcpy is declared without a macro... no
time> checking whether memrchr is declared without a macro... no
time> checking whether rawmemchr is declared without a macro... no
time> checking whether stpcpy is declared without a macro... yes
time> checking whether stpncpy is declared without a macro... yes
time> checking whether strchrnul is declared without a macro... no
time> checking whether strdup is declared without a macro... yes
time> checking whether strncat is declared without a macro... yes
time> checking whether strndup is declared without a macro... yes
time> checking whether strnlen is declared without a macro... yes
time> checking whether strpbrk is declared without a macro... yes
time> checking whether strsep is declared without a macro... yes
time> checking whether strcasestr is declared without a macro... yes
time> checking whether strtok_r is declared without a macro... yes
time> checking whether strerror_r is declared without a macro... yes
time> checking whether strsignal is declared without a macro... yes
time> checking whether strverscmp is declared without a macro... no
time> checking for mode_t... yes
time> checking for struct timespec in <time.h>... yes
time> checking whether // is distinct from /... (cached) no
time> checking for error_at_line... no
time> checking for getpagesize... yes
time> checking whether getpagesize is declared... yes
time> checking whether program_invocation_name is declared... no
time> checking whether program_invocation_short_name is declared... no
time> checking whether __argv is declared... no
time> checking whether __progname is defined in default libraries... yes
time> checking whether gettimeofday clobbers localtime buffer... no
time> checking for gettimeofday with POSIX signature... yes
time> checking whether INT32_MAX < INTMAX_MAX... yes
time> checking whether INT64_MAX == LONG_MAX... yes
time> checking whether UINT32_MAX < UINTMAX_MAX... yes
time> checking whether UINT64_MAX == ULONG_MAX... yes
time> checking whether program_invocation_name is declared... (cached) no
time> checking whether program_invocation_short_name is declared... (cached) no
time> checking for volatile sig_atomic_t... yes
time> checking for sighandler_t... no
time> checking whether pthread_sigmask is declared without a macro... yes
time> checking whether sigaction is declared without a macro... yes
time> checking whether sigaddset is declared without a macro... yes
time> checking whether sigdelset is declared without a macro... yes
time> checking whether sigemptyset is declared without a macro... yes
time> checking whether sigfillset is declared without a macro... yes
time> checking whether sigismember is declared without a macro... yes
time> checking whether sigpending is declared without a macro... yes
time> checking whether sigprocmask is declared without a macro... yes
time> checking for ssize_t... yes
time> checking for va_copy... yes
time> checking for max_align_t... yes
time> checking whether NULL can be used in arbitrary expressions... yes
time> checking which flavor of printf attribute matches inttypes macros... system
time> checking whether dprintf is declared without a macro... yes
time> checking whether fpurge is declared without a macro... yes
time> checking whether fseeko is declared without a macro... yes
time> checking whether ftello is declared without a macro... yes
time> checking whether getdelim is declared without a macro... yes
time> checking whether getline is declared without a macro... yes
time> checking whether gets is declared without a macro... yes
time> checking whether pclose is declared without a macro... yes
time> checking whether popen is declared without a macro... yes
time> checking whether renameat is declared without a macro... yes
time> checking whether snprintf is declared without a macro... yes
time> checking whether tmpfile is declared without a macro... yes
time> checking whether vdprintf is declared without a macro... yes
time> checking whether vsnprintf is declared without a macro... yes
time> checking whether _Exit is declared without a macro... yes
time> checking whether atoll is declared without a macro... yes
time> checking whether canonicalize_file_name is declared without a macro... no
time> checking whether getloadavg is declared without a macro... yes
time> checking whether getsubopt is declared without a macro... yes
time> checking whether grantpt is declared without a macro... yes
time> checking whether initstate is declared without a macro... yes
time> checking whether initstate_r is declared without a macro... no
time> checking whether mkdtemp is declared without a macro... no
time> checking whether mkostemp is declared without a macro... no
time> checking whether mkostemps is declared without a macro... no
time> checking whether mkstemp is declared without a macro... yes
time> checking whether mkstemps is declared without a macro... no
time> checking whether posix_openpt is declared without a macro... yes
time> checking whether ptsname is declared without a macro... yes
time> checking whether ptsname_r is declared without a macro... yes
time> checking whether qsort_r is declared without a macro... yes
time> checking whether random is declared without a macro... yes
time> checking whether random_r is declared without a macro... no
time> checking whether reallocarray is declared without a macro... no
time> checking whether realpath is declared without a macro... yes
time> checking whether rpmatch is declared without a macro... yes
time> checking whether secure_getenv is declared without a macro... no
time> checking whether setenv is declared without a macro... yes
time> checking whether setstate is declared without a macro... yes
time> checking whether setstate_r is declared without a macro... no
time> checking whether srandom is declared without a macro... yes
time> checking whether srandom_r is declared without a macro... no
time> checking whether strtod is declared without a macro... yes
time> checking whether strtoll is declared without a macro... yes
time> checking whether strtoull is declared without a macro... yes
time> checking whether unlockpt is declared without a macro... yes
time> checking whether unsetenv is declared without a macro... yes
time> checking for working stdnoreturn.h... yes
time> checking whether getrusage is declared without a macro... yes
time> checking whether waitpid is declared without a macro... yes
time> checking whether chdir is declared without a macro... yes
time> checking whether chown is declared without a macro... yes
time> checking whether dup is declared without a macro... yes
time> checking whether dup2 is declared without a macro... yes
time> checking whether dup3 is declared without a macro... no
time> checking whether environ is declared without a macro... no
time> checking whether euidaccess is declared without a macro... no
time> checking whether faccessat is declared without a macro... yes
time> checking whether fchdir is declared without a macro... yes
time> checking whether fchownat is declared without a macro... yes
time> checking whether fdatasync is declared without a macro... no
time> checking whether fsync is declared without a macro... yes
time> checking whether ftruncate is declared without a macro... yes
time> checking whether getcwd is declared without a macro... yes
time> checking whether getdomainname is declared without a macro... yes
time> checking whether getdtablesize is declared without a macro... yes
time> checking whether getgroups is declared without a macro... yes
time> checking whether gethostname is declared without a macro... yes
time> checking whether getlogin is declared without a macro... yes
time> checking whether getlogin_r is declared without a macro... yes
time> checking whether getpagesize is declared without a macro... yes
time> checking whether getusershell is declared without a macro... yes
time> checking whether setusershell is declared without a macro... yes
time> checking whether endusershell is declared without a macro... yes
time> checking whether group_member is declared without a macro... no
time> checking whether isatty is declared without a macro... yes
time> checking whether lchown is declared without a macro... yes
time> checking whether link is declared without a macro... yes
time> checking whether linkat is declared without a macro... yes
time> checking whether lseek is declared without a macro... yes
time> checking whether pipe is declared without a macro... yes
time> checking whether pipe2 is declared without a macro... no
time> checking whether pread is declared without a macro... yes
time> checking whether pwrite is declared without a macro... yes
time> checking whether readlink is declared without a macro... yes
time> checking whether readlinkat is declared without a macro... yes
time> checking whether rmdir is declared without a macro... yes
time> checking whether sethostname is declared without a macro... yes
time> checking whether sleep is declared without a macro... yes
time> checking whether symlink is declared without a macro... yes
time> checking whether symlinkat is declared without a macro... yes
time> checking whether truncate is declared without a macro... yes
time> checking whether ttyname_r is declared without a macro... yes
time> checking whether unlink is declared without a macro... yes
time> checking whether unlinkat is declared without a macro... yes
time> checking whether usleep is declared without a macro... yes
time> checking whether C compiler handles -Werror -Wunknown-warning-option... yes
time> checking whether C compiler handles -Wall... yes
time> checking whether C compiler handles -Wextra... yes
time> checking whether C compiler handles -Wformat-security... yes
time> checking whether C compiler handles -Wswitch-enum... yes
time> checking whether C compiler handles -Wswitch-default... yes
time> checking whether C compiler handles -Wformat-nonliteral... yes
time> checking whether C compiler handles -Wunused-parameter... yes
time> checking whether C compiler handles -Wfloat-equal... yes
time> checking whether C compiler handles -fdiagnostics-show-option... yes
time> checking whether C compiler handles -funit-at-a-time... no
time> checking whether C compiler handles -Wmissing-format-attribute... yes
time> checking whether C compiler handles -Wstrict-overflow... yes
time> checking whether C compiler handles -Wsuggest-attribute=const... no
time> checking whether C compiler handles -Wsuggest-attribute=pure... no
time> checking for ANSI C header files... (cached) yes
time> checking for sys/wait.h that is POSIX.1 compatible... (cached) yes
time> checking for an ANSI C-conforming const... yes
time> checking for pid_t... (cached) yes
time> checking for size_t... yes
time> checking return type of signal handlers... void
time> checking for vprintf... yes
time> checking for _doprnt... no
time> checking for wait3 that fills in rusage... yes
time> checking for strerror... yes
time> checking that generated files are newer than configure... done
time> configure: creating ./config.status
time> config.status: creating Makefile
time> config.status: creating config.h
time> config.status: executing depfiles commands
time> Running phase: buildPhase
time> build flags: SHELL=/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash
time> rm -f lib/getopt.h-t lib/getopt.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */'; \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's|@''HAVE_GETOPT_H''@|1|g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_GETOPT_H''@|<getopt.h>|g' \
time>       -e '/definition of _GL_ARG_NONNULL/r ./lib/arg-nonnull.h' \
time>       < ./lib/getopt.in.h; \
time> } > lib/getopt.h-t && \
time> mv -f lib/getopt.h-t lib/getopt.h
time> rm -f lib/getopt-cdefs.h-t lib/getopt-cdefs.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */'; \
time>           sed -e 's|@''HAVE_SYS_CDEFS_H''@|1|g' \
time>       < ./lib/getopt-cdefs.in.h; \
time> } > lib/getopt-cdefs.h-t && \
time> mv -f lib/getopt-cdefs.h-t lib/getopt-cdefs.h
time> rm -f lib/inttypes.h-t lib/inttypes.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */'; \
time>   sed -e 's/@''HAVE_INTTYPES_H''@/1/g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_INTTYPES_H''@|<inttypes.h>|g' \
time>       -e 's/@''PRI_MACROS_BROKEN''@/0/g' \
time>       -e 's/@''APPLE_UNIVERSAL_BUILD''@/0/g' \
time>       -e 's/@''HAVE_LONG_LONG_INT''@/1/g' \
time>       -e 's/@''HAVE_UNSIGNED_LONG_LONG_INT''@/1/g' \
time>       -e 's/@''PRIPTR_PREFIX''@/"l"/g' \
time>       -e 's/@''GNULIB_IMAXABS''@/0/g' \
time>       -e 's/@''GNULIB_IMAXDIV''@/0/g' \
time>       -e 's/@''GNULIB_STRTOIMAX''@/0/g' \
time>       -e 's/@''GNULIB_STRTOUMAX''@/0/g' \
time>       -e 's/@''HAVE_DECL_IMAXABS''@/1/g' \
time>       -e 's/@''HAVE_DECL_IMAXDIV''@/1/g' \
time>       -e 's/@''HAVE_DECL_STRTOIMAX''@/1/g' \
time>       -e 's/@''HAVE_DECL_STRTOUMAX''@/1/g' \
time>       -e 's/@''REPLACE_STRTOIMAX''@/0/g' \
time>       -e 's/@''REPLACE_STRTOUMAX''@/0/g' \
time>       -e 's/@''INT32_MAX_LT_INTMAX_MAX''@/1/g' \
time>       -e 's/@''INT64_MAX_EQ_LONG_MAX''@/1/g' \
time>       -e 's/@''UINT32_MAX_LT_UINTMAX_MAX''@/1/g' \
time>       -e 's/@''UINT64_MAX_EQ_ULONG_MAX''@/1/g' \
time>       -e '/definitions of _GL_FUNCDECL_RPL/r ./lib/c++defs.h' \
time>       -e '/definition of _GL_ARG_NONNULL/r ./lib/arg-nonnull.h' \
time>       -e '/definition of _GL_WARN_ON_USE/r ./lib/warn-on-use.h' \
time>       < ./lib/inttypes.in.h; \
time> } > lib/inttypes.h-t && \
time> mv lib/inttypes.h-t lib/inttypes.h
time> rm -f lib/limits.h-t lib/limits.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */' && \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_LIMITS_H''@|<limits.h>|g' \
time>       < ./lib/limits.in.h; \
time> } > lib/limits.h-t && \
time> mv lib/limits.h-t lib/limits.h
time> rm -f lib/signal.h-t lib/signal.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */' && \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_SIGNAL_H''@|<signal.h>|g' \
time>       -e 's/@''GNULIB_PTHREAD_SIGMASK''@/0/g' \
time>       -e 's/@''GNULIB_RAISE''@/0/g' \
time>       -e 's/@''GNULIB_SIGNAL_H_SIGPIPE''@/0/g' \
time>       -e 's/@''GNULIB_SIGPROCMASK''@/0/g' \
time>       -e 's/@''GNULIB_SIGACTION''@/0/g' \
time>       -e 's|@''HAVE_POSIX_SIGNALBLOCKING''@|1|g' \
time>       -e 's|@''HAVE_PTHREAD_SIGMASK''@|1|g' \
time>       -e 's|@''HAVE_RAISE''@|1|g' \
time>       -e 's|@''HAVE_SIGSET_T''@|1|g' \
time>       -e 's|@''HAVE_SIGINFO_T''@|1|g' \
time>       -e 's|@''HAVE_SIGACTION''@|1|g' \
time>       -e 's|@''HAVE_STRUCT_SIGACTION_SA_SIGACTION''@|1|g' \
time>       -e 's|@''HAVE_TYPE_VOLATILE_SIG_ATOMIC_T''@|1|g' \
time>       -e 's|@''HAVE_SIGHANDLER_T''@|0|g' \
time>       -e 's|@''REPLACE_PTHREAD_SIGMASK''@|0|g' \
time>       -e 's|@''REPLACE_RAISE''@|0|g' \
time>       -e '/definitions of _GL_FUNCDECL_RPL/r ./lib/c++defs.h' \
time>       -e '/definition of _GL_ARG_NONNULL/r ./lib/arg-nonnull.h' \
time>       -e '/definition of _GL_WARN_ON_USE/r ./lib/warn-on-use.h' \
time>       < ./lib/signal.in.h; \
time> } > lib/signal.h-t && \
time> mv lib/signal.h-t lib/signal.h
time> rm -f lib/stdint.h-t lib/stdint.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */'; \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's/@''HAVE_STDINT_H''@/1/g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_STDINT_H''@|<stdint.h>|g' \
time>       -e 's/@''HAVE_C99_STDINT_H''@/1/g' \
time>       -e 's/@''HAVE_SYS_TYPES_H''@/1/g' \
time>       -e 's/@''HAVE_INTTYPES_H''@/1/g' \
time>       -e 's/@''HAVE_SYS_INTTYPES_H''@/0/g' \
time>       -e 's/@''HAVE_SYS_BITYPES_H''@/0/g' \
time>       -e 's/@''HAVE_WCHAR_H''@/1/g' \
time>       -e 's/@''HAVE_LONG_LONG_INT''@/1/g' \
time>       -e 's/@''HAVE_UNSIGNED_LONG_LONG_INT''@/1/g' \
time>       -e 's/@''APPLE_UNIVERSAL_BUILD''@/0/g' \
time>       -e 's/@''BITSIZEOF_PTRDIFF_T''@//g' \
time>       -e 's/@''PTRDIFF_T_SUFFIX''@//g' \
time>       -e 's/@''BITSIZEOF_SIG_ATOMIC_T''@//g' \
time>       -e 's/@''HAVE_SIGNED_SIG_ATOMIC_T''@//g' \
time>       -e 's/@''SIG_ATOMIC_T_SUFFIX''@//g' \
time>       -e 's/@''BITSIZEOF_SIZE_T''@//g' \
time>       -e 's/@''SIZE_T_SUFFIX''@//g' \
time>       -e 's/@''BITSIZEOF_WCHAR_T''@//g' \
time>       -e 's/@''HAVE_SIGNED_WCHAR_T''@//g' \
time>       -e 's/@''WCHAR_T_SUFFIX''@//g' \
time>       -e 's/@''BITSIZEOF_WINT_T''@//g' \
time>       -e 's/@''HAVE_SIGNED_WINT_T''@//g' \
time>       -e 's/@''WINT_T_SUFFIX''@//g' \
time>       -e 's/@''GNULIB_OVERRIDES_WINT_T''@/0/g' \
time>       < ./lib/stdint.in.h; \
time> } > lib/stdint.h-t && \
time> mv lib/stdint.h-t lib/stdint.h
time> rm -f lib/stdio.h-t lib/stdio.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */' && \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_STDIO_H''@|<stdio.h>|g' \
time>       -e 's/@''GNULIB_DPRINTF''@/0/g' \
time>       -e 's/@''GNULIB_FCLOSE''@/0/g' \
time>       -e 's/@''GNULIB_FDOPEN''@/0/g' \
time>       -e 's/@''GNULIB_FFLUSH''@/0/g' \
time>       -e 's/@''GNULIB_FGETC''@/1/g' \
time>       -e 's/@''GNULIB_FGETS''@/1/g' \
time>       -e 's/@''GNULIB_FOPEN''@/0/g' \
time>       -e 's/@''GNULIB_FPRINTF''@/1/g' \
time>       -e 's/@''GNULIB_FPRINTF_POSIX''@/0/g' \
time>       -e 's/@''GNULIB_FPURGE''@/0/g' \
time>       -e 's/@''GNULIB_FPUTC''@/1/g' \
time>       -e 's/@''GNULIB_FPUTS''@/1/g' \
time>       -e 's/@''GNULIB_FREAD''@/1/g' \
time>       -e 's/@''GNULIB_FREOPEN''@/0/g' \
time>       -e 's/@''GNULIB_FSCANF''@/1/g' \
time>       -e 's/@''GNULIB_FSEEK''@/0/g' \
time>       -e 's/@''GNULIB_FSEEKO''@/0/g' \
time>       -e 's/@''GNULIB_FTELL''@/0/g' \
time>       -e 's/@''GNULIB_FTELLO''@/0/g' \
time>       -e 's/@''GNULIB_FWRITE''@/1/g' \
time>       -e 's/@''GNULIB_GETC''@/1/g' \
time>       -e 's/@''GNULIB_GETCHAR''@/1/g' \
time>       -e 's/@''GNULIB_GETDELIM''@/0/g' \
time>       -e 's/@''GNULIB_GETLINE''@/0/g' \
time>       -e 's/@''GNULIB_OBSTACK_PRINTF''@/0/g' \
time>       -e 's/@''GNULIB_OBSTACK_PRINTF_POSIX''@/0/g' \
time>       -e 's/@''GNULIB_PCLOSE''@/0/g' \
time>       -e 's/@''GNULIB_PERROR''@/0/g' \
time>       -e 's/@''GNULIB_POPEN''@/0/g' \
time>       -e 's/@''GNULIB_PRINTF''@/1/g' \
time>       -e 's/@''GNULIB_PRINTF_POSIX''@/0/g' \
time>       -e 's/@''GNULIB_PUTC''@/1/g' \
time>       -e 's/@''GNULIB_PUTCHAR''@/1/g' \
time>       -e 's/@''GNULIB_PUTS''@/1/g' \
time>       -e 's/@''GNULIB_REMOVE''@/0/g' \
time>       -e 's/@''GNULIB_RENAME''@/0/g' \
time>       -e 's/@''GNULIB_RENAMEAT''@/0/g' \
time>       -e 's/@''GNULIB_SCANF''@/1/g' \
time>       -e 's/@''GNULIB_SNPRINTF''@/0/g' \
time>       -e 's/@''GNULIB_SPRINTF_POSIX''@/0/g' \
time>       -e 's/@''GNULIB_STDIO_H_NONBLOCKING''@/0/g' \
time>       -e 's/@''GNULIB_STDIO_H_SIGPIPE''@/0/g' \
time>       -e 's/@''GNULIB_TMPFILE''@/0/g' \
time>       -e 's/@''GNULIB_VASPRINTF''@/0/g' \
time>       -e 's/@''GNULIB_VDPRINTF''@/0/g' \
time>       -e 's/@''GNULIB_VFPRINTF''@/1/g' \
time>       -e 's/@''GNULIB_VFPRINTF_POSIX''@/0/g' \
time>       -e 's/@''GNULIB_VFSCANF''@/0/g' \
time>       -e 's/@''GNULIB_VSCANF''@/0/g' \
time>       -e 's/@''GNULIB_VPRINTF''@/1/g' \
time>       -e 's/@''GNULIB_VPRINTF_POSIX''@/0/g' \
time>       -e 's/@''GNULIB_VSNPRINTF''@/0/g' \
time>       -e 's/@''GNULIB_VSPRINTF_POSIX''@/0/g' \
time>       < ./lib/stdio.in.h | \
time>   sed -e 's|@''HAVE_DECL_FPURGE''@|1|g' \
time>       -e 's|@''HAVE_DECL_FSEEKO''@|1|g' \
time>       -e 's|@''HAVE_DECL_FTELLO''@|1|g' \
time>       -e 's|@''HAVE_DECL_GETDELIM''@|1|g' \
time>       -e 's|@''HAVE_DECL_GETLINE''@|1|g' \
time>       -e 's|@''HAVE_DECL_OBSTACK_PRINTF''@|1|g' \
time>       -e 's|@''HAVE_DECL_SNPRINTF''@|1|g' \
time>       -e 's|@''HAVE_DECL_VSNPRINTF''@|1|g' \
time>       -e 's|@''HAVE_DPRINTF''@|1|g' \
time>       -e 's|@''HAVE_FSEEKO''@|1|g' \
time>       -e 's|@''HAVE_FTELLO''@|1|g' \
time>       -e 's|@''HAVE_PCLOSE''@|1|g' \
time>       -e 's|@''HAVE_POPEN''@|1|g' \
time>       -e 's|@''HAVE_RENAMEAT''@|1|g' \
time>       -e 's|@''HAVE_VASPRINTF''@|1|g' \
time>       -e 's|@''HAVE_VDPRINTF''@|1|g' \
time>       -e 's|@''REPLACE_DPRINTF''@|0|g' \
time>       -e 's|@''REPLACE_FCLOSE''@|0|g' \
time>       -e 's|@''REPLACE_FDOPEN''@|0|g' \
time>       -e 's|@''REPLACE_FFLUSH''@|0|g' \
time>       -e 's|@''REPLACE_FOPEN''@|0|g' \
time>       -e 's|@''REPLACE_FPRINTF''@|0|g' \
time>       -e 's|@''REPLACE_FPURGE''@|0|g' \
time>       -e 's|@''REPLACE_FREOPEN''@|0|g' \
time>       -e 's|@''REPLACE_FSEEK''@|0|g' \
time>       -e 's|@''REPLACE_FSEEKO''@|0|g' \
time>       -e 's|@''REPLACE_FTELL''@|0|g' \
time>       -e 's|@''REPLACE_FTELLO''@|0|g' \
time>       -e 's|@''REPLACE_GETDELIM''@|0|g' \
time>       -e 's|@''REPLACE_GETLINE''@|0|g' \
time>       -e 's|@''REPLACE_OBSTACK_PRINTF''@|0|g' \
time>       -e 's|@''REPLACE_PERROR''@|0|g' \
time>       -e 's|@''REPLACE_POPEN''@|0|g' \
time>       -e 's|@''REPLACE_PRINTF''@|0|g' \
time>       -e 's|@''REPLACE_REMOVE''@|0|g' \
time>       -e 's|@''REPLACE_RENAME''@|0|g' \
time>       -e 's|@''REPLACE_RENAMEAT''@|0|g' \
time>       -e 's|@''REPLACE_SNPRINTF''@|0|g' \
time>       -e 's|@''REPLACE_SPRINTF''@|0|g' \
time>       -e 's|@''REPLACE_STDIO_READ_FUNCS''@|0|g' \
time>       -e 's|@''REPLACE_STDIO_WRITE_FUNCS''@|0|g' \
time>       -e 's|@''REPLACE_TMPFILE''@|0|g' \
time>       -e 's|@''REPLACE_VASPRINTF''@|0|g' \
time>       -e 's|@''REPLACE_VDPRINTF''@|0|g' \
time>       -e 's|@''REPLACE_VFPRINTF''@|0|g' \
time>       -e 's|@''REPLACE_VPRINTF''@|0|g' \
time>       -e 's|@''REPLACE_VSNPRINTF''@|0|g' \
time>       -e 's|@''REPLACE_VSPRINTF''@|0|g' \
time>       -e 's|@''ASM_SYMBOL_PREFIX''@||g' \
time>       -e '/definitions of _GL_FUNCDECL_RPL/r ./lib/c++defs.h' \
time>       -e '/definition of _GL_ARG_NONNULL/r ./lib/arg-nonnull.h' \
time>       -e '/definition of _GL_WARN_ON_USE/r ./lib/warn-on-use.h'; \
time> } > lib/stdio.h-t && \
time> mv lib/stdio.h-t lib/stdio.h
time> rm -f lib/stdlib.h-t lib/stdlib.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */' && \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_STDLIB_H''@|<stdlib.h>|g' \
time>       -e 's/@''GNULIB__EXIT''@/0/g' \
time>       -e 's/@''GNULIB_ATOLL''@/0/g' \
time>       -e 's/@''GNULIB_CALLOC_POSIX''@/0/g' \
time>       -e 's/@''GNULIB_CANONICALIZE_FILE_NAME''@/0/g' \
time>       -e 's/@''GNULIB_GETLOADAVG''@/0/g' \
time>       -e 's/@''GNULIB_GETSUBOPT''@/0/g' \
time>       -e 's/@''GNULIB_GRANTPT''@/0/g' \
time>       -e 's/@''GNULIB_MALLOC_POSIX''@/1/g' \
time>       -e 's/@''GNULIB_MBTOWC''@/0/g' \
time>       -e 's/@''GNULIB_MKDTEMP''@/0/g' \
time>       -e 's/@''GNULIB_MKOSTEMP''@/0/g' \
time>       -e 's/@''GNULIB_MKOSTEMPS''@/0/g' \
time>       -e 's/@''GNULIB_MKSTEMP''@/0/g' \
time>       -e 's/@''GNULIB_MKSTEMPS''@/0/g' \
time>       -e 's/@''GNULIB_POSIX_OPENPT''@/0/g' \
time>       -e 's/@''GNULIB_PTSNAME''@/0/g' \
time>       -e 's/@''GNULIB_PTSNAME_R''@/0/g' \
time>       -e 's/@''GNULIB_PUTENV''@/0/g' \
time>       -e 's/@''GNULIB_QSORT_R''@/0/g' \
time>       -e 's/@''GNULIB_RANDOM''@/0/g' \
time>       -e 's/@''GNULIB_RANDOM_R''@/0/g' \
time>       -e 's/@''GNULIB_REALLOC_POSIX''@/0/g' \
time>       -e 's/@''GNULIB_REALLOCARRAY''@/0/g' \
time>       -e 's/@''GNULIB_REALPATH''@/0/g' \
time>       -e 's/@''GNULIB_RPMATCH''@/0/g' \
time>       -e 's/@''GNULIB_SECURE_GETENV''@/0/g' \
time>       -e 's/@''GNULIB_SETENV''@/0/g' \
time>       -e 's/@''GNULIB_STRTOD''@/0/g' \
time>       -e 's/@''GNULIB_STRTOLL''@/0/g' \
time>       -e 's/@''GNULIB_STRTOULL''@/0/g' \
time>       -e 's/@''GNULIB_SYSTEM_POSIX''@/0/g' \
time>       -e 's/@''GNULIB_UNLOCKPT''@/0/g' \
time>       -e 's/@''GNULIB_UNSETENV''@/0/g' \
time>       -e 's/@''GNULIB_WCTOMB''@/0/g' \
time>       < ./lib/stdlib.in.h | \
time>   sed -e 's|@''HAVE__EXIT''@|1|g' \
time>       -e 's|@''HAVE_ATOLL''@|1|g' \
time>       -e 's|@''HAVE_CANONICALIZE_FILE_NAME''@|1|g' \
time>       -e 's|@''HAVE_DECL_GETLOADAVG''@|1|g' \
time>       -e 's|@''HAVE_GETSUBOPT''@|1|g' \
time>       -e 's|@''HAVE_GRANTPT''@|1|g' \
time>       -e 's|@''HAVE_DECL_INITSTATE''@|1|g' \
time>       -e 's|@''HAVE_MKDTEMP''@|1|g' \
time>       -e 's|@''HAVE_MKOSTEMP''@|1|g' \
time>       -e 's|@''HAVE_MKOSTEMPS''@|1|g' \
time>       -e 's|@''HAVE_MKSTEMP''@|1|g' \
time>       -e 's|@''HAVE_MKSTEMPS''@|1|g' \
time>       -e 's|@''HAVE_POSIX_OPENPT''@|1|g' \
time>       -e 's|@''HAVE_PTSNAME''@|1|g' \
time>       -e 's|@''HAVE_PTSNAME_R''@|1|g' \
time>       -e 's|@''HAVE_QSORT_R''@|1|g' \
time>       -e 's|@''HAVE_RANDOM''@|1|g' \
time>       -e 's|@''HAVE_RANDOM_H''@|1|g' \
time>       -e 's|@''HAVE_RANDOM_R''@|1|g' \
time>       -e 's|@''HAVE_REALLOCARRAY''@|1|g' \
time>       -e 's|@''HAVE_REALPATH''@|1|g' \
time>       -e 's|@''HAVE_RPMATCH''@|1|g' \
time>       -e 's|@''HAVE_SECURE_GETENV''@|1|g' \
time>       -e 's|@''HAVE_DECL_SETENV''@|1|g' \
time>       -e 's|@''HAVE_DECL_SETSTATE''@|1|g' \
time>       -e 's|@''HAVE_STRTOD''@|1|g' \
time>       -e 's|@''HAVE_STRTOLL''@|1|g' \
time>       -e 's|@''HAVE_STRTOULL''@|1|g' \
time>       -e 's|@''HAVE_STRUCT_RANDOM_DATA''@|1|g' \
time>       -e 's|@''HAVE_SYS_LOADAVG_H''@|0|g' \
time>       -e 's|@''HAVE_UNLOCKPT''@|1|g' \
time>       -e 's|@''HAVE_DECL_UNSETENV''@|1|g' \
time>       -e 's|@''REPLACE_CALLOC''@|0|g' \
time>       -e 's|@''REPLACE_CANONICALIZE_FILE_NAME''@|0|g' \
time>       -e 's|@''REPLACE_MALLOC''@|0|g' \
time>       -e 's|@''REPLACE_MBTOWC''@|0|g' \
time>       -e 's|@''REPLACE_MKSTEMP''@|0|g' \
time>       -e 's|@''REPLACE_PTSNAME''@|0|g' \
time>       -e 's|@''REPLACE_PTSNAME_R''@|0|g' \
time>       -e 's|@''REPLACE_PUTENV''@|0|g' \
time>       -e 's|@''REPLACE_QSORT_R''@|0|g' \
time>       -e 's|@''REPLACE_RANDOM_R''@|0|g' \
time>       -e 's|@''REPLACE_REALLOC''@|0|g' \
time>       -e 's|@''REPLACE_REALPATH''@|0|g' \
time>       -e 's|@''REPLACE_SETENV''@|0|g' \
time>       -e 's|@''REPLACE_STRTOD''@|0|g' \
time>       -e 's|@''REPLACE_UNSETENV''@|0|g' \
time>       -e 's|@''REPLACE_WCTOMB''@|0|g' \
time>       -e '/definitions of _GL_FUNCDECL_RPL/r ./lib/c++defs.h' \
time>       -e '/definition of _Noreturn/r ./lib/_Noreturn.h' \
time>       -e '/definition of _GL_ARG_NONNULL/r ./lib/arg-nonnull.h' \
time>       -e '/definition of _GL_WARN_ON_USE/r ./lib/warn-on-use.h'; \
time> } > lib/stdlib.h-t && \
time> mv lib/stdlib.h-t lib/stdlib.h
time> rm -f lib/string.h-t lib/string.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */' && \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_STRING_H''@|<string.h>|g' \
time>       -e 's/@''GNULIB_EXPLICIT_BZERO''@/0/g' \
time>       -e 's/@''GNULIB_FFSL''@/0/g' \
time>       -e 's/@''GNULIB_FFSLL''@/0/g' \
time>       -e 's/@''GNULIB_MBSLEN''@/0/g' \
time>       -e 's/@''GNULIB_MBSNLEN''@/0/g' \
time>       -e 's/@''GNULIB_MBSCHR''@/0/g' \
time>       -e 's/@''GNULIB_MBSRCHR''@/0/g' \
time>       -e 's/@''GNULIB_MBSSTR''@/0/g' \
time>       -e 's/@''GNULIB_MBSCASECMP''@/0/g' \
time>       -e 's/@''GNULIB_MBSNCASECMP''@/0/g' \
time>       -e 's/@''GNULIB_MBSPCASECMP''@/0/g' \
time>       -e 's/@''GNULIB_MBSCASESTR''@/0/g' \
time>       -e 's/@''GNULIB_MBSCSPN''@/0/g' \
time>       -e 's/@''GNULIB_MBSPBRK''@/0/g' \
time>       -e 's/@''GNULIB_MBSSPN''@/0/g' \
time>       -e 's/@''GNULIB_MBSSEP''@/0/g' \
time>       -e 's/@''GNULIB_MBSTOK_R''@/0/g' \
time>       -e 's/@''GNULIB_MEMCHR''@/0/g' \
time>       -e 's/@''GNULIB_MEMMEM''@/0/g' \
time>       -e 's/@''GNULIB_MEMPCPY''@/0/g' \
time>       -e 's/@''GNULIB_MEMRCHR''@/0/g' \
time>       -e 's/@''GNULIB_RAWMEMCHR''@/0/g' \
time>       -e 's/@''GNULIB_STPCPY''@/0/g' \
time>       -e 's/@''GNULIB_STPNCPY''@/0/g' \
time>       -e 's/@''GNULIB_STRCHRNUL''@/0/g' \
time>       -e 's/@''GNULIB_STRDUP''@/0/g' \
time>       -e 's/@''GNULIB_STRNCAT''@/0/g' \
time>       -e 's/@''GNULIB_STRNDUP''@/0/g' \
time>       -e 's/@''GNULIB_STRNLEN''@/0/g' \
time>       -e 's/@''GNULIB_STRPBRK''@/0/g' \
time>       -e 's/@''GNULIB_STRSEP''@/0/g' \
time>       -e 's/@''GNULIB_STRSTR''@/0/g' \
time>       -e 's/@''GNULIB_STRCASESTR''@/0/g' \
time>       -e 's/@''GNULIB_STRTOK_R''@/0/g' \
time>       -e 's/@''GNULIB_STRERROR''@/1/g' \
time>       -e 's/@''GNULIB_STRERROR_R''@/0/g' \
time>       -e 's/@''GNULIB_STRSIGNAL''@/0/g' \
time>       -e 's/@''GNULIB_STRVERSCMP''@/0/g' \
time>       < ./lib/string.in.h | \
time>   sed -e 's|@''HAVE_EXPLICIT_BZERO''@|1|g' \
time>       -e 's|@''HAVE_FFSL''@|1|g' \
time>       -e 's|@''HAVE_FFSLL''@|1|g' \
time>       -e 's|@''HAVE_MBSLEN''@|0|g' \
time>       -e 's|@''HAVE_MEMCHR''@|1|g' \
time>       -e 's|@''HAVE_DECL_MEMMEM''@|1|g' \
time>       -e 's|@''HAVE_MEMPCPY''@|1|g' \
time>       -e 's|@''HAVE_DECL_MEMRCHR''@|1|g' \
time>       -e 's|@''HAVE_RAWMEMCHR''@|1|g' \
time>       -e 's|@''HAVE_STPCPY''@|1|g' \
time>       -e 's|@''HAVE_STPNCPY''@|1|g' \
time>       -e 's|@''HAVE_STRCHRNUL''@|1|g' \
time>       -e 's|@''HAVE_DECL_STRDUP''@|1|g' \
time>       -e 's|@''HAVE_DECL_STRNDUP''@|1|g' \
time>       -e 's|@''HAVE_DECL_STRNLEN''@|1|g' \
time>       -e 's|@''HAVE_STRPBRK''@|1|g' \
time>       -e 's|@''HAVE_STRSEP''@|1|g' \
time>       -e 's|@''HAVE_STRCASESTR''@|1|g' \
time>       -e 's|@''HAVE_DECL_STRTOK_R''@|1|g' \
time>       -e 's|@''HAVE_DECL_STRERROR_R''@|1|g' \
time>       -e 's|@''HAVE_DECL_STRSIGNAL''@|1|g' \
time>       -e 's|@''HAVE_STRVERSCMP''@|1|g' \
time>       -e 's|@''REPLACE_MEMCHR''@|0|g' \
time>       -e 's|@''REPLACE_MEMMEM''@|0|g' \
time>       -e 's|@''REPLACE_STPNCPY''@|0|g' \
time>       -e 's|@''REPLACE_STRCHRNUL''@|0|g' \
time>       -e 's|@''REPLACE_STRDUP''@|0|g' \
time>       -e 's|@''REPLACE_STRNCAT''@|0|g' \
time>       -e 's|@''REPLACE_STRNDUP''@|0|g' \
time>       -e 's|@''REPLACE_STRNLEN''@|0|g' \
time>       -e 's|@''REPLACE_STRSTR''@|0|g' \
time>       -e 's|@''REPLACE_STRCASESTR''@|0|g' \
time>       -e 's|@''REPLACE_STRTOK_R''@|0|g' \
time>       -e 's|@''REPLACE_STRERROR''@|1|g' \
time>       -e 's|@''REPLACE_STRERROR_R''@|0|g' \
time>       -e 's|@''REPLACE_STRSIGNAL''@|0|g' \
time>       -e 's|@''UNDEFINE_STRTOK_R''@|0|g' \
time>       -e '/definitions of _GL_FUNCDECL_RPL/r ./lib/c++defs.h' \
time>       -e '/definition of _GL_ARG_NONNULL/r ./lib/arg-nonnull.h' \
time>       -e '/definition of _GL_WARN_ON_USE/r ./lib/warn-on-use.h'; \
time>       < ./lib/string.in.h; \
time> } > lib/string.h-t && \
time> mv lib/string.h-t lib/string.h
time> /nix/store/mql535fpbrcjrq1b4bramynsdzxqqbf6-coreutils-9.7/bin/mkdir -p lib/sys
time> rm -f lib/sys/resource.h-t lib/sys/resource.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */'; \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_SYS_RESOURCE_H''@|<sys/resource.h>|g' \
time>       -e 's|@''HAVE_SYS_RESOURCE_H''@|1|g' \
time>       -e 's/@''GNULIB_GETRUSAGE''@/1/g' \
time>       -e 's/@''HAVE_GETRUSAGE''@/1/g' \
time>       -e '/definitions of _GL_FUNCDECL_RPL/r ./lib/c++defs.h' \
time>       -e '/definition of _GL_ARG_NONNULL/r ./lib/arg-nonnull.h' \
time>       -e '/definition of _GL_WARN_ON_USE/r ./lib/warn-on-use.h' \
time>       < ./lib/sys_resource.in.h; \
time> } > lib/sys/resource.h-t && \
time> mv -f lib/sys/resource.h-t lib/sys/resource.h
time> /nix/store/mql535fpbrcjrq1b4bramynsdzxqqbf6-coreutils-9.7/bin/mkdir -p lib/sys
time> rm -f lib/sys/time.h-t lib/sys/time.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */'; \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's/@''HAVE_SYS_TIME_H''@/1/g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_SYS_TIME_H''@|<sys/time.h>|g' \
time>       -e 's/@''GNULIB_GETTIMEOFDAY''@/1/g' \
time>       -e 's|@''HAVE_WINSOCK2_H''@|0|g' \
time>       -e 's/@''HAVE_GETTIMEOFDAY''@/1/g' \
time>       -e 's/@''HAVE_STRUCT_TIMEVAL''@/1/g' \
time>       -e 's/@''REPLACE_GETTIMEOFDAY''@/0/g' \
time>       -e 's/@''REPLACE_STRUCT_TIMEVAL''@/0/g' \
time>       -e '/definitions of _GL_FUNCDECL_RPL/r ./lib/c++defs.h' \
time>       -e '/definition of _GL_ARG_NONNULL/r ./lib/arg-nonnull.h' \
time>       -e '/definition of _GL_WARN_ON_USE/r ./lib/warn-on-use.h' \
time>       < ./lib/sys_time.in.h; \
time> } > lib/sys/time.h-t && \
time> mv lib/sys/time.h-t lib/sys/time.h
time> /nix/store/mql535fpbrcjrq1b4bramynsdzxqqbf6-coreutils-9.7/bin/mkdir -p lib/sys
time> rm -f lib/sys/types.h-t lib/sys/types.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */'; \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_SYS_TYPES_H''@|<sys/types.h>|g' \
time>       -e 's|@''WINDOWS_64_BIT_OFF_T''@|0|g' \
time>       -e 's|@''WINDOWS_STAT_INODES''@|0|g' \
time>       < ./lib/sys_types.in.h; \
time> } > lib/sys/types.h-t && \
time> mv lib/sys/types.h-t lib/sys/types.h
time> /nix/store/mql535fpbrcjrq1b4bramynsdzxqqbf6-coreutils-9.7/bin/mkdir -p lib/sys
time> rm -f lib/sys/wait.h-t lib/sys/wait.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */'; \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_SYS_WAIT_H''@|<sys/wait.h>|g' \
time>       -e 's/@''GNULIB_WAITPID''@/0/g' \
time>       -e '/definitions of _GL_FUNCDECL_RPL/r ./lib/c++defs.h' \
time>       -e '/definition of _GL_WARN_ON_USE/r ./lib/warn-on-use.h' \
time>       < ./lib/sys_wait.in.h; \
time> } > lib/sys/wait.h-t && \
time> mv lib/sys/wait.h-t lib/sys/wait.h
time> rm -f lib/time.h-t lib/time.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */' && \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_TIME_H''@|<time.h>|g' \
time>       -e 's/@''GNULIB_CTIME''@/0/g' \
time>       -e 's/@''GNULIB_LOCALTIME''@/0/g' \
time>       -e 's/@''GNULIB_MKTIME''@/0/g' \
time>       -e 's/@''GNULIB_NANOSLEEP''@/0/g' \
time>       -e 's/@''GNULIB_STRFTIME''@/0/g' \
time>       -e 's/@''GNULIB_STRPTIME''@/0/g' \
time>       -e 's/@''GNULIB_TIMEGM''@/0/g' \
time>       -e 's/@''GNULIB_TIME_R''@/0/g' \
time>       -e 's/@''GNULIB_TIME_RZ''@/0/g' \
time>       -e 's/@''GNULIB_TZSET''@/0/g' \
time>       -e 's|@''HAVE_DECL_LOCALTIME_R''@|1|g' \
time>       -e 's|@''HAVE_NANOSLEEP''@|1|g' \
time>       -e 's|@''HAVE_STRPTIME''@|1|g' \
time>       -e 's|@''HAVE_TIMEGM''@|1|g' \
time>       -e 's|@''HAVE_TIMEZONE_T''@|0|g' \
time>       -e 's|@''HAVE_TZSET''@|1|g' \
time>       -e 's|@''REPLACE_CTIME''@|GNULIB_PORTCHECK|g' \
time>       -e 's|@''REPLACE_GMTIME''@|0|g' \
time>       -e 's|@''REPLACE_LOCALTIME''@|0|g' \
time>       -e 's|@''REPLACE_LOCALTIME_R''@|GNULIB_PORTCHECK|g' \
time>       -e 's|@''REPLACE_MKTIME''@|GNULIB_PORTCHECK|g' \
time>       -e 's|@''REPLACE_NANOSLEEP''@|GNULIB_PORTCHECK|g' \
time>       -e 's|@''REPLACE_STRFTIME''@|GNULIB_PORTCHECK|g' \
time>       -e 's|@''REPLACE_TIMEGM''@|GNULIB_PORTCHECK|g' \
time>       -e 's|@''REPLACE_TZSET''@|GNULIB_PORTCHECK|g' \
time>       -e 's|@''PTHREAD_H_DEFINES_STRUCT_TIMESPEC''@|0|g' \
time>       -e 's|@''SYS_TIME_H_DEFINES_STRUCT_TIMESPEC''@|0|g' \
time>       -e 's|@''TIME_H_DEFINES_STRUCT_TIMESPEC''@|1|g' \
time>       -e 's|@''UNISTD_H_DEFINES_STRUCT_TIMESPEC''@|0|g' \
time>       -e '/definitions of _GL_FUNCDECL_RPL/r ./lib/c++defs.h' \
time>       -e '/definition of _GL_ARG_NONNULL/r ./lib/arg-nonnull.h' \
time>       -e '/definition of _GL_WARN_ON_USE/r ./lib/warn-on-use.h' \
time>       < ./lib/time.in.h; \
time> } > lib/time.h-t && \
time> mv lib/time.h-t lib/time.h
time> rm -f lib/unistd.h-t lib/unistd.h && \
time> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */'; \
time>   sed -e 's|@''GUARD_PREFIX''@|GL|g' \
time>       -e 's|@''HAVE_UNISTD_H''@|1|g' \
time>       -e 's|@''INCLUDE_NEXT''@|include_next|g' \
time>       -e 's|@''PRAGMA_SYSTEM_HEADER''@|#pragma GCC system_header|g' \
time>       -e 's|@''PRAGMA_COLUMNS''@||g' \
time>       -e 's|@''NEXT_UNISTD_H''@|<unistd.h>|g' \
time>       -e 's|@''WINDOWS_64_BIT_OFF_T''@|0|g' \
time>       -e 's/@''GNULIB_CHDIR''@/0/g' \
time>       -e 's/@''GNULIB_CHOWN''@/0/g' \
time>       -e 's/@''GNULIB_CLOSE''@/0/g' \
time>       -e 's/@''GNULIB_DUP''@/0/g' \
time>       -e 's/@''GNULIB_DUP2''@/0/g' \
time>       -e 's/@''GNULIB_DUP3''@/0/g' \
time>       -e 's/@''GNULIB_ENVIRON''@/0/g' \
time>       -e 's/@''GNULIB_EUIDACCESS''@/0/g' \
time>       -e 's/@''GNULIB_FACCESSAT''@/0/g' \
time>       -e 's/@''GNULIB_FCHDIR''@/0/g' \
time>       -e 's/@''GNULIB_FCHOWNAT''@/0/g' \
time>       -e 's/@''GNULIB_FDATASYNC''@/0/g' \
time>       -e 's/@''GNULIB_FSYNC''@/0/g' \
time>       -e 's/@''GNULIB_FTRUNCATE''@/0/g' \
time>       -e 's/@''GNULIB_GETCWD''@/0/g' \
time>       -e 's/@''GNULIB_GETDOMAINNAME''@/0/g' \
time>       -e 's/@''GNULIB_GETDTABLESIZE''@/0/g' \
time>       -e 's/@''GNULIB_GETGROUPS''@/0/g' \
time>       -e 's/@''GNULIB_GETHOSTNAME''@/0/g' \
time>       -e 's/@''GNULIB_GETLOGIN''@/0/g' \
time>       -e 's/@''GNULIB_GETLOGIN_R''@/0/g' \
time>       -e 's/@''GNULIB_GETPAGESIZE''@/1/g' \
time>       -e 's/@''GNULIB_GETUSERSHELL''@/0/g' \
time>       -e 's/@''GNULIB_GROUP_MEMBER''@/0/g' \
time>       -e 's/@''GNULIB_ISATTY''@/0/g' \
time>       -e 's/@''GNULIB_LCHOWN''@/0/g' \
time>       -e 's/@''GNULIB_LINK''@/0/g' \
time>       -e 's/@''GNULIB_LINKAT''@/0/g' \
time>       -e 's/@''GNULIB_LSEEK''@/0/g' \
time>       -e 's/@''GNULIB_PIPE''@/0/g' \
time>       -e 's/@''GNULIB_PIPE2''@/0/g' \
time>       -e 's/@''GNULIB_PREAD''@/0/g' \
time>       -e 's/@''GNULIB_PWRITE''@/0/g' \
time>       -e 's/@''GNULIB_READ''@/0/g' \
time>       -e 's/@''GNULIB_READLINK''@/0/g' \
time>       -e 's/@''GNULIB_READLINKAT''@/0/g' \
time>       -e 's/@''GNULIB_RMDIR''@/0/g' \
time>       -e 's/@''GNULIB_SETHOSTNAME''@/0/g' \
time>       -e 's/@''GNULIB_SLEEP''@/0/g' \
time>       -e 's/@''GNULIB_SYMLINK''@/0/g' \
time>       -e 's/@''GNULIB_SYMLINKAT''@/0/g' \
time>       -e 's/@''GNULIB_TRUNCATE''@/0/g' \
time>       -e 's/@''GNULIB_TTYNAME_R''@/0/g' \
time>       -e 's/@''GNULIB_UNISTD_H_GETOPT''@/01/g' \
time>       -e 's/@''GNULIB_UNISTD_H_NONBLOCKING''@/0/g' \
time>       -e 's/@''GNULIB_UNISTD_H_SIGPIPE''@/0/g' \
time>       -e 's/@''GNULIB_UNLINK''@/0/g' \
time>       -e 's/@''GNULIB_UNLINKAT''@/0/g' \
time>       -e 's/@''GNULIB_USLEEP''@/0/g' \
time>       -e 's/@''GNULIB_WRITE''@/0/g' \
time>       < ./lib/unistd.in.h | \
time>   sed -e 's|@''HAVE_CHOWN''@|1|g' \
time>       -e 's|@''HAVE_DUP2''@|1|g' \
time>       -e 's|@''HAVE_DUP3''@|1|g' \
time>       -e 's|@''HAVE_EUIDACCESS''@|1|g' \
time>       -e 's|@''HAVE_FACCESSAT''@|1|g' \
time>       -e 's|@''HAVE_FCHDIR''@|1|g' \
time>       -e 's|@''HAVE_FCHOWNAT''@|1|g' \
time>       -e 's|@''HAVE_FDATASYNC''@|1|g' \
time>       -e 's|@''HAVE_FSYNC''@|1|g' \
time>       -e 's|@''HAVE_FTRUNCATE''@|1|g' \
time>       -e 's|@''HAVE_GETDTABLESIZE''@|1|g' \
time>       -e 's|@''HAVE_GETGROUPS''@|1|g' \
time>       -e 's|@''HAVE_GETHOSTNAME''@|1|g' \
time>       -e 's|@''HAVE_GETPAGESIZE''@|1|g' \
time>       -e 's|@''HAVE_GROUP_MEMBER''@|1|g' \
time>       -e 's|@''HAVE_LCHOWN''@|1|g' \
time>       -e 's|@''HAVE_LINK''@|1|g' \
time>       -e 's|@''HAVE_LINKAT''@|1|g' \
time>       -e 's|@''HAVE_PIPE''@|1|g' \
time>       -e 's|@''HAVE_PIPE2''@|1|g' \
time>       -e 's|@''HAVE_PREAD''@|1|g' \
time>       -e 's|@''HAVE_PWRITE''@|1|g' \
time>       -e 's|@''HAVE_READLINK''@|1|g' \
time>       -e 's|@''HAVE_READLINKAT''@|1|g' \
time>       -e 's|@''HAVE_SETHOSTNAME''@|1|g' \
time>       -e 's|@''HAVE_SLEEP''@|1|g' \
time>       -e 's|@''HAVE_SYMLINK''@|1|g' \
time>       -e 's|@''HAVE_SYMLINKAT''@|1|g' \
time>       -e 's|@''HAVE_TRUNCATE''@|1|g' \
time>       -e 's|@''HAVE_UNLINKAT''@|1|g' \
time>       -e 's|@''HAVE_USLEEP''@|1|g' \
time>       -e 's|@''HAVE_DECL_ENVIRON''@|1|g' \
time>       -e 's|@''HAVE_DECL_FCHDIR''@|1|g' \
time>       -e 's|@''HAVE_DECL_FDATASYNC''@|1|g' \
time>       -e 's|@''HAVE_DECL_GETDOMAINNAME''@|1|g' \
time>       -e 's|@''HAVE_DECL_GETLOGIN''@|1|g' \
time>       -e 's|@''HAVE_DECL_GETLOGIN_R''@|1|g' \
time>       -e 's|@''HAVE_DECL_GETPAGESIZE''@|1|g' \
time>       -e 's|@''HAVE_DECL_GETUSERSHELL''@|1|g' \
time>       -e 's|@''HAVE_DECL_SETHOSTNAME''@|1|g' \
time>       -e 's|@''HAVE_DECL_TTYNAME_R''@|1|g' \
time>       -e 's|@''HAVE_OS_H''@|0|g' \
time>       -e 's|@''HAVE_SYS_PARAM_H''@|0|g' \
time>   | \
time>   sed -e 's|@''REPLACE_CHOWN''@|0|g' \
time>       -e 's|@''REPLACE_CLOSE''@|0|g' \
time>       -e 's|@''REPLACE_DUP''@|0|g' \
time>       -e 's|@''REPLACE_DUP2''@|0|g' \
time>       -e 's|@''REPLACE_FACCESSAT''@|0|g' \
time>       -e 's|@''REPLACE_FCHOWNAT''@|0|g' \
time>       -e 's|@''REPLACE_FTRUNCATE''@|0|g' \
time>       -e 's|@''REPLACE_GETCWD''@|0|g' \
time>       -e 's|@''REPLACE_GETDOMAINNAME''@|0|g' \
time>       -e 's|@''REPLACE_GETDTABLESIZE''@|0|g' \
time>       -e 's|@''REPLACE_GETLOGIN_R''@|0|g' \
time>       -e 's|@''REPLACE_GETGROUPS''@|0|g' \
time>       -e 's|@''REPLACE_GETPAGESIZE''@|0|g' \
time>       -e 's|@''REPLACE_ISATTY''@|0|g' \
time>       -e 's|@''REPLACE_LCHOWN''@|0|g' \
time>       -e 's|@''REPLACE_LINK''@|0|g' \
time>       -e 's|@''REPLACE_LINKAT''@|0|g' \
time>       -e 's|@''REPLACE_LSEEK''@|0|g' \
time>       -e 's|@''REPLACE_PREAD''@|0|g' \
time>       -e 's|@''REPLACE_PWRITE''@|0|g' \
time>       -e 's|@''REPLACE_READ''@|0|g' \
time>       -e 's|@''REPLACE_READLINK''@|0|g' \
time>       -e 's|@''REPLACE_READLINKAT''@|0|g' \
time>       -e 's|@''REPLACE_RMDIR''@|0|g' \
time>       -e 's|@''REPLACE_SLEEP''@|0|g' \
time>       -e 's|@''REPLACE_SYMLINK''@|0|g' \
time>       -e 's|@''REPLACE_SYMLINKAT''@|0|g' \
time>       -e 's|@''REPLACE_TRUNCATE''@|0|g' \
time>       -e 's|@''REPLACE_TTYNAME_R''@|0|g' \
time>       -e 's|@''REPLACE_UNLINK''@|0|g' \
time>       -e 's|@''REPLACE_UNLINKAT''@|0|g' \
time>       -e 's|@''REPLACE_USLEEP''@|0|g' \
time>       -e 's|@''REPLACE_WRITE''@|0|g' \
time>       -e 's|@''UNISTD_H_HAVE_WINSOCK2_H''@|0|g' \
time>       -e 's|@''UNISTD_H_HAVE_WINSOCK2_H_AND_USE_SOCKETS''@|0|g' \
time>       -e '/definitions of _GL_FUNCDECL_RPL/r ./lib/c++defs.h' \
time>       -e '/definition of _GL_ARG_NONNULL/r ./lib/arg-nonnull.h' \
time>       -e '/definition of _GL_WARN_ON_USE/r ./lib/warn-on-use.h'; \
time> } > lib/unistd.h-t && \
time> mv lib/unistd.h-t lib/unistd.h
time> make  all-am
time> make[1]: Entering directory '/private/tmp/nix-build-time-1.9.drv-2/time-1.9'
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src -I./lib/ -I./lib     -g -O2 -c -o lib/lib_libtime_a-dirname-lgpl.o `test -f 'lib/dirname-lgpl.c' || echo './'`lib/dirname-lgpl.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src -I./lib/ -I./lib     -g -O2 -c -o lib/lib_libtime_a-basename-lgpl.o `test -f 'lib/basename-lgpl.c' || echo './'`lib/basename-lgpl.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src -I./lib/ -I./lib     -g -O2 -c -o lib/lib_libtime_a-stripslash.o `test -f 'lib/stripslash.c' || echo './'`lib/stripslash.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src -I./lib/ -I./lib     -g -O2 -c -o lib/lib_libtime_a-getprogname.o `test -f 'lib/getprogname.c' || echo './'`lib/getprogname.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src -I./lib/ -I./lib     -g -O2 -c -o lib/lib_libtime_a-progname.o `test -f 'lib/progname.c' || echo './'`lib/progname.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src -I./lib/ -I./lib     -g -O2 -c -o lib/lib_libtime_a-unistd.o `test -f 'lib/unistd.c' || echo './'`lib/unistd.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src -I./lib/ -I./lib     -g -O2 -c -o lib/lib_libtime_a-version-etc.o `test -f 'lib/version-etc.c' || echo './'`lib/version-etc.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src -I./lib/ -I./lib     -g -O2 -c -o lib/lib_libtime_a-version-etc-fsf.o `test -f 'lib/version-etc-fsf.c' || echo './'`lib/version-etc-fsf.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src   -g -O2 -c -o lib/error.o lib/error.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src   -g -O2 -c -o lib/getopt.o lib/getopt.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src   -g -O2 -c -o lib/getopt1.o lib/getopt1.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src   -g -O2 -c -o lib/localtime-buffer.o lib/localtime-buffer.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src   -g -O2 -c -o lib/strerror.o lib/strerror.c
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src   -g -O2 -c -o lib/strerror-override.o lib/strerror-override.c
time> rm -f lib/libtime.a
time> ar cr lib/libtime.a lib/lib_libtime_a-dirname-lgpl.o lib/lib_libtime_a-basename-lgpl.o lib/lib_libtime_a-stripslash.o lib/lib_libtime_a-getprogname.o lib/lib_libtime_a-progname.o lib/lib_libtime_a-unistd.o lib/lib_libtime_a-version-etc.o lib/lib_libtime_a-version-etc-fsf.o lib/error.o lib/getopt.o lib/getopt1.o lib/localtime-buffer.o lib/strerror.o lib/strerror-override.o
time> ranlib lib/libtime.a
time> clang -DHAVE_CONFIG_H -I.  -Ilib -I./lib -I./lib -Isrc -I./src  -Wall -Wextra -Wformat-security -Wswitch-enum -Wswitch-default -Wformat-nonliteral -Wunused-parameter -Wfloat-equal -fdiagnostics-show-option -Wmissing-format-attribute -Wstrict-overflow -g -O2 -c -o src/time-time.o `test -f 'src/time.c' || echo './'`src/time.c
time> src/time.c:318:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
time>   318 | fprintargv (fp, argv, filler)
time>       | ^
time> src/time.c:344:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
time>   344 | linear_argv (argv)
time>       | ^
time> src/time.c:424:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
time>   424 | summarize (fp, fmt, command, resp)
time>       | ^
time> src/time.c:640:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
time>   640 | getargs (argc, argv)
time>       | ^
time> src/time.c:731:3: error: unknown type name '__sighandler_t'; did you mean 'sighandler_t'?
time>   731 |   __sighandler_t interrupt_signal, quit_signal;
time>       |   ^~~~~~~~~~~~~~
time>       |   sighandler_t
time> lib/signal.h:553:16: note: 'sighandler_t' declared here
time>   553 | typedef void (*sighandler_t) (int);
time>       |                ^
time> src/time.c:726:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
time>   726 | run_command (cmd, resp)
time>       | ^
time> src/time.c:772:16: warning: passing 'const char **' to parameter of type 'char *const *' discards qualifiers in nested pointer types [-Wincompatible-pointer-types-discards-qualifiers]
time>   772 |   run_command (command_line, &res);
time>       |                ^~~~~~~~~~~~
time> src/time.c:762:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
time>   762 | main (argc, argv)
time>       | ^
time> 7 warnings and 1 error generated.
time> make[1]: *** [Makefile:1867: src/time-time.o] Error 1
time> make[1]: Leaving directory '/private/tmp/nix-build-time-1.9.drv-2/time-1.9'
time> make: *** [Makefile:1337: all] Error 2
error: builder for '/nix/store/wggi5xqxkj0lrvbm8jf0px5g32qsqr0w-time-1.9.drv' failed with exit code 2;
       last 25 log lines:
       >   424 | summarize (fp, fmt, command, resp)
       >       | ^
       > src/time.c:640:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
       >   640 | getargs (argc, argv)
       >       | ^
       > src/time.c:731:3: error: unknown type name '__sighandler_t'; did you mean 'sighandler_t'?
       >   731 |   __sighandler_t interrupt_signal, quit_signal;
       >       |   ^~~~~~~~~~~~~~
       >       |   sighandler_t
       > lib/signal.h:553:16: note: 'sighandler_t' declared here
       >   553 | typedef void (*sighandler_t) (int);
       >       |                ^
       > src/time.c:726:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
       >   726 | run_command (cmd, resp)
       >       | ^
       > src/time.c:772:16: warning: passing 'const char **' to parameter of type 'char *const *' discards qualifiers in nested pointer types [-Wincompatible-pointer-types-discards-qualifiers]
       >   772 |   run_command (command_line, &res);
       >       |                ^~~~~~~~~~~~
       > src/time.c:762:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
       >   762 | main (argc, argv)
       >       | ^
       > 7 warnings and 1 error generated.
       > make[1]: *** [Makefile:1867: src/time-time.o] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-time-1.9.drv-2/time-1.9'
       > make: *** [Makefile:1337: all] Error 2
       For full logs, run:
         nix log /nix/store/wggi5xqxkj0lrvbm8jf0px5g32qsqr0w-time-1.9.drv
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/lvwgkdy9nrki8qcrdsqnpfrk7562m1dc-source`

### Notify maintainers

None listed: https://github.com/NixOS/nixpkgs/blob/1c2527a8e2501a833c03da3074892c0669bed8f0/pkgs/by-name/ti/time/package.nix#L9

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
GitHub: https://github.com/NixOS/nixpkgs/issues/452394
