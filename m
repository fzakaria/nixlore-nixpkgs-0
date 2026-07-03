From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Fri, 03 Jul 2026 06:19:58 +0000
Message-ID: <537028.c4873131352@nixpkgs.nixlore.dev>
In-Reply-To: <537028@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#issuecomment-4873131352
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running phase: unpackPhase
unpacking source archive /nix/store/0g08hg55jfy1yzzwwv25rhz5ivx3fgd3-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2 --libdir=/nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/lib --libexecdir=/nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/libexec --bindir=/nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/bin --sbindir=/nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/sbin --includedir=/nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include --mandir=/nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/share/man --infodir=/nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/share/info --localedir=/nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dmultilib=true -Dsanitize-bounds=false -Dsanitize-trap-on-error=false -Dprofile=false -Danalyzer=false -Dassert-verbose=true -Dfast-strcmp=true -Dpicolib=false -Dsemihost=false -Duse-stdlib=true -Dspecsdir=/nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/lib -Dtinystdio=true -Dio-c99-formats=true -Dio-long-long=false -Dio-pos-args=false -Dio-long-double=false -Dio-float-exact=true -Datomic-ungetc=true -Dposix-console=true -Dformat-default=double -Dprintf-aliases=true -Dio-percent-b=false -Dprintf-small-ultoa=true -Dprintf-percent-n=false -Dminimal-io-long-long=false -Dfast-bufio=false -Dio-wchar=false -Dmb-capable=false -Dmb-extended-charsets=false -Dmb-ucs-charsets=auto -Dmb-iso-charsets=auto -Dmb-jis-charsets=auto -Dmb-windows-charsets=auto -Dpicocrt=false -Dpicocrt-enable-mmu=true -Dpicocrt-lib=true -Dpicoexit=true -Dnewlib-initfini-array=true -Dcrt-runtime-size=false -Dnewlib-atexit-dynamic-alloc=false -Dnewlib-global-atexit=true -Dnewlib-register-fini=false -Dnewlib-nano-malloc=true -Dnano-malloc-clear-freed=false -Dnewlib-multithread=true -Dthread-local-storage=picolibc -Dtls-model=global-dynamic -Dnewlib-global-errno=false -Derrno-function=auto -Dtls-rp2040=false -Dwant-math-errno=false -Dtests=true -Dtests-cdefs=false
The Meson build system
Version: 1.10.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: picolibc
Project version: 1.8.9
C compiler for the host machine: gcc (gcc 15.2.0 "gcc (GCC) 15.2.0")
C linker for the host machine: gcc ld.bfd 2.46
Host machine cpu family: x86_64
Host machine cpu: x86_64
Checking if "long double check" compiles: YES 
C++ compiler for the host machine: g++ (gcc 15.2.0 "g++ (GCC) 15.2.0")
C++ linker for the host machine: g++ ld.bfd 2.46
Compiler for C++ supports arguments -fno-common: YES 
Compiler for C++ supports arguments -frounding-math: YES 
Compiler for C++ supports arguments -fsignaling-nans: YES 
Compiler for C++ supports arguments -Wno-unsupported-floating-point-opt: NO 
Compiler for C++ supports arguments -fno-builtin-copysignl: YES 
Compiler for C supports arguments -fno-common: YES 
Compiler for C supports arguments -frounding-math: YES 
Compiler for C supports arguments -fsignaling-nans: YES 
Compiler for C supports arguments -Wno-unsupported-floating-point-opt: NO 
Compiler for C supports arguments -fno-builtin-copysignl: YES 
Compiler for C supports arguments -fsanitize=bounds: YES 
Compiler for C supports arguments -fsanitize-undefined-trap-on-error: YES 
Compiler for C supports arguments -fno-sanitize-undefined-trap-on-error: YES 
Compiler for C supports arguments -static-libubsan: YES 
Program nm found: YES
Program scripts/duplicate-names found: YES (/build/source/scripts/duplicate-names)
Compiler for C supports link arguments -Wl,--defsym=start=0: YES 
Compiler for C supports link arguments -Wl,-alias,main,testalias: NO 
Compiler for C supports function attribute alias: YES 
Compiler for C supports function attribute format: YES 
Compiler for C supports function attribute weak: YES 
Configuring picolibc.specs using configuration
Configuring picolibcpp.specs using configuration
Compiler for C supports arguments -Werror=vla: YES 
Compiler for C supports arguments -Warray-bounds: YES 
Compiler for C supports arguments -Werror=double-promotion: YES 
Compiler for C supports arguments -Wno-missing-braces: YES 
Compiler for C supports arguments -Wno-return-type: YES 
Compiler for C supports arguments -Wno-unused-command-line-argument: NO 
Compiler for C supports arguments -Wmissing-prototypes: YES 
Compiler for C supports arguments -Wmissing-declarations: YES 
Compiler for C supports arguments -Werror=implicit-fallthrough=5: YES 
Compiler for C supports arguments -Werror=unreachable-code-fallthrough: NO 
Compiler for C supports arguments -Werror=implicit-function-declaration: YES 
Compiler for C supports arguments -Wold-style-definition: YES 
Compiler for C supports arguments -Wno-implicit-int: YES 
Compiler for C supports arguments -fno-stack-protector: YES 
Compiler for C++ supports arguments -Werror=vla: YES 
Compiler for C++ supports arguments -Warray-bounds: YES 
Compiler for C++ supports arguments -Werror=double-promotion: YES 
Compiler for C++ supports arguments -Wno-missing-braces: YES 
Compiler for C++ supports arguments -Wno-return-type: YES 
Compiler for C++ supports arguments -Wno-unused-command-line-argument: NO 
Compiler for C++ supports arguments -Wmissing-prototypes: NO 
Compiler for C++ supports arguments -Wmissing-declarations: YES 
Compiler for C++ supports arguments -Werror=implicit-fallthrough=5: YES 
Compiler for C++ supports arguments -Werror=unreachable-code-fallthrough: NO 
Compiler for C++ supports arguments -fno-exceptions: YES 
Compiler for C++ supports arguments -fno-unwind-tables: YES 
Compiler for C++ supports arguments -fno-stack-protector: YES 
Checking if "packed structs may contain bitfields" compiles: YES 
Checking if "has __builtin_mul_overflow" links: YES 
Checking if "has __builtin_add_overflow" links: YES 
Checking if "supports _Complex" compiles: YES 
Checking if "supports __builtin_complex" compiles: YES 
Checking if "has __builtin_expect" links: YES 
Compiler for C supports arguments -Werror: YES 
Checking if "attribute __alloc_size__" compiles: YES 
Checking if "attributes constructor/destructor" compiles: YES 
Configuring picolibc.ld using configuration
Configuring picolibcpp.ld using configuration
Checking if "test for __builtin_alloca" links: YES 
Checking if "test for __builtin_ffs" links: YES 
Checking if "test for __builtin_ffsl" links: YES 
Checking if "test for __builtin_ffsll" links: YES 
Checking if "test for __builtin_ctz" links: YES 
Checking if "test for __builtin_ctzl" links: YES 
Checking if "test for __builtin_ctzll" links: YES 
Checking if "test for __builtin_copysignl" links: YES 
Checking if "test for __builtin_copysign" links: YES 
Checking if "test for __builtin_isinfl" links: YES 
Checking if "test for __builtin_isinf" links: YES 
Checking if "test for __builtin_isnanl" links: YES 
Checking if "test for __builtin_isnan" links: YES 
Checking if "test for __builtin_finitel" links: YES 
Checking if "test for __builtin_isfinite" links: YES 
Checking if "test for __builtin_issignalingl" links: NO 
Compiler for C supports arguments -fno-tree-loop-distribute-patterns: YES 
Checking if "no_builtin attribute" compiles: NO 
Compiler for C supports function attribute always_inline: YES 
Compiler for C supports function attribute gnu_inline: YES 
Checking if "detect errno function" links: YES 
Compiler for C supports arguments -fno-builtin: YES 
Compiler for C supports arguments -ffunction-sections: YES 
Compiler for C supports arguments -fstack-protector-all: YES 
Compiler for C supports arguments -fstack-protector-strong: YES 
Compiler for C supports link arguments -Wl,--gc-sections: YES 
Compiler for C supports link arguments -Wl,--no-warn-rwx-segments: YES 
Compiler for C supports link arguments -lgcc: YES 
Compiler for C supports arguments -fno-builtin-malloc: YES 
Compiler for C supports arguments -fno-builtin-free: YES 
Message: libc/string/memchr.c: machine overrides generic
Message: libc/string/memcmp.c: machine overrides generic
Message: libc/string/memcpy.S: machine overrides generic
Message: libc/string/memmove.c: machine overrides generic
Message: libc/string/memset.S: machine overrides generic
Message: libc/string/strchr.c: machine overrides generic
Message: libc/string/strlen.c: machine overrides generic
Message: libc/include/machine/fastmath.h: machine overrides generic
Message: libc/include/machine/fenv.h: machine overrides generic
Checking if "x86_64 check" compiles: YES 
Message: libm/fenv/fenv.c: machine overrides generic
Configuring picolibc.h using configuration
Build targets in project: 109
NOTICE: Future-deprecated features used:
 * 0.58.0: {'meson.get_cross_property'}

picolibc 1.8.9

  User defined options
    analyzer                   : false
    assert-verbose             : true
    atomic-ungetc              : true
    auto_features              : enabled
    bindir                     : /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/bin
    buildtype                  : plain
    crt-runtime-size           : false
    errno-function             : auto
    fast-bufio                 : false
    fast-strcmp                : true
    format-default             : double
    includedir                 : /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
    infodir                    : /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/share/info
    io-c99-formats             : true
    io-float-exact             : true
    io-long-double             : false
    io-long-long               : false
    io-percent-b               : false
    io-pos-args                : false
    io-wchar                   : false
    libdir                     : /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/lib
    libexecdir                 : /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/libexec
    localedir                  : /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/share/locale
    mandir                     : /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/share/man
    mb-capable                 : false
    mb-extended-charsets       : false
    mb-iso-charsets            : auto
    mb-jis-charsets            : auto
    mb-ucs-charsets            : auto
    mb-windows-charsets        : auto
    minimal-io-long-long       : false
    multilib                   : true
    nano-malloc-clear-freed    : false
    newlib-atexit-dynamic-alloc: false
    newlib-global-atexit       : true
    newlib-global-errno        : false
    newlib-initfini-array      : true
    newlib-multithread         : true
    newlib-nano-malloc         : true
    newlib-register-fini       : false
    picocrt                    : false
    picocrt-enable-mmu         : true
    picocrt-lib                : true
    picoexit                   : true
    picolib                    : false
    posix-console              : true
    prefix                     : /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2
    printf-aliases             : true
    printf-percent-n           : false
    printf-small-ultoa         : true
    profile                    : false
    sanitize-bounds            : false
    sanitize-trap-on-error     : false
    sbindir                    : /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/sbin
    semihost                   : false
    specsdir                   : /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/lib
    tests                      : true
    tests-cdefs                : false
    thread-local-storage       : picolibc
    tinystdio                  : true
    tls-model                  : global-dynamic
    tls-rp2040                 : false
    use-stdlib                 : true
    want-math-errno            : false
    wrap_mode                  : nodownload

Found ninja-1.13.2 at /nix/store/p09rxlcxr21s9lq7z1rcg5i03kgk9xim-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j16
[1/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/memcpy.S.o
[2/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/memset.S.o
[3/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/setjmp.S.o
[4/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/memcmp.S.o
[5/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/memmove.S.o
[6/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/strchr.S.o
[7/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/strlen.S.o
[8/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/memchr.S.o
[9/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/strlen.c.o
[10/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/memcmp.c.o
[11/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-calloc.c.o
[12/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/memchr.c.o
[13/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-getpagesize.c.o
[14/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-free.c.o
[15/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/strchr.c.o
[16/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-malloc-usable-size.c.o
[17/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-mallopt.c.o
[18/1301] Compiling C object newlib/libc/machine/x86/libmachine.a.p/memmove.c.o
[19/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-malloc-stats.c.o
[20/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-posix-memalign.c.o
[21/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-mallinfo.c.o
[22/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-pvalloc.c.o
[23/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-memalign.c.o
[24/1301] Compiling C object newlib/libc.a.p/libc_argz_argz_add.c.o
[25/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-malloc.c.o
[26/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-valloc.c.o
[27/1301] Compiling C object newlib/libc/string/libstrcmp.a.p/strcmp.c.o
[28/1301] Compiling C object newlib/libc.a.p/libc_argz_argz_append.c.o
[29/1301] Compiling C object newlib/libc.a.p/libc_argz_argz_add_sep.c.o
[30/1301] Compiling C object newlib/libc.a.p/libc_argz_argz_count.c.o
[31/1301] Compiling C object newlib/libc/stdlib/libstdlib_malloc.a.p/nano-realloc.c.o
[32/1301] Compiling C object newlib/libc.a.p/libc_argz_argz_next.c.o
[33/1301] Compiling C object newlib/libc.a.p/libc_argz_argz_extract.c.o
[34/1301] Compiling C object newlib/libc.a.p/libc_argz_argz_create.c.o
[35/1301] Compiling C object newlib/libc.a.p/libc_argz_argz_delete.c.o
[36/1301] Compiling C object newlib/libc.a.p/libc_argz_argz_create_sep.c.o
[37/1301] Compiling C object newlib/libc.a.p/libc_argz_argz_stringify.c.o
[38/1301] Compiling C object newlib/libc.a.p/libc_argz_argz_insert.c.o
[39/1301] Compiling C object newlib/libc.a.p/libc_argz_argz_replace.c.o
[40/1301] Compiling C object newlib/libc.a.p/libc_argz_envz_add.c.o
[41/1301] Compiling C object newlib/libc.a.p/libc_argz_buf_findstr.c.o
[42/1301] Compiling C object newlib/libc.a.p/libc_argz_envz_entry.c.o
[43/1301] Compiling C object newlib/libc.a.p/libc_ctype_ctype_.c.o
[44/1301] Compiling C object newlib/libc.a.p/libc_ctype_ctype_wide.c.o
[45/1301] Compiling C object newlib/libc.a.p/libc_argz_envz_get.c.o
[46/1301] Compiling C object newlib/libc.a.p/libc_ctype_ctype_table.c.o
[47/1301] Compiling C object newlib/libc.a.p/libc_argz_envz_remove.c.o
[48/1301] Compiling C object newlib/libc.a.p/libc_argz_envz_merge.c.o
[49/1301] Compiling C object newlib/libc.a.p/libc_argz_envz_strip.c.o
[50/1301] Compiling C object newlib/libc.a.p/libc_ctype_isalnum.c.o
[51/1301] Compiling C object newlib/libc.a.p/libc_ctype_isalnum_l.c.o
[52/1301] Compiling C object newlib/libc.a.p/libc_ctype_isalpha.c.o
[53/1301] Compiling C object newlib/libc.a.p/libc_ctype_isalpha_l.c.o
[54/1301] Compiling C object newlib/libc.a.p/libc_ctype_caseconv.c.o
[55/1301] Compiling C object newlib/libc.a.p/libc_ctype_isblank.c.o
[56/1301] Compiling C object newlib/libc.a.p/libc_ctype_isascii_l.c.o
[57/1301] Compiling C object newlib/libc.a.p/libc_ctype_isascii.c.o
[58/1301] Compiling C object newlib/libc.a.p/libc_ctype_iscntrl.c.o
[59/1301] Compiling C object newlib/libc.a.p/libc_ctype_iscntrl_l.c.o
[60/1301] Compiling C object newlib/libc.a.p/libc_ctype_isdigit.c.o
[61/1301] Compiling C object newlib/libc.a.p/libc_ctype_isdigit_l.c.o
[62/1301] Compiling C object newlib/libc.a.p/libc_ctype_isblank_l.c.o
[63/1301] Compiling C object newlib/libc.a.p/libc_ctype_isgraph_l.c.o
[64/1301] Compiling C object newlib/libc.a.p/libc_ctype_isprint.c.o
[65/1301] Compiling C object newlib/libc.a.p/libc_ctype_isgraph.c.o
[66/1301] Compiling C object newlib/libc.a.p/libc_ctype_islower.c.o
[67/1301] Compiling C object newlib/libc.a.p/libc_ctype_isprint_l.c.o
[68/1301] Compiling C object newlib/libc.a.p/libc_ctype_islower_l.c.o
[69/1301] Compiling C object newlib/libc.a.p/libc_ctype_ispunct_l.c.o
[70/1301] Compiling C object newlib/libc.a.p/libc_ctype_ispunct.c.o
[71/1301] Compiling C object newlib/libc.a.p/libc_ctype_isspace.c.o
[72/1301] Compiling C object newlib/libc.a.p/libc_ctype_isspace_l.c.o
[73/1301] Compiling C object newlib/libc.a.p/libc_ctype_isupper.c.o
[74/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswalnum.c.o
[75/1301] Compiling C object newlib/libc.a.p/libc_ctype_isupper_l.c.o
[76/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswalpha.c.o
[77/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswalnum_l.c.o
[78/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswalpha_l.c.o
[79/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswblank.c.o
[80/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswdigit.c.o
[81/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswdigit_l.c.o
[82/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswcntrl.c.o
[83/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswcntrl_l.c.o
[84/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswblank_l.c.o
[85/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswctype.c.o
[86/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswctype_l.c.o
[87/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswgraph.c.o
[88/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswlower.c.o
[89/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswgraph_l.c.o
[90/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswprint.c.o
[91/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswlower_l.c.o
[92/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswpunct.c.o
[93/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswprint_l.c.o
[94/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswupper.c.o
[95/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswxdigit.c.o
[96/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswspace.c.o
[97/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswpunct_l.c.o
[98/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswxdigit_l.c.o
[99/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswupper_l.c.o
[100/1301] Compiling C object newlib/libc.a.p/libc_ctype_isxdigit.c.o
[101/1301] Compiling C object newlib/libc.a.p/libc_ctype_iswspace_l.c.o
[102/1301] Compiling C object newlib/libc.a.p/libc_ctype_isxdigit_l.c.o
[103/1301] Compiling C object newlib/libc.a.p/libc_ctype_jp2uc.c.o
[104/1301] Compiling C object newlib/libc.a.p/libc_ctype_toascii.c.o
[105/1301] Compiling C object newlib/libc.a.p/libc_ctype_tolower.c.o
[106/1301] Compiling C object newlib/libc.a.p/libc_ctype_tolower_l.c.o
[107/1301] Compiling C object newlib/libc.a.p/libc_ctype_toascii_l.c.o
[108/1301] Compiling C object newlib/libc.a.p/libc_ctype_toupper.c.o
[109/1301] Compiling C object newlib/libc.a.p/libc_ctype_toupper_l.c.o
[110/1301] Compiling C object newlib/libc.a.p/libc_ctype_towlower_l.c.o
[111/1301] Compiling C object newlib/libc.a.p/libc_ctype_wctrans_l.c.o
[112/1301] Compiling C object newlib/libc.a.p/libc_ctype_towlower.c.o
[113/1301] Compiling C object newlib/libc.a.p/libc_errno_errno.c.o
[114/1301] Compiling C object newlib/libc.a.p/libc_ctype_towctrans_l.c.o
[115/1301] Compiling C object newlib/libc.a.p/libc_ctype_towctrans.c.o
[116/1301] Compiling C object newlib/libc.a.p/libc_ctype_towupper_l.c.o
[117/1301] Compiling C object newlib/libc.a.p/libc_ctype_towupper.c.o
[118/1301] Compiling C object newlib/libc.a.p/libc_ctype_wctrans.c.o
[119/1301] Compiling C object newlib/libc.a.p/libc_ctype_wctype_l.c.o
[120/1301] Compiling C object newlib/libc.a.p/libc_ctype_wctype.c.o
[121/1301] Compiling C object newlib/libc.a.p/libc_iconv_iconv_close.c.o
[122/1301] Compiling C object newlib/libc.a.p/libc_locale_duplocale.c.o
[123/1301] Compiling C object newlib/libc.a.p/libc_locale_freelocale.c.o
[124/1301] Compiling C object newlib/libc.a.p/libc_locale_localedata.c.o
[125/1301] Compiling C object newlib/libc.a.p/libc_locale_locale_ctype_ptr.c.o
[126/1301] Compiling C object newlib/libc.a.p/libc_locale_locale_ctype_ptr_l.c.o
[127/1301] Compiling C object newlib/libc.a.p/libc_iconv_iconv_open.c.o
[128/1301] Compiling C object newlib/libc.a.p/libc_iconv_iconv.c.o
[129/1301] Compiling C object newlib/libc.a.p/libc_locale_localeconv.c.o
[130/1301] Compiling C object newlib/libc.a.p/libc_locale_getlocalename_l.c.o
[131/1301] Compiling C object newlib/libc.a.p/libc_locale_locale_mb_cur_max.c.o
[132/1301] Compiling C object newlib/libc.a.p/libc_locale_newlocale.c.o
[133/1301] Compiling C object newlib/libc.a.p/libc_locale_timedata.c.o
[134/1301] Compiling C object newlib/libc.a.p/libc_misc_unctrl.c.o
[135/1301] Compiling C object newlib/libc.a.p/libc_locale_nl_langinfo.c.o
[136/1301] Compiling C object newlib/libc.a.p/libc_locale_setlocale.c.o
[137/1301] Compiling C object newlib/libc.a.p/libc_misc_ffs.c.o
[138/1301] Compiling C object newlib/libc.a.p/libc_misc_lock.c.o
[139/1301] Compiling C object newlib/libc.a.p/libc_posix_collcmp.c.o
[140/1301] Compiling C object newlib/libc.a.p/libc_misc_init.c.o
[141/1301] Compiling C object newlib/libc.a.p/libc_locale_uselocale.c.o
[142/1301] Compiling C object newlib/libc.a.p/libc_misc_fini.c.o
[143/1301] Compiling C object newlib/libc.a.p/libc_misc_ubsan.c.o
[144/1301] Compiling C object newlib/libc.a.p/libc_posix_basename.c.o
[145/1301] Compiling C object newlib/libc.a.p/libc_locale_locale_names.c.o
[146/1301] Compiling C object newlib/libc.a.p/libc_posix_dirname.c.o
[147/1301] Compiling C object newlib/libc.a.p/libc_posix_fpathconf.c.o
[148/1301] Compiling C object newlib/libc.a.p/libc_posix_pathconf.c.o
[149/1301] Compiling C object newlib/libc.a.p/libc_search_bsearch.c.o
[150/1301] Compiling C object newlib/libc.a.p/libc_posix_regfree.c.o
[151/1301] Compiling C object newlib/libc.a.p/libc_posix_regerror.c.o
[152/1301] Compiling C object newlib/libc.a.p/libc_search_hcreate.c.o
[153/1301] Compiling C object newlib/libc.a.p/libc_search_hash_log2.c.o
[154/1301] Compiling C object newlib/libc.a.p/libc_search_hash_func.c.o
[155/1301] Compiling C object newlib/libc.a.p/libc_posix_fnmatch.c.o
[156/1301] Compiling C object newlib/libc.a.p/libc_search_hcreate_r.c.o
[157/1301] Compiling C object newlib/libc.a.p/libc_search_tdelete.c.o
[158/1301] Compiling C object newlib/libc.a.p/libc_search_tdestroy.c.o
[159/1301] Compiling C object newlib/libc.a.p/libc_search_tfind.c.o
[160/1301] Compiling C object newlib/libc.a.p/libc_search_tsearch.c.o
[161/1301] Compiling C object newlib/libc.a.p/libc_search_ndbm.c.o
[162/1301] Compiling C object newlib/libc.a.p/libc_search_hash_buf.c.o
[163/1301] Compiling C object newlib/libc.a.p/libc_search_twalk.c.o
[164/1301] Compiling C object newlib/libc.a.p/libc_signal_psignal.c.o
[165/1301] Compiling C object newlib/libc.a.p/libc_ssp_memmove_chk.c.o
[166/1301] Compiling C object newlib/libc.a.p/libc_ssp_chk_fail.c.o
[167/1301] Compiling C object newlib/libc.a.p/libc_ssp_gets_chk.c.o
[168/1301] Compiling C object newlib/libc.a.p/libc_ssp_memcpy_chk.c.o
[169/1301] Compiling C object newlib/libc.a.p/libc_signal_sig2str.c.o
[170/1301] Compiling C object newlib/libc.a.p/libc_signal_signal.c.o
[171/1301] Compiling C object newlib/libc.a.p/libc_ssp_mempcpy_chk.c.o
[172/1301] Compiling C object newlib/libc.a.p/libc_ssp_memset_chk.c.o
[173/1301] Compiling C object newlib/libc.a.p/libc_ssp_snprintf_chk.c.o
[174/1301] Compiling C object newlib/libc.a.p/libc_ssp_stpcpy_chk.c.o
[175/1301] Compiling C object newlib/libc.a.p/libc_ssp_stpncpy_chk.c.o
[176/1301] Compiling C object newlib/libc.a.p/libc_ssp_sprintf_chk.c.o
[177/1301] Compiling C object newlib/libc.a.p/libc_search_hash_bigkey.c.o
[178/1301] Compiling C object newlib/libc.a.p/libc_search_bsd_qsort_r.c.o
[179/1301] Compiling C object newlib/libc.a.p/libc_ssp_strcat_chk.c.o
[180/1301] Compiling C object newlib/libc.a.p/libc_ssp_stack_protector.c.o
[181/1301] Compiling C object newlib/libc.a.p/libc_ssp_strcpy_chk.c.o
[182/1301] Compiling C object newlib/libc.a.p/libc_ssp_strncat_chk.c.o
[183/1301] Compiling C object newlib/libc.a.p/libc_stdlib_aligned_alloc.c.o
[184/1301] Compiling C object newlib/libc.a.p/libc_ssp_vsnprintf_chk.c.o
[185/1301] Compiling C object newlib/libc.a.p/libc_stdlib_abs.c.o
[186/1301] Compiling C object newlib/libc.a.p/libc_ssp_strncpy_chk.c.o
[187/1301] Compiling C object newlib/libc.a.p/libc_stdlib_abort.c.o
[188/1301] Compiling C object newlib/libc.a.p/libc_ssp_vsprintf_chk.c.o
[189/1301] Compiling C object newlib/libc.a.p/libc_stdlib_a64l.c.o
[190/1301] Compiling C object newlib/libc.a.p/libc_search_qsort.c.o
[191/1301] Compiling C object newlib/libc.a.p/libc_search_qsort_r.c.o
[192/1301] Compiling C object newlib/libc.a.p/libc_stdlib_arc4random_uniform.c.o
[193/1301] Compiling C object newlib/libc.a.p/libc_stdlib_assert_no_arg.c.o
[194/1301] Compiling C object newlib/libc.a.p/libc_stdlib_atof.c.o
[195/1301] Compiling C object newlib/libc.a.p/libc_stdlib_assert.c.o
[196/1301] Compiling C object newlib/libc.a.p/libc_stdlib_assert_func.c.o
[197/1301] Compiling C object newlib/libc.a.p/libc_stdlib_atoff.c.o
[198/1301] Compiling C object newlib/libc.a.p/libc_stdlib_atoi.c.o
[199/1301] Compiling C object newlib/libc.a.p/libc_stdlib_atol.c.o
[200/1301] Compiling C object newlib/libc.a.p/libc_stdlib_atoll.c.o
[201/1301] Compiling C object newlib/libc.a.p/libc_stdlib_environ.c.o
[202/1301] Compiling C object newlib/libc.a.p/libc_search_hash.c.o
[203/1301] Compiling C object newlib/libc.a.p/libc_stdlib_btowc.c.o
[204/1301] Compiling C object newlib/libc.a.p/libc_stdlib_div.c.o
[205/1301] Compiling C object newlib/libc.a.p/libc_stdlib_drand48.c.o
[206/1301] Compiling C object newlib/libc.a.p/libc_stdlib_eprintf.c.o
[207/1301] Compiling C object newlib/libc.a.p/libc_stdlib__Exit.c.o
[208/1301] Compiling C object newlib/libc.a.p/libc_stdlib_getenv.c.o
[209/1301] Compiling C object newlib/libc.a.p/libc_stdlib_erand48.c.o
[210/1301] Compiling C object newlib/libc.a.p/libc_stdlib_getenv_r.c.o
[211/1301] Compiling C object newlib/libc.a.p/libc_search_hash_page.c.o
[212/1301] Compiling C object newlib/libc.a.p/libc_stdlib_imaxabs.c.o
[213/1301] Compiling C object newlib/libc.a.p/libc_stdlib_imaxdiv.c.o
[214/1301] Compiling C object newlib/libc.a.p/libc_stdlib_labs.c.o
[215/1301] Compiling C object newlib/libc.a.p/libc_stdlib_ldiv.c.o
[216/1301] Compiling C object newlib/libc.a.p/libc_stdlib_itoa.c.o
[217/1301] Compiling C object newlib/libc.a.p/libc_stdlib_jrand48.c.o
[218/1301] Compiling C object newlib/libc.a.p/libc_stdlib_l64a.c.o
[219/1301] Compiling C object newlib/libc.a.p/libc_stdlib_lcong48.c.o
[220/1301] Compiling C object newlib/libc.a.p/libc_stdlib_getsubopt.c.o
[221/1301] Compiling C object newlib/libc.a.p/libc_stdlib_llabs.c.o
[222/1301] Compiling C object newlib/libc.a.p/libc_stdlib_lldiv.c.o
[223/1301] Compiling C object newlib/libc.a.p/libc_stdlib_lrand48.c.o
[224/1301] Compiling C object newlib/libc.a.p/libc_stdlib_arc4random.c.o
[225/1301] Compiling C object newlib/libc.a.p/libc_stdlib_mblen.c.o
[226/1301] Compiling C object newlib/libc.a.p/libc_stdlib_mbrlen.c.o
[227/1301] Compiling C object newlib/libc.a.p/libc_stdlib_mbsinit.c.o
[228/1301] Compiling C object newlib/libc.a.p/libc_stdlib_mbsrtowcs.c.o
[229/1301] Compiling C object newlib/libc.a.p/libc_stdlib_mbrtowc.c.o
[230/1301] Compiling C object newlib/libc.a.p/libc_stdlib_mbsnrtowcs.c.o
[231/1301] Compiling C object newlib/libc.a.p/libc_stdlib_mstats.c.o
[232/1301] Compiling C object newlib/libc.a.p/libc_stdlib_mbstowcs.c.o
[233/1301] Compiling C object newlib/libc.a.p/libc_stdlib_mbtowc.c.o
[234/1301] Compiling C object newlib/libc.a.p/libc_stdlib_mrand48.c.o
[235/1301] Compiling C object newlib/libc.a.p/libc_stdlib_mbtowc_r.c.o
[236/1301] Compiling C object newlib/libc.a.p/libc_stdlib_putenv.c.o
[237/1301] Compiling C object newlib/libc.a.p/libc_stdlib_rand.c.o
[238/1301] Compiling C object newlib/libc.a.p/libc_stdlib_nrand48.c.o
[239/1301] Compiling C object newlib/libc.a.p/libc_stdlib_random.c.o
[240/1301] Compiling C object newlib/libc.a.p/libc_stdlib_rand48.c.o
[241/1301] Compiling C object newlib/libc.a.p/libc_stdlib_rand_r.c.o
[242/1301] Compiling C object newlib/libc.a.p/libc_stdlib_sb_charsets.c.o
[243/1301] Compiling C object newlib/libc.a.p/libc_stdlib_reallocarray.c.o
[244/1301] Compiling C object newlib/libc.a.p/libc_stdlib_reallocf.c.o
[245/1301] Compiling C object newlib/libc.a.p/libc_stdlib_seed48.c.o
[246/1301] Compiling C object newlib/libc.a.p/libc_stdlib_rpmatch.c.o
[247/1301] Compiling C object newlib/libc.a.p/libc_stdlib_srand.c.o
[248/1301] Compiling C object newlib/libc.a.p/libc_stdlib_srandom.c.o
[249/1301] Compiling C object newlib/libc.a.p/libc_stdlib_srand48.c.o
[250/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wcsrtombs.c.o
[251/1301] Compiling C object newlib/libc.a.p/libc_stdlib_system.c.o
[252/1301] Compiling C object newlib/libc.a.p/libc_stdlib_setenv.c.o
[253/1301] Compiling C object newlib/libc.a.p/libc_stdlib_utoa.c.o
[254/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wcrtomb.c.o
[255/1301] Compiling C object newlib/libc.a.p/libc_stdlib_getopt.c.o
[256/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wcsnrtombs.c.o
[257/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wcstombs.c.o
[258/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wcstod.c.o
[259/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wcstoimax.c.o
[260/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wctomb.c.o
[261/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wctob.c.o
[262/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wcstoll.c.o
[263/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wcstol.c.o
[264/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wctomb_r.c.o
[265/1301] Compiling C object newlib/libc.a.p/libc_stdlib_set_constraint_handler_s.c.o
[266/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wcstoul.c.o
[267/1301] Compiling C object newlib/libc.a.p/libc_stdlib_pico-atexit.c.o
[268/1301] Compiling C object newlib/libc.a.p/libc_stdlib_pico-exit.c.o
[269/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wcstoull.c.o
[270/1301] Compiling C object newlib/libc.a.p/libc_stdlib_wcstoumax.c.o
[271/1301] Compiling C object newlib/libc.a.p/libc_stdlib_pico-cxa-atexit.c.o
[272/1301] Compiling C object newlib/libc.a.p/libc_stdlib_pico-onexit.c.o
[273/1301] Compiling C object newlib/libc.a.p/libc_string_bzero.c.o
[274/1301] Compiling C object newlib/libc.a.p/libc_string_ffsl.c.o
[275/1301] Compiling C object newlib/libc.a.p/libc_string_ffsll.c.o
[276/1301] Compiling C object newlib/libc.a.p/libc_string_explicit_bzero.c.o
[277/1301] Compiling C object newlib/libc.a.p/libc_string_fls.c.o
[278/1301] Compiling C object newlib/libc.a.p/libc_string_bcmp.c.o
[279/1301] Compiling C object newlib/libc.a.p/libc_string_bcopy.c.o
[280/1301] Compiling C object newlib/libc.a.p/libc_string_index.c.o
[281/1301] Compiling C object newlib/libc.a.p/libc_string_flsl.c.o
[282/1301] Compiling C object newlib/libc.a.p/libc_string_flsll.c.o
[283/1301] Compiling C object newlib/libc.a.p/libc_string_gnu_basename.c.o
[284/1301] Compiling C object newlib/libc.a.p/libc_string_memset_explicit.c.o
[285/1301] Compiling C object newlib/libc.a.p/libc_string_rindex.c.o
[286/1301] Compiling C object newlib/libc.a.p/libc_string_memccpy.c.o
[287/1301] Compiling C object newlib/libc.a.p/libc_string_rawmemchr.c.o
[288/1301] Compiling C object newlib/libc.a.p/libc_string_strcasecmp.c.o
[289/1301] Compiling C object newlib/libc.a.p/libc_string_strcasecmp_l.c.o
[290/1301] Compiling C object newlib/libc.a.p/libc_string_strcat.c.o
[291/1301] Compiling C object newlib/libc.a.p/libc_string_mempcpy.c.o
[292/1301] Compiling C object newlib/libc.a.p/libc_string_memrchr.c.o
[293/1301] Compiling C object newlib/libc.a.p/libc_string_stpcpy.c.o
[294/1301] Compiling C object newlib/libc.a.p/libc_string_strchrnul.c.o
[295/1301] Compiling C object newlib/libc.a.p/libc_string_stpncpy.c.o
[296/1301] Compiling C object newlib/libc.a.p/libc_string_strcoll.c.o
[297/1301] Compiling C object newlib/libc.a.p/libc_string_strcoll_l.c.o
[298/1301] Compiling C object newlib/libc.a.p/libc_string_strcpy.c.o
[299/1301] Compiling C object newlib/libc.a.p/libc_string_strcspn.c.o
[300/1301] Compiling C object newlib/libc.a.p/libc_string_strlcpy.c.o
[301/1301] Compiling C object newlib/libc.a.p/libc_string_strerror_r.c.o
[302/1301] Compiling C object newlib/libc.a.p/libc_string_strdup.c.o
[303/1301] Compiling C object newlib/libc.a.p/libc_string_strlcat.c.o
[304/1301] Compiling C object newlib/libc.a.p/libc_string_strlwr.c.o
[305/1301] Compiling C object newlib/libc.a.p/libc_string_strncasecmp.c.o
[306/1301] Compiling C object newlib/libc.a.p/libc_string_strncasecmp_l.c.o
[307/1301] Compiling C object newlib/libc.a.p/libc_string_strerror.c.o
[308/1301] Compiling C object newlib/libc.a.p/libc_string_memmem.c.o
[309/1301] Compiling C object newlib/libc.a.p/libc_string_strncmp.c.o
[310/1301] Compiling C object newlib/libc.a.p/libc_string_strncat.c.o
[311/1301] Compiling C object newlib/libc.a.p/libc_string_strnlen.c.o
[312/1301] Compiling C object newlib/libc.a.p/libc_string_strncpy.c.o
[313/1301] Compiling C object newlib/libc.a.p/libc_string_strndup.c.o
[314/1301] Compiling C object newlib/libc.a.p/libc_string_strrchr.c.o
[315/1301] Compiling C object newlib/libc.a.p/libc_string_strnstr.c.o
[316/1301] Compiling C object newlib/libc.a.p/libc_string_strpbrk.c.o
[317/1301] Compiling C object newlib/libc.a.p/libc_string_strsep.c.o
[318/1301] Compiling C object newlib/libc.a.p/libc_string_strspn.c.o
[319/1301] Compiling C object newlib/libc.a.p/libc_string_strsignal.c.o
[320/1301] Compiling C object newlib/libc.a.p/libc_string_strtok.c.o
[321/1301] Compiling C object newlib/libc.a.p/libc_string_strupr.c.o
[322/1301] Compiling C object newlib/libc.a.p/libc_string_strcasestr.c.o
[323/1301] Compiling C object newlib/libc.a.p/libc_string_strtok_r.c.o
[324/1301] Compiling C object newlib/libc.a.p/libc_string_strxfrm.c.o
[325/1301] Compiling C object newlib/libc.a.p/libc_string_strxfrm_l.c.o
[326/1301] Compiling C object newlib/libc.a.p/libc_string_wcpcpy.c.o
[327/1301] Compiling C object newlib/libc.a.p/libc_string_timingsafe_memcmp.c.o
[328/1301] Compiling C object newlib/libc.a.p/libc_string_swab.c.o
[329/1301] Compiling C object newlib/libc.a.p/libc_string_timingsafe_bcmp.c.o
[330/1301] Compiling C object newlib/libc.a.p/libc_string_strverscmp.c.o
[331/1301] Compiling C object newlib/libc.a.p/libc_string_wcscasecmp.c.o
[332/1301] Compiling C object newlib/libc.a.p/libc_string_wcscasecmp_l.c.o
[333/1301] Compiling C object newlib/libc.a.p/libc_string_wcpncpy.c.o
[334/1301] Compiling C object newlib/libc.a.p/libc_string_wcschr.c.o
[335/1301] Compiling C object newlib/libc.a.p/libc_string_wcscmp.c.o
[336/1301] Compiling C object newlib/libc.a.p/libc_string_wcscat.c.o
[337/1301] Compiling C object newlib/libc.a.p/libc_string_wcscoll.c.o
[338/1301] Compiling C object newlib/libc.a.p/libc_string_wcscpy.c.o
[339/1301] Compiling C object newlib/libc.a.p/libc_string_wcscoll_l.c.o
[340/1301] Compiling C object newlib/libc.a.p/libc_string_wcscspn.c.o
[341/1301] Compiling C object newlib/libc.a.p/libc_string_wcsdup.c.o
[342/1301] Compiling C object newlib/libc.a.p/libc_string_wcslcat.c.o
[343/1301] Compiling C object newlib/libc.a.p/libc_string_wcslen.c.o
[344/1301] Compiling C object newlib/libc.a.p/libc_string_wcsncasecmp.c.o
[345/1301] Compiling C object newlib/libc.a.p/libc_string_wcslcpy.c.o
[346/1301] Compiling C object newlib/libc.a.p/libc_string_wcsncasecmp_l.c.o
[347/1301] Compiling C object newlib/libc.a.p/libc_string_wcsncat.c.o
[348/1301] Compiling C object newlib/libc.a.p/libc_string_wcsnlen.c.o
[349/1301] Compiling C object newlib/libc.a.p/libc_string_wcsncmp.c.o
[350/1301] Compiling C object newlib/libc.a.p/libc_string_wcsncpy.c.o
[351/1301] Compiling C object newlib/libc.a.p/libc_string_strstr.c.o
[352/1301] Compiling C object newlib/libc.a.p/libc_string_wcspbrk.c.o
[353/1301] Compiling C object newlib/libc.a.p/libc_string_wcsspn.c.o
[354/1301] Compiling C object newlib/libc.a.p/libc_string_wcsstr.c.o
[355/1301] Compiling C object newlib/libc.a.p/libc_string_wcsrchr.c.o
[356/1301] Compiling C object newlib/libc.a.p/libc_string_wcsxfrm.c.o
[357/1301] Compiling C object newlib/libc.a.p/libc_string_wcsxfrm_l.c.o
[358/1301] Compiling C object newlib/libc.a.p/libc_string_wcstok.c.o
[359/1301] Compiling C object newlib/libc.a.p/libc_string_wcswidth.c.o
[360/1301] Compiling C object newlib/libc.a.p/libc_string_wmemcpy.c.o
[361/1301] Compiling C object newlib/libc.a.p/libc_string_wmemchr.c.o
[362/1301] Compiling C object newlib/libc.a.p/libc_string_wmemmove.c.o
[363/1301] Compiling C object newlib/libc.a.p/libc_string_wcwidth.c.o
[364/1301] Compiling C object newlib/libc.a.p/libc_string_wmemcmp.c.o
[365/1301] Compiling C object newlib/libc.a.p/libc_string_wmempcpy.c.o
[366/1301] Compiling C object newlib/libc.a.p/libc_string_wmemset.c.o
[367/1301] Compiling C object newlib/libc.a.p/libc_string_memcpy_s.c.o
[368/1301] Compiling C object newlib/libc.a.p/libc_posix_regcomp.c.o
[369/1301] Compiling C object newlib/libc.a.p/libc_string_xpg_strerror_r.c.o
[370/1301] Compiling C object newlib/libc.a.p/libc_string_memmove_s.c.o
[371/1301] Compiling C object newlib/libc.a.p/libc_posix_regexec.c.o
[372/1301] Compiling C object newlib/libc.a.p/libc_string_memset_s.c.o
[373/1301] Compiling C object newlib/libc.a.p/libc_string_strcat_s.c.o
[374/1301] Compiling C object newlib/libc.a.p/libc_string_strerrorlen_s.c.o
[375/1301] Compiling C object newlib/libc.a.p/libc_time_asctime.c.o
[376/1301] Compiling C object newlib/libc.a.p/libc_string_strcpy_s.c.o
[377/1301] Compiling C object newlib/libc.a.p/libc_string_strnlen_s.c.o
[378/1301] Compiling C object newlib/libc.a.p/libc_string_strerror_s.c.o
[379/1301] Compiling C object newlib/libc.a.p/libc_time_asctime_r.c.o
[380/1301] Compiling C object newlib/libc.a.p/libc_time_difftime.c.o
[381/1301] Compiling C object newlib/libc.a.p/libc_time_clock.c.o
[382/1301] Compiling C object newlib/libc.a.p/libc_time_ctime.c.o
[383/1301] Compiling C object newlib/libc.a.p/libc_time_gettzinfo.c.o
[384/1301] Compiling C object newlib/libc.a.p/libc_string_strncpy_s.c.o
[385/1301] Compiling C object newlib/libc.a.p/libc_time_ctime_r.c.o
[386/1301] Compiling C object newlib/libc.a.p/libc_string_strncat_s.c.o
[387/1301] Compiling C object newlib/libc.a.p/libc_time_lcltime_buf.c.o
[388/1301] Compiling C object newlib/libc.a.p/libc_time_gmtime.c.o
[389/1301] Compiling C object newlib/libc.a.p/libc_time_month_lengths.c.o
[390/1301] Compiling C object newlib/libc.a.p/libc_time_lcltime.c.o
[391/1301] Compiling C object newlib/libc.a.p/libc_time_tzvars.c.o
[392/1301] Compiling C object newlib/libc.a.p/libc_time_gmtime_r.c.o
[393/1301] Compiling C object newlib/libc.a.p/libc_time_time.c.o
[394/1301] Compiling C object newlib/libc.a.p/libc_time_lcltime_r.c.o
[395/1301] Compiling C object newlib/libc.a.p/libc_xdr_xdr_float.c.o
[396/1301] Compiling C object newlib/libc.a.p/libc_xdr_xdr_array.c.o
[397/1301] Compiling C object newlib/libc.a.p/libc_xdr_xdr_private.c.o
[398/1301] Compiling C object newlib/libc.a.p/libc_time_tzcalc_limits.c.o
[399/1301] Compiling C object newlib/libc.a.p/libc_xdr_xdr_reference.c.o
[400/1301] Compiling C object newlib/libc.a.p/libc_time_tzset.c.o
[401/1301] Compiling C object newlib/libc.a.p/libc_xdr_xdr_sizeof.c.o
[402/1301] Compiling C object newlib/libc.a.p/libc_uchar_c32rtomb.c.o
[403/1301] Compiling C object newlib/libc.a.p/libc_xdr_xdr_mem.c.o
[404/1301] Compiling C object newlib/libc.a.p/libc_xdr_xdr_stdio.c.o
[405/1301] Compiling C object newlib/libc.a.p/libc_uchar_c16rtomb.c.o
[406/1301] Compiling C object newlib/libc.a.p/libc_uchar_mbrtoc8.c.o
[407/1301] Compiling C object newlib/libc.a.p/libc_uchar_mbrtoc16.c.o
[408/1301] Compiling C object newlib/libc.a.p/libc_uchar_c8rtomb.c.o
[409/1301] Compiling C object newlib/libc.a.p/libc_uchar_mbrtoc32.c.o
[410/1301] Compiling C object newlib/libc.a.p/libc_time_mktime.c.o
[411/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_atomic_load.c.o
[412/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_asnprintf.c.o
[413/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_clearerr.c.o
[414/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_atold_engine.c.o
[415/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ecvt.c.o
[416/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ecvtf.c.o
[417/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_asprintf.c.o
[418/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ecvtf_r.c.o
[419/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_dtox_engine.c.o
[420/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ecvtl.c.o
[421/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fclose.c.o
[422/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ecvtl_r.c.o
[423/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_bufio.c.o
[424/1301] Compiling C object newlib/libc.a.p/libc_xdr_xdr.c.o
[425/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fcvt.c.o
[426/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ecvt_r.c.o
[427/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fcvtl.c.o
[428/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fcvtf.c.o
[429/1301] Compiling C object newlib/libc.a.p/libc_xdr_xdr_rec.c.o
[430/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fcvtf_r.c.o
[431/1301] Compiling C object newlib/libc.a.p/libc_time_strptime.c.o
[432/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fcvtl_r.c.o
[433/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fdevopen.c.o
[434/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_feof.c.o
[435/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fcvt_r.c.o
[436/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ferror.c.o
[437/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fflush.c.o
[438/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fgetc.c.o
[439/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fgetpos.c.o
[440/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fgets.c.o
[441/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fgetwc.c.o
[442/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fileno.c.o
[443/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_filestrget.c.o
[444/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fgetws.c.o
[445/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_filestrput.c.o
[446/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_filestrputalloc.c.o
[447/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_flockfile.c.o
[448/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_filewstrget.c.o
[449/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fprintf.c.o
[450/1301] Compiling C object newlib/libc.a.p/libc_time_strftime.c.o
[451/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fputc.c.o
[452/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fputs.c.o
[453/1301] Compiling C object newlib/libc.a.p/libc_time_wcsftime.c.o
[454/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fputwc.c.o
[455/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fputws.c.o
[456/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fscanf.c.o
[457/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fread.c.o
[458/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fseek.c.o
[459/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fmemopen.c.o
[460/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fsetpos.c.o
[461/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ftell.c.o
[462/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fseeko.c.o
[463/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ftrylockfile.c.o
[464/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_funlockfile.c.o
[465/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_funopen.c.o
[466/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ftello.c.o
[467/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fwide.c.o
[468/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fwprintf.c.o
[469/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_gcvt.c.o
[470/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fwscanf.c.o
[471/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_gcvtf.c.o
[472/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_gcvtl.c.o
[473/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fwrite.c.o
[474/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ftox_engine.c.o
[475/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_getchar.c.o
[476/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_getline.c.o
[477/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_getdelim.c.o
[478/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_getwchar.c.o
[479/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_gets.c.o
[480/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_matchcaseprefix.c.o
[481/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_perror.c.o
[482/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_putchar.c.o
[483/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_putwchar.c.o
[484/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ldtoa_engine.c.o
[485/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_printf.c.o
[486/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_rewind.c.o
[487/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_puts.c.o
[488/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_remove.c.o
[489/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ldtox_engine.c.o
[490/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_scanf.c.o
[491/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_setlinebuf.c.o
[492/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_setvbuf.c.o
[493/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_setbuffer.c.o
[494/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_setbuf.c.o
[495/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_mktemp.c.o
[496/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_sflags.c.o
[497/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_sprintf.c.o
[498/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_snprintf.c.o
[499/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_sprintfd.c.o
[500/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_sscanf.c.o
[501/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strfromd.c.o
[502/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_snprintff.c.o
[503/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_sprintff.c.o
[504/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_snprintfd.c.o
[505/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtod_l.c.o
[506/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtof_l.c.o
[507/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strfromf.c.o
[508/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strfroml.c.o
[509/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtol_l.c.o
[510/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtold_l.c.o
[511/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtoll_l.c.o
[512/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtoul_l.c.o
[513/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtoimax.c.o
[514/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtol.c.o
[515/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtoull_l.c.o
[516/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtoull.c.o
[517/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtoll.c.o
[518/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtoul.c.o
[519/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_swprintf.c.o
[520/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_swscanf.c.o
[521/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtoumax.c.o
[522/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_tmpnam.c.o
[523/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_tmpfile.c.o
[524/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ungetc.c.o
[525/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ungetwc.c.o
[526/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vasprintf.c.o
[527/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vasnprintf.c.o
[528/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtof.c.o
[529/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtod.c.o
[530/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vprintf.c.o
[531/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_strtold.c.o
[532/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vscanf.c.o
[533/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vsnprintf.c.o
[534/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vsprintf.c.o
[535/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vswprintf.c.o
[536/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vsscanf.c.o
[537/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vswscanf.c.o
[538/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vfmprintf.c.o
[539/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vfmscanf.c.o
[540/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vfiscanf.c.o
[541/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vwscanf.c.o
[542/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vwprintf.c.o
[543/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_wprintf.c.o
[544/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vflscanf.c.o
[545/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_wscanf.c.o
[546/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_sprintf_s.c.o
[547/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vsnprintf_s.c.o
[548/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ryu_divpow2.c.o
[549/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ryu_log10.c.o
[550/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_atod_ryu.c.o
[551/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_atof_ryu.c.o
[552/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vflprintf.c.o
[553/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vfiprintf.c.o
[554/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ryu_log2pow5.c.o
[555/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ryu_pow5bits.c.o
[556/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ryu_umul128.c.o
[557/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_exchange.c.o
[558/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_compare_exchange.c.o
[559/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ryu_table.c.o
[560/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fopen.c.o
[561/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_dtoa_ryu.c.o
[562/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_fdopen.c.o
[563/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_freopen.c.o
[564/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_posixiob_stdin.c.o
[565/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vffscanf.c.o
[566/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_ftoa_ryu.c.o
[567/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_posixiob_stdout.c.o
[568/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_posixiob_stderr.c.o
[569/1301] Compiling C object newlib/libc.a.p/libm_math_k_cos.c.o
[570/1301] Compiling C object newlib/libc.a.p/libm_math_k_sin.c.o
[571/1301] Compiling C object newlib/libc.a.p/libm_math_kf_cos.c.o
[572/1301] Compiling C object newlib/libc.a.p/libm_math_kf_sin.c.o
[573/1301] Compiling C object newlib/libc.a.p/libm_math_k_tan.c.o
[574/1301] Compiling C object newlib/libc.a.p/libm_math_kf_tan.c.o
[575/1301] Compiling C object newlib/libc.a.p/libm_machine_x86_fenv.c.o
[576/1301] Compiling C object newlib/libc.a.p/libm_math_s_acos.c.o
[577/1301] Compiling C object newlib/libc.a.p/libm_math_s_acosh.c.o
[578/1301] Compiling C object newlib/libc.a.p/libm_math_s_asinh.c.o
[579/1301] Compiling C object newlib/libc.a.p/libm_math_s_asin.c.o
[580/1301] Compiling C object newlib/libc.a.p/libm_math_s_atan.c.o
[581/1301] Compiling C object newlib/libc.a.p/libm_math_s_atanh.c.o
[582/1301] Compiling C object newlib/libc.a.p/libm_math_s_atan2.c.o
[583/1301] Compiling C object newlib/libc.a.p/libm_math_s_cos.c.o
[584/1301] Compiling C object newlib/libc.a.p/libm_math_s_ceil.c.o
[585/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vfwscanf.c.o
[586/1301] Compiling C object newlib/libc.a.p/libm_math_s_drem.c.o
[587/1301] Compiling C object newlib/libc.a.p/libm_math_s_cosh.c.o
[588/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vfscanf.c.o
[589/1301] Compiling C object newlib/libc.a.p/libm_math_s_exp2.c.o
[590/1301] Compiling C object newlib/libc.a.p/libm_math_k_rem_pio2.c.o
[591/1301] Compiling C object newlib/libc.a.p/libm_math_s_fabs.c.o
[592/1301] Compiling C object newlib/libc.a.p/libm_math_s_exp.c.o
[593/1301] Compiling C object newlib/libc.a.p/libm_math_s_frexp.c.o
[594/1301] Compiling C object newlib/libc.a.p/libm_math_kf_rem_pio2.c.o
[595/1301] Compiling C object newlib/libc.a.p/libm_math_s_floor.c.o
[596/1301] Compiling C object newlib/libc.a.p/libm_math_s_erf.c.o
[597/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vffprintf.c.o
[598/1301] Compiling C object newlib/libc.a.p/libm_math_s_lgamma.c.o
[599/1301] Compiling C object newlib/libc.a.p/libm_math_s_hypot.c.o
[600/1301] Compiling C object newlib/libc.a.p/libm_math_s_log10.c.o
[601/1301] Compiling C object newlib/libc.a.p/libm_math_s_log.c.o
[602/1301] Compiling C object newlib/libc.a.p/libm_math_s_scalb.c.o
[603/1301] Compiling C object newlib/libc.a.p/libm_math_s_signif.c.o
[604/1301] Compiling C object newlib/libc.a.p/libm_math_s_rem_pio2.c.o
[605/1301] Compiling C object newlib/libc.a.p/libm_math_s_j0.c.o
[606/1301] Compiling C object newlib/libc.a.p/libm_math_s_fmod.c.o
[607/1301] Compiling C object newlib/libc.a.p/libm_math_s_j1.c.o
[608/1301] Compiling C object newlib/libc.a.p/libm_math_s_remainder.c.o
[609/1301] Compiling C object newlib/libc.a.p/libm_math_s_sincos.c.o
[610/1301] Compiling C object newlib/libc.a.p/libm_math_s_sin.c.o
[611/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vfprintf.c.o
[612/1301] Compiling C object newlib/libc.a.p/libm_math_s_sinh.c.o
[613/1301] Compiling C object newlib/libc.a.p/libm_math_s_jn.c.o
[614/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vfwprintf.c.o
[615/1301] Compiling C object newlib/libc.a.p/libm_math_s_tgamma.c.o
[616/1301] Compiling C object newlib/libc.a.p/libm_math_s_tan.c.o
[617/1301] Compiling C object newlib/libc.a.p/libm_math_sf_acosh.c.o
[618/1301] Compiling C object newlib/libc.a.p/libm_math_s_tanh.c.o
[619/1301] Compiling C object newlib/libc.a.p/libm_math_sf_asinh.c.o
[620/1301] Compiling C object newlib/libc.a.p/libm_math_sf_asin.c.o
[621/1301] Compiling C object newlib/libc.a.p/libm_math_sf_acos.c.o
[622/1301] Compiling C object newlib/libc.a.p/libm_math_sf_atan.c.o
[623/1301] Compiling C object newlib/libc.a.p/libm_math_sf_atanh.c.o
[624/1301] Compiling C object newlib/libc.a.p/libm_math_sf_atan2.c.o
[625/1301] Compiling C object newlib/libc.a.p/libm_math_sf_cos.c.o
[626/1301] Compiling C object newlib/libc.a.p/libm_math_sf_cosh.c.o
[627/1301] Compiling C object newlib/libc.a.p/libm_math_sf_ceil.c.o
[628/1301] Compiling C object newlib/libc.a.p/libm_math_sf_exp2.c.o
[629/1301] Compiling C object newlib/libc.a.p/libm_math_sf_drem.c.o
[630/1301] Compiling C object newlib/libc.a.p/libm_math_sf_fabs.c.o
[631/1301] Compiling C object newlib/libc.a.p/libm_math_s_sqrt.c.o
[632/1301] Compiling C object newlib/libc.a.p/libm_math_s_pow.c.o
[633/1301] Compiling C object newlib/libc.a.p/libm_math_sf_exp.c.o
[634/1301] Compiling C object newlib/libc.a.p/libm_math_sf_floor.c.o
[635/1301] Compiling C object newlib/libc.a.p/libm_math_sf_frexp.c.o
[636/1301] Compiling C object newlib/libc.a.p/libm_math_sf_lgamma.c.o
[637/1301] Compiling C object newlib/libc.a.p/libm_math_sf_log2.c.o
[638/1301] Compiling C object newlib/libc.a.p/libm_math_sf_log10.c.o
[639/1301] Compiling C object newlib/libc.a.p/libm_math_sf_erf.c.o
[640/1301] Compiling C object newlib/libc.a.p/libm_math_sf_fmod.c.o
[641/1301] Compiling C object newlib/libc.a.p/libm_math_sf_hypot.c.o
[642/1301] Compiling C object newlib/libc.a.p/libm_math_sf_log.c.o
[643/1301] Compiling C object newlib/libc.a.p/libm_math_sf_signif.c.o
[644/1301] Compiling C object newlib/libc.a.p/libm_math_sf_remainder.c.o
[645/1301] Compiling C object newlib/libc.a.p/libm_math_sf_scalb.c.o
[646/1301] Compiling C object newlib/libc.a.p/libm_math_sf_j1.c.o
[647/1301] Compiling C object newlib/libc.a.p/libm_math_sf_rem_pio2.c.o
[648/1301] Compiling C object newlib/libc.a.p/libm_math_sf_sincos.c.o
[649/1301] Compiling C object newlib/libc.a.p/libm_math_sf_j0.c.o
[650/1301] Compiling C object newlib/libc.a.p/libm_math_sf_sin.c.o
[651/1301] Compiling C object newlib/libc.a.p/libm_math_sf_jn.c.o
[652/1301] Compiling C object newlib/libc.a.p/libc_tinystdio_vfprintf_s.c.o
[653/1301] Compiling C object newlib/libc.a.p/libm_math_sf_tan.c.o
[654/1301] Compiling C object newlib/libc.a.p/libm_math_sf_tanh.c.o
[655/1301] Compiling C object newlib/libc.a.p/libm_math_sf_tgamma.c.o
[656/1301] Compiling C object newlib/libc.a.p/libm_math_sf_sinh.c.o
[657/1301] Compiling C object newlib/libc.a.p/libm_common_signgam.c.o
[658/1301] Compiling C object newlib/libc.a.p/libm_math_sl_hypot.c.o
[659/1301] Compiling C object newlib/libc.a.p/libm_math_sf_sqrt.c.o
[660/1301] Compiling C object newlib/libc.a.p/libm_math_sf_pow.c.o
[661/1301] Compiling C object newlib/libc.a.p/libm_common_s_finite.c.o
[662/1301] Compiling C object newlib/libc.a.p/libm_common_s_copysign.c.o
[663/1301] Compiling C object newlib/libc.a.p/libm_common_s_cbrt.c.o
[664/1301] Compiling C object newlib/libc.a.p/libm_common_s_exp10.c.o
[665/1301] Compiling C object newlib/libc.a.p/libm_common_s_scalbn.c.o
[666/1301] Compiling C object newlib/libc.a.p/libm_common_s_infinity.c.o
[667/1301] Compiling C object newlib/libc.a.p/libm_common_s_modf.c.o
[668/1301] Compiling C object newlib/libc.a.p/libm_common_s_ilogb.c.o
[669/1301] Compiling C object newlib/libc.a.p/libm_common_s_iseqsig.c.o
[670/1301] Compiling C object newlib/libc.a.p/libm_common_s_isinf.c.o
[671/1301] Compiling C object newlib/libc.a.p/libm_common_s_isinfd.c.o
[672/1301] Compiling C object newlib/libc.a.p/libm_common_s_isnand.c.o
[673/1301] Compiling C object newlib/libc.a.p/libm_common_s_isnan.c.o
[674/1301] Compiling C object newlib/libc.a.p/libm_common_s_issignaling.c.o
[675/1301] Compiling C object newlib/libc.a.p/libm_common_s_expm1.c.o
[676/1301] Compiling C object newlib/libc.a.p/libm_common_s_nan.c.o
[677/1301] Compiling C object newlib/libc.a.p/libm_common_s_log2.c.o
[678/1301] Compiling C object newlib/libc.a.p/libm_common_s_pow10.c.o
[679/1301] Compiling C object newlib/libc.a.p/libm_math_sr_lgamma.c.o
[680/1301] Compiling C object newlib/libc.a.p/libm_math_srf_lgamma.c.o
[681/1301] Compiling C object newlib/libc.a.p/libm_common_s_log1p.c.o
[682/1301] Compiling C object newlib/libc.a.p/libm_common_s_fdim.c.o
[683/1301] Compiling C object newlib/libc.a.p/libm_common_s_fmax.c.o
[684/1301] Compiling C object newlib/libc.a.p/libm_common_s_logb.c.o
[685/1301] Compiling C object newlib/libc.a.p/libm_common_s_rint.c.o
[686/1301] Compiling C object newlib/libc.a.p/libm_common_s_fmin.c.o
[687/1301] Compiling C object newlib/libc.a.p/libm_common_s_nextafter.c.o
[688/1301] Compiling C object newlib/libc.a.p/libm_common_s_fpclassify.c.o
[689/1301] Compiling C object newlib/libc.a.p/libm_common_s_getpayload.c.o
[690/1301] Compiling C object newlib/libc.a.p/libm_common_s_nearbyint.c.o
[691/1301] Compiling C object newlib/libc.a.p/libm_common_s_lrint.c.o
[692/1301] Compiling C object newlib/libc.a.p/libm_common_s_fma.c.o
[693/1301] Compiling C object newlib/libc.a.p/libm_common_exp_data.c.o
[694/1301] Compiling C object newlib/libc.a.p/libm_common_s_llround.c.o
[695/1301] Compiling C object newlib/libc.a.p/libm_common_s_lround.c.o
[696/1301] Compiling C object newlib/libc.a.p/libm_common_s_llrint.c.o
[697/1301] Compiling C object newlib/libc.a.p/libm_common_s_signbit.c.o
[698/1301] Compiling C object newlib/libc.a.p/libm_common_s_round.c.o
[699/1301] Compiling C object newlib/libc.a.p/libm_common_math_err_with_errno.c.o
[700/1301] Compiling C object newlib/libc.a.p/libm_common_math_denorm.c.o
[701/1301] Compiling C object newlib/libc.a.p/libm_common_s_trunc.c.o
[702/1301] Compiling C object newlib/libc.a.p/libm_common_math_denormf.c.o
[703/1301] Compiling C object newlib/libc.a.p/libm_common_s_scalbln.c.o
[704/1301] Compiling C object newlib/libc.a.p/libm_common_math_denorml.c.o
[705/1301] Compiling C object newlib/libc.a.p/libm_common_math_err_may_uflow.c.o
[706/1301] Compiling C object newlib/libc.a.p/libm_common_math_err_oflow.c.o
[707/1301] Compiling C object newlib/libc.a.p/libm_common_math_err_check_uflow.c.o
[708/1301] Compiling C object newlib/libc.a.p/libm_common_math_err_uflow.c.o
[709/1301] Compiling C object newlib/libc.a.p/libm_common_math_err_divzero.c.o
[710/1301] Compiling C object newlib/libc.a.p/libm_common_math_err_invalid.c.o
[711/1301] Compiling C object newlib/libc.a.p/libm_common_log_data.c.o
[712/1301] Compiling C object newlib/libc.a.p/libm_common_log2_data.c.o
[713/1301] Compiling C object newlib/libc.a.p/libm_common_pow_log_data.c.o
[714/1301] Compiling C object newlib/libc.a.p/libm_common_math_err_check_oflow.c.o
[715/1301] Compiling C object newlib/libc.a.p/libm_common_math_inexact.c.o
[716/1301] Compiling C object newlib/libc.a.p/libm_common_sf_finite.c.o
[717/1301] Compiling C object newlib/libc.a.p/libm_common_math_inexactf.c.o
[718/1301] Compiling C object newlib/libc.a.p/libm_common_sf_copysign.c.o
[719/1301] Compiling C object newlib/libc.a.p/libm_common_sf_modf.c.o
[720/1301] Compiling C object newlib/libc.a.p/libm_common_sf_exp10.c.o
[721/1301] Compiling C object newlib/libc.a.p/libm_common_sf_getpayload.c.o
[722/1301] Compiling C object newlib/libc.a.p/libm_common_s_remquo.c.o
[723/1301] Compiling C object newlib/libc.a.p/libm_common_sf_scalbn.c.o
[724/1301] Compiling C object newlib/libc.a.p/libm_common_sf_cbrt.c.o
[725/1301] Compiling C object newlib/libc.a.p/libm_common_sf_isinf.c.o
[726/1301] Compiling C object newlib/libc.a.p/libm_common_sf_isnan.c.o
[727/1301] Compiling C object newlib/libc.a.p/libm_common_sf_ilogb.c.o
[728/1301] Compiling C object newlib/libc.a.p/libm_common_sf_isinff.c.o
[729/1301] Compiling C object newlib/libc.a.p/libm_common_sf_iseqsig.c.o
[730/1301] Compiling C object newlib/libc.a.p/libm_common_sf_isnanf.c.o
[731/1301] Compiling C object newlib/libc.a.p/libm_common_sf_infinity.c.o
[732/1301] Compiling C object newlib/libc.a.p/libm_common_sf_issignaling.c.o
[733/1301] Compiling C object newlib/libc.a.p/libm_common_sf_expm1.c.o
[734/1301] Compiling C object newlib/libc.a.p/libm_common_sf_nan.c.o
[735/1301] Compiling C object newlib/libc.a.p/libm_common_sf_pow10.c.o
[736/1301] Compiling C object newlib/libc.a.p/libm_common_sf_fmax.c.o
[737/1301] Compiling C object newlib/libc.a.p/libm_common_sf_log1p.c.o
[738/1301] Compiling C object newlib/libc.a.p/libm_common_sf_logb.c.o
[739/1301] Compiling C object newlib/libc.a.p/libm_common_sf_fdim.c.o
[740/1301] Compiling C object newlib/libc.a.p/libm_common_sf_fpclassify.c.o
[741/1301] Compiling C object newlib/libc.a.p/libm_common_sf_nextafter.c.o
[742/1301] Compiling C object newlib/libc.a.p/libm_common_sf_fmin.c.o
[743/1301] Compiling C object newlib/libc.a.p/libm_common_sf_rint.c.o
[744/1301] Compiling C object newlib/libc.a.p/libm_common_sf_lrint.c.o
[745/1301] Compiling C object newlib/libc.a.p/libm_common_sf_llrint.c.o
[746/1301] Compiling C object newlib/libc.a.p/libm_common_sf_lround.c.o
[747/1301] Compiling C object newlib/libc.a.p/libm_common_sf_nearbyint.c.o
[748/1301] Compiling C object newlib/libc.a.p/libm_common_sf_llround.c.o
[749/1301] Compiling C object newlib/libc.a.p/libm_common_sf_exp2_data.c.o
[750/1301] Compiling C object newlib/libc.a.p/libm_common_sf_log_data.c.o
[751/1301] Compiling C object newlib/libc.a.p/libm_common_sf_log2_data.c.o
[752/1301] Compiling C object newlib/libc.a.p/libm_common_sf_pow_log2_data.c.o
[753/1301] Compiling C object newlib/libc.a.p/libm_common_sf_fma.c.o
[754/1301] Compiling C object newlib/libc.a.p/libm_common_sincosf_data.c.o
[755/1301] Compiling C object newlib/libc.a.p/libm_common_math_errf_with_errnof.c.o
[756/1301] Compiling C object newlib/libc.a.p/libm_common_sf_trunc.c.o
[757/1301] Compiling C object newlib/libc.a.p/libm_common_math_errf_may_uflowf.c.o
[758/1301] Compiling C object newlib/libc.a.p/libm_common_sf_round.c.o
[759/1301] Compiling C object newlib/libc.a.p/libm_common_fabsl.c.o
[760/1301] Compiling C object newlib/libc.a.p/libm_common_math_errf_uflowf.c.o
[761/1301] Compiling C object newlib/libc.a.p/libm_common_frexpl.c.o
[762/1301] Compiling C object newlib/libc.a.p/libm_common_sf_scalbln.c.o
[763/1301] Compiling C object newlib/libc.a.p/libm_common_math_errf_divzerof.c.o
[764/1301] Compiling C object newlib/libc.a.p/libm_common_math_errf_check_oflowf.c.o
[765/1301] Compiling C object newlib/libc.a.p/libm_common_math_errf_oflowf.c.o
[766/1301] Compiling C object newlib/libc.a.p/libm_common_math_errf_check_uflowf.c.o
[767/1301] Compiling C object newlib/libc.a.p/libm_common_copysignl.c.o
[768/1301] Compiling C object newlib/libc.a.p/libm_common_exp10l.c.o
[769/1301] Compiling C object newlib/libc.a.p/libm_common_isinfl.c.o
[770/1301] Compiling C object newlib/libc.a.p/libm_common_sf_remquo.c.o
[771/1301] Compiling C object newlib/libc.a.p/libm_common_math_errf_invalidf.c.o
[772/1301] Compiling C object newlib/libc.a.p/libm_common_nanl.c.o
[773/1301] Compiling C object newlib/libc.a.p/libm_common_nexttowardf.c.o
[774/1301] Compiling C object newlib/libc.a.p/libm_common_nexttoward.c.o
[775/1301] Compiling C object newlib/libc.a.p/libm_common_isnanl.c.o
[776/1301] Compiling C object newlib/libc.a.p/libm_common_sl_iseqsig.c.o
[777/1301] Compiling C object newlib/libc.a.p/libm_common_math_inexactl.c.o
[778/1301] Compiling C object newlib/libc.a.p/libm_common_sl_issignaling.c.o
[779/1301] Compiling C object newlib/libc.a.p/libm_fenv_fe_dfl_env.c.o
[780/1301] Compiling C object newlib/libc.a.p/libm_fenv_fegetmode.c.o
[781/1301] Compiling C object newlib/libc.a.p/libm_fenv_fesetmode.c.o
[782/1301] Compiling C object newlib/libc.a.p/libm_ld_e_atanhl.c.o
[783/1301] Compiling C object newlib/libc.a.p/libm_ld_e_expl.c.o
[784/1301] Compiling C object newlib/libc.a.p/libm_ld_e_acoshl.c.o
[785/1301] Compiling C object newlib/libc.a.p/libm_ld_e_coshl.c.o
[786/1301] Compiling C object newlib/libc.a.p/libm_ld_invtrig.c.o
[787/1301] Compiling C object newlib/libc.a.p/libm_ld_e_log2l.c.o
[788/1301] Compiling C object newlib/libc.a.p/libm_ld_e_logl.c.o
[789/1301] Compiling C object newlib/libc.a.p/libm_ld_e_log10l.c.o
[790/1301] Compiling C object newlib/libc.a.p/libm_ld_k_cosl.c.o
[791/1301] Compiling C object newlib/libc.a.p/libm_ld_e_hypotl.c.o
[792/1301] Compiling C object newlib/libc.a.p/libm_ld_k_sinl.c.o
[793/1301] Compiling C object newlib/libc.a.p/libm_ld_e_sinhl.c.o
[794/1301] Compiling C object newlib/libc.a.p/libm_ld_e_fmodl.c.o
[795/1301] Compiling C object newlib/libc.a.p/libm_ld_s_copysignl.c.o
[796/1301] Compiling C object newlib/libc.a.p/libm_ld_k_tanl.c.o
[797/1301] Compiling C object newlib/libc.a.p/libm_ld_s_asinhl.c.o
[798/1301] Compiling C object newlib/libc.a.p/libm_ld_e_tgammal.c.o
[799/1301] Compiling C object newlib/libc.a.p/libm_ld_e_lgammal_r.c.o
[800/1301] Compiling C object newlib/libc.a.p/libm_ld_s_ceill.c.o
[801/1301] Compiling C object newlib/libc.a.p/libm_ld_s_expm1l.c.o
[802/1301] Compiling C object newlib/libc.a.p/libm_ld_s_exp2l.c.o
[803/1301] Compiling C object newlib/libc.a.p/libm_ld_s_fpclassifyl.c.o
[804/1301] Compiling C object newlib/libc.a.p/libm_ld_s_getpayloadl.c.o
[805/1301] Compiling C object newlib/libc.a.p/libm_ld_s_nanl.c.o
[806/1301] Compiling C object newlib/libc.a.p/libm_ld_s_floorl.c.o
[807/1301] Compiling C object newlib/libc.a.p/libm_ld_s_log1pl.c.o
[808/1301] Compiling C object newlib/libc.a.p/libm_ld_s_modfl.c.o
[809/1301] Compiling C object newlib/libc.a.p/libm_ld_s_significandl.c.o
[810/1301] Compiling C object newlib/libc.a.p/libm_ld_s_erfl.c.o
[811/1301] Compiling C object newlib/libc.a.p/libm_ld_s_nexttowardf.c.o
[812/1301] Compiling C object newlib/libc.a.p/libm_ld_s_nextafterl.c.o
[813/1301] Compiling C object newlib/libc.a.p/libm_ld_e_lgammal.c.o
[814/1301] Compiling C object newlib/libc.a.p/libm_ld_s_nexttoward.c.o
[815/1301] Compiling C object newlib/libc.a.p/libm_ld_s_tanhl.c.o
[816/1301] Compiling C object newlib/libc.a.p/libm_ld_s_truncl.c.o
[817/1301] Compiling C object newlib/libc.a.p/libm_ld_e_remainderl.c.o
[818/1301] Compiling C object newlib/libc.a.p/libm_ld_e_asinl.c.o
[819/1301] Compiling C object newlib/libc.a.p/libm_ld_e_acosl.c.o
[820/1301] Compiling C object newlib/libc.a.p/libm_ld_s_remquol.c.o
[821/1301] Compiling C object newlib/libc.a.p/libm_ld_e_powl.c.o
[822/1301] Compiling C object newlib/libc.a.p/libm_ld_math_errl_divzerol.c.o
[823/1301] Compiling C object newlib/libc.a.p/libm_ld_math_errl_with_errnol.c.o
[824/1301] Compiling C object newlib/libc.a.p/libm_ld_math_errl_check_uflowl.c.o
[825/1301] Compiling C object newlib/libc.a.p/libm_ld_math_errl_check_oflowl.c.o
[826/1301] Compiling C object newlib/libc.a.p/libm_ld_e_atan2l.c.o
[827/1301] Compiling C object newlib/libc.a.p/libm_ld_math_errl_uflowl.c.o
[828/1301] Compiling C object newlib/libc.a.p/libm_ld_math_errl_oflowl.c.o
[829/1301] Compiling C object newlib/libc.a.p/libm_ld_math_errl_invalidl.c.o
[830/1301] Compiling C object newlib/libc.a.p/libm_ld_e_sqrtl.c.o
[831/1301] Compiling C object newlib/libc.a.p/libm_ld_polevll.c.o
[832/1301] Compiling C object newlib/libc.a.p/libm_ld_s_ilogbl.c.o
[833/1301] Compiling C object newlib/libc.a.p/libm_ld_s_finitel.c.o
[834/1301] Compiling C object newlib/libc.a.p/libm_ld_s_isinfl.c.o
[835/1301] Compiling C object newlib/libc.a.p/libm_ld_s_fabsl.c.o
[836/1301] Compiling C object newlib/libc.a.p/libm_ld_s_cbrtl.c.o
[837/1301] Compiling C object newlib/libc.a.p/libm_ld_s_atanl.c.o
[838/1301] Compiling C object newlib/libc.a.p/libm_ld_s_fdiml.c.o
[839/1301] Compiling C object newlib/libc.a.p/libm_ld_s_isnanl.c.o
[840/1301] Compiling C object newlib/libc.a.p/libm_ld_s_frexpl.c.o
[841/1301] Compiling C object newlib/libc.a.p/libm_ld_s_fmaxl.c.o
[842/1301] Compiling C object newlib/libc.a.p/libm_ld_s_fminl.c.o
[843/1301] Compiling C object newlib/libc.a.p/libm_ld_s_issignalingl.c.o
[844/1301] Compiling C object newlib/libc.a.p/libm_ld_s_cosl.c.o
[845/1301] Compiling C object newlib/libc.a.p/libm_ld_s_llrintl.c.o
[846/1301] Compiling C object newlib/libc.a.p/libm_ld_s_fmal.c.o
[847/1301] Compiling C object newlib/libc.a.p/libm_ld_s_llroundl.c.o
[848/1301] Compiling C object newlib/libc.a.p/libm_ld_s_lroundl.c.o
[849/1301] Compiling C object newlib/libc.a.p/libm_ld_s_rintl.c.o
[850/1301] Compiling C object newlib/libc.a.p/libm_ld_s_signbitl.c.o
[851/1301] Compiling C object newlib/libc.a.p/libm_ld_s_lrintl.c.o
[852/1301] Compiling C object newlib/libc.a.p/libm_ld_s_scalbln.c.o
[853/1301] Compiling C object newlib/libc.a.p/libm_ld_s_logbl.c.o
[854/1301] Compiling C object newlib/libc.a.p/libm_ld_s_roundl.c.o
[855/1301] Compiling C object newlib/libc.a.p/libm_ld_s_sincosl.c.o
[856/1301] Compiling C object newlib/libc.a.p/libm_ld_s_scalbl.c.o
[857/1301] Compiling C object newlib/libc.a.p/libm_ld_s_scalbnl.c.o
[858/1301] Compiling C object newlib/libc.a.p/libm_complex_cabs.c.o
[859/1301] Compiling C object newlib/libc.a.p/libm_complex_cacos.c.o
[860/1301] Compiling C object newlib/libc.a.p/libm_complex_carg.c.o
[861/1301] Compiling C object newlib/libc.a.p/libm_ld_k_rem_pio2.c.o
[862/1301] Compiling C object newlib/libc.a.p/libm_complex_cacosh.c.o
[863/1301] Compiling C object newlib/libc.a.p/libm_complex_casinh.c.o
[864/1301] Compiling C object newlib/libc.a.p/libm_complex_catanh.c.o
[865/1301] Compiling C object newlib/libc.a.p/libm_complex_casin.c.o
[866/1301] Compiling C object newlib/libc.a.p/libm_ld_s_sinl.c.o
[867/1301] Compiling C object newlib/libc.a.p/libm_complex_ccosh.c.o
[868/1301] Compiling C object newlib/libc.a.p/libm_complex_ccos.c.o
[869/1301] Compiling C object newlib/libc.a.p/libm_ld_s_tanl.c.o
[870/1301] Compiling C object newlib/libc.a.p/libm_complex_cexp.c.o
[871/1301] Compiling C object newlib/libc.a.p/libm_complex_catan.c.o
[872/1301] Compiling C object newlib/libc.a.p/libm_complex_cimag.c.o
[873/1301] Compiling C object newlib/libc.a.p/libm_complex_cephes_subr.c.o
[874/1301] Compiling C object newlib/libc.a.p/libm_complex_clog.c.o
[875/1301] Compiling C object newlib/libc.a.p/libm_complex_clog10.c.o
[876/1301] Compiling C object newlib/libc.a.p/libm_complex_conj.c.o
[877/1301] Compiling C object newlib/libc.a.p/libm_complex_cproj.c.o
[878/1301] Compiling C object newlib/libc.a.p/libm_complex_cpow.c.o
[879/1301] Compiling C object newlib/libc.a.p/libm_complex_creal.c.o
[880/1301] Compiling C object newlib/libc.a.p/libm_complex_csin.c.o
[881/1301] Compiling C object newlib/libc.a.p/libm_complex_csinh.c.o
[882/1301] Compiling C object newlib/libc.a.p/libm_complex_cabsf.c.o
[883/1301] Compiling C object newlib/libc.a.p/libm_complex_ctanh.c.o
[884/1301] Compiling C object newlib/libc.a.p/libm_complex_ctan.c.o
[885/1301] Compiling C object newlib/libc.a.p/libm_complex_ccosf.c.o
[886/1301] Compiling C object newlib/libc.a.p/libm_complex_casinf.c.o
[887/1301] Compiling C object newlib/libc.a.p/libm_complex_csqrt.c.o
[888/1301] Compiling C object newlib/libc.a.p/libm_complex_cimagf.c.o
[889/1301] Compiling C object newlib/libc.a.p/libm_complex_cacosf.c.o
[890/1301] Compiling C object newlib/libc.a.p/libm_complex_cprojf.c.o
[891/1301] Compiling C object newlib/libc.a.p/libm_complex_csqrtf.c.o
[892/1301] Compiling C object newlib/libc.a.p/libm_complex_casinhf.c.o
[893/1301] Compiling C object newlib/libc.a.p/libm_complex_clog10f.c.o
[894/1301] Compiling C object newlib/libc.a.p/libm_complex_ccoshf.c.o
[895/1301] Compiling C object newlib/libc.a.p/libm_complex_clogf.c.o
[896/1301] Compiling C object newlib/libc.a.p/libm_complex_crealf.c.o
[897/1301] Compiling C object newlib/libc.a.p/libm_complex_cacoshf.c.o
[898/1301] Compiling C object newlib/libc.a.p/libm_complex_ctanf.c.o
[899/1301] Compiling C object newlib/libc.a.p/libm_complex_catanf.c.o
[900/1301] Compiling C object newlib/libc.a.p/libm_complex_csinf.c.o
[901/1301] Compiling C object newlib/libc.a.p/libm_complex_conjf.c.o
[902/1301] Compiling C object newlib/libc.a.p/libm_complex_cargf.c.o
[903/1301] Compiling C object newlib/libc.a.p/libm_complex_ctanhf.c.o
[904/1301] Compiling C object newlib/libc.a.p/libm_complex_catanhf.c.o
[905/1301] Compiling C object newlib/libc.a.p/libm_complex_cephes_subrf.c.o
[906/1301] Compiling C object newlib/libc.a.p/libm_complex_cexpf.c.o
[907/1301] Compiling C object newlib/libc.a.p/libm_complex_cabsl.c.o
[908/1301] Compiling C object newlib/libc.a.p/libm_complex_cimagl.c.o
[909/1301] Compiling C object newlib/libc.a.p/libm_complex_conjl.c.o
[910/1301] Compiling C object newlib/libc.a.p/libm_complex_creall.c.o
[911/1301] Compiling C object newlib/libc.a.p/libm_complex_cprojl.c.o
[912/1301] Compiling C object newlib/libc.a.p/libm_complex_csinhf.c.o
[913/1301] Compiling C object newlib/libc.a.p/libm_complex_cacosl.c.o
[914/1301] Compiling C object newlib/libc.a.p/libm_complex_cargl.c.o
[915/1301] Compiling C object newlib/libc.a.p/libm_complex_cacoshl.c.o
[916/1301] Compiling C object newlib/libc.a.p/libm_complex_cpowf.c.o
[917/1301] Compiling C object newlib/libc.a.p/libm_complex_casinhl.c.o
[918/1301] Compiling C object newlib/libc.a.p/libm_complex_catanhl.c.o
[919/1301] Compiling C object newlib/libc.a.p/libm_complex_casinl.c.o
[920/1301] Compiling C object newlib/libc.a.p/libm_complex_csqrtl.c.o
[921/1301] Compiling C object newlib/libc.a.p/libm_complex_catanl.c.o
[922/1301] Compiling C object newlib/libc.a.p/libm_complex_ccosl.c.o
[923/1301] Compiling C object newlib/libc.a.p/libm_complex_ccoshl.c.o
[924/1301] Compiling C object newlib/libc.a.p/libm_complex_cexpl.c.o
[925/1301] Compiling C object newlib/libc.a.p/libm_complex_clog10l.c.o
[926/1301] Compiling C object newlib/libc.a.p/libm_complex_csinhl.c.o
[927/1301] Compiling C object newlib/libc.a.p/libm_complex_cephes_subrl.c.o
[928/1301] Compiling C object newlib/libc.a.p/libm_complex_clogl.c.o
[929/1301] Compiling C object newlib/libc.a.p/libm_complex_csinl.c.o
[930/1301] Compiling C object newlib/libc.a.p/libm_complex_ctanhl.c.o
[931/1301] Compiling C object newlib/libm.a.p/empty.c.o
[932/1301] Compiling C object newlib/libg.a.p/empty.c.o
[933/1301] Compiling C object newlib/libc.a.p/libm_complex_cpowl.c.o
[934/1301] Compiling C object dummyhost/libdummyhost.a.p/exit.c.o
[935/1301] Compiling C object newlib/libc.a.p/libm_complex_ctanl.c.o
[936/1301] Compiling C object dummyhost/libdummyhost.a.p/iob.c.o
[937/1301] Compiling C object newlib/libnosys.a.p/empty.c.o
[938/1301] Compiling C object newlib/testsuite/newlib.iconv/iconvru.p/iconvru.c.o
[939/1301] Compiling C object newlib/testsuite/newlib.iconv/iconvjp.p/iconvjp.c.o
[940/1301] Compiling C object newlib/testsuite/newlib.stdlib/size_max.p/size_max.c.o
[941/1301] Compiling C object newlib/testsuite/newlib.iconv/iconvnm.p/iconvnm.c.o
[942/1301] Compiling C object newlib/testsuite/newlib.stdlib/atexit.p/atexit.c.o
[943/1301] Compiling C object newlib/testsuite/newlib.stdio/nulprintf.p/nulprintf.c.o
[944/1301] Compiling C object newlib/testsuite/newlib.time/tzset.p/tzset.c.o
[945/1301] Compiling C object newlib/testsuite/newlib.time/asctime.p/asctime.c.o
[946/1301] Compiling C object newlib/testsuite/newlib.search/hsearchtest.p/hsearchtest.c.o
[947/1301] Compiling C object newlib/testsuite/newlib.wctype/twctrans.p/twctrans.c.o
[948/1301] Compiling C object newlib/libm/test/math_test.p/acoshf_vec.c.o
[949/1301] Compiling C object newlib/libm/test/math_test.p/acosf_vec.c.o
[950/1301] Compiling C object newlib/testsuite/newlib.string/memcpy-1.p/memcpy-1.c.o
[951/1301] Compiling C object newlib/libm/test/math_test.p/acosh_vec.c.o
[952/1301] Compiling C object newlib/libm/test/math_test.p/acos_vec.c.o
[953/1301] Compiling C object newlib/libm/test/math_test.p/asinf_vec.c.o
[954/1301] Compiling C object newlib/libm/test/math_test.p/asinhf_vec.c.o
[955/1301] Compiling C object newlib/testsuite/newlib.wctype/tiswctype.p/tiswctype.c.o
[956/1301] Compiling C object newlib/testsuite/newlib.string/strcmp-1.p/strcmp-1.c.o
[957/1301] Compiling C object newlib/libm/test/math_test.p/asinh_vec.c.o
[958/1301] Compiling C object newlib/libm/test/math_test.p/asin_vec.c.o
[959/1301] Compiling C object newlib/libm/test/math_test.p/atanhf_vec.c.o
[960/1301] Compiling C object newlib/libm/test/math_test.p/atanh_vec.c.o
[961/1301] Compiling C object newlib/libm/test/math_test.p/atanf_vec.c.o
[962/1301] Compiling C object newlib/testsuite/newlib.string/memmove1.p/memmove1.c.o
[963/1301] Compiling C object newlib/libm/test/math_test.p/copysign_vec.c.o
[964/1301] Compiling C object newlib/libm/test/math_test.p/copysignf_vec.c.o
[965/1301] Compiling C object newlib/libm/test/math_test.p/atan_vec.c.o
[966/1301] Compiling C object newlib/libm/test/math_test.p/ceil_vec.c.o
[967/1301] Compiling C object newlib/libm/test/math_test.p/ceilf_vec.c.o
[968/1301] Compiling C object newlib/libm/test/math_test.p/atan2f_vec.c.o
[969/1301] Compiling C object newlib/libm/test/math_test.p/atan2_vec.c.o
[970/1301] Compiling C object newlib/libm/test/math_test.p/cosf_vec.c.o
[971/1301] Linking static target newlib/libc.a
[972/1301] Compiling C object newlib/libm/test/math_test.p/cos_vec.c.o
[973/1301] Compiling C object newlib/libm/test/math_test.p/cosh_vec.c.o
[974/1301] Compiling C object newlib/libm/test/math_test.p/coshf_vec.c.o
[975/1301] Compiling C object newlib/libm/test/math_test.p/dvec.c.o
[976/1301] Compiling C object newlib/libm/test/math_test.p/erfc_vec.c.o
[977/1301] Compiling C object newlib/libm/test/math_test.p/erff_vec.c.o
[978/1301] Compiling C object newlib/libm/test/math_test.p/erfcf_vec.c.o
[979/1301] Compiling C object newlib/libm/test/math_test.p/erf_vec.c.o
[980/1301] Compiling C object newlib/libm/test/math_test.p/expf_vec.c.o
[981/1301] Compiling C object newlib/libm/test/math_test.p/exp_vec.c.o
[982/1301] Compiling C object newlib/libm/test/math_test.p/conv_vec.c.o
[983/1301] Compiling C object newlib/libm/test/math_test.p/fabsf_vec.c.o
[984/1301] Compiling C object newlib/libm/test/math_test.p/fabs_vec.c.o
[985/1301] Compiling C object newlib/libm/test/math_test.p/floorf_vec.c.o
[986/1301] Compiling C object newlib/testsuite/newlib.string/tstring.p/tstring.c.o
[987/1301] Compiling C object newlib/libm/test/math_test.p/floor_vec.c.o
[988/1301] Compiling C object newlib/libm/test/math_test.p/fmodf_vec.c.o
[989/1301] Compiling C object newlib/libm/test/math_test.p/gamma_vec.c.o
[990/1301] Compiling C object newlib/libm/test/math_test.p/fmod_vec.c.o
[991/1301] Compiling C object newlib/libm/test/math_test.p/gammaf_vec.c.o
[992/1301] Compiling C object newlib/libm/test/math_test.p/hypotf_vec.c.o
[993/1301] Compiling C object newlib/libm/test/math_test.p/issignaling_vec.c.o
[994/1301] Compiling C object newlib/libm/test/math_test.p/hypot_vec.c.o
[995/1301] Compiling C object newlib/libm/test/math_test.p/j0f_vec.c.o
[996/1301] Compiling C object newlib/libm/test/math_test.p/j0_vec.c.o
[997/1301] Compiling C object newlib/libm/test/math_test.p/j1f_vec.c.o
[998/1301] Compiling C object newlib/libm/test/math_test.p/jnf_vec.c.o
[999/1301] Compiling C object newlib/libm/test/math_test.p/j1_vec.c.o
[1000/1301] Compiling C object newlib/libm/test/math_test.p/jn_vec.c.o
[1001/1301] Compiling C object newlib/libm/test/math_test.p/log10f_vec.c.o
[1002/1301] Compiling C object newlib/libm/test/math_test.p/log10_vec.c.o
[1003/1301] Compiling C object newlib/libm/test/math_test.p/log1pf_vec.c.o
[1004/1301] Compiling C object newlib/libm/test/math_test.p/log1p_vec.c.o
[1005/1301] Compiling C object newlib/libm/test/math_test.p/iconv_vec.c.o
[1006/1301] Compiling C object newlib/libm/test/math_test.p/log2f_vec.c.o
[1007/1301] Compiling C object newlib/libm/test/math_test.p/logf_vec.c.o
[1008/1301] Compiling C object newlib/libm/test/math_test.p/log_vec.c.o
[1009/1301] Compiling C object newlib/libm/test/math_test.p/log2_vec.c.o
[1010/1301] Compiling C object newlib/libm/test/math_test.p/convert.c.o
[1011/1301] Compiling C object newlib/libm/test/math_test.p/modf_vec.c.o
[1012/1301] Compiling C object newlib/libm/test/math_test.p/modff_vec.c.o
[1013/1301] Compiling C object newlib/libm/test/math_test.p/powf_vec.c.o
[1014/1301] Compiling C object newlib/libm/test/math_test.p/scalb_vec.c.o
[1015/1301] Compiling C object newlib/libm/test/math_test.p/pow_vec.c.o
[1016/1301] Compiling C object newlib/libm/test/math_test.p/scalbn_vec.c.o
[1017/1301] Compiling C object newlib/libm/test/math_test.p/sinf_vec.c.o
[1018/1301] Compiling C object newlib/libm/test/math_test.p/sinhf_vec.c.o
[1019/1301] Compiling C object newlib/libm/test/math_test.p/sinh_vec.c.o
[1020/1301] Compiling C object newlib/libm/test/math_test.p/sin_vec.c.o
[1021/1301] Compiling C object newlib/libm/test/math_test.p/sqrt_vec.c.o
[1022/1301] Compiling C object newlib/libm/test/math_test.p/sqrtf_vec.c.o
[1023/1301] Compiling C object newlib/libm/test/math_test.p/math2.c.o
[1024/1301] Compiling C object newlib/libm/test/math_test.p/tanf_vec.c.o
[1025/1301] Compiling C object newlib/libm/test/math_test.p/tanhf_vec.c.o
[1026/1301] Compiling C object newlib/libm/test/math_test.p/tanh_vec.c.o
[1027/1301] Compiling C object newlib/libm/test/math_test.p/tan_vec.c.o
[1028/1301] Compiling C object newlib/libm/test/math_test.p/trunc_vec.c.o
[1029/1301] Compiling C object newlib/libm/test/math_test.p/truncf_vec.c.o
[1030/1301] Compiling C object newlib/libm/test/math_test.p/y0f_vec.c.o
[1031/1301] Compiling C object test/printf_scanf.p/lock-valid.c.o
[1032/1301] Compiling C object newlib/libm/test/math_test.p/y0_vec.c.o
[1033/1301] Compiling C object newlib/libm/test/math_test.p/y1f_vec.c.o
[1034/1301] Compiling C object newlib/libm/test/math_test.p/y1_vec.c.o
[1035/1301] Compiling C object newlib/libm/test/math_test.p/ynf_vec.c.o
[1036/1301] Compiling C object newlib/libm/test/math_test.p/yn_vec.c.o
[1037/1301] Compiling C object test/printff_scanff.p/lock-valid.c.o
[1038/1301] Compiling C object newlib/libm/test/math_test.p/math.c.o
[1039/1301] Compiling C object test/printfi_scanfi.p/lock-valid.c.o
[1040/1301] Compiling C object test/printfl_scanfl.p/lock-valid.c.o
[1041/1301] Compiling C object newlib/libm/test/math_test.p/sprint_vec.c.o
[1042/1301] Compiling C object newlib/libm/test/math_test.p/sprint_ivec.c.o
[1043/1301] Compiling C object test/printfm_scanfm.p/lock-valid.c.o
[1044/1301] Compiling C object test/printf-tests.p/lock-valid.c.o
[1045/1301] Compiling C object newlib/libm/test/math_test.p/test.c.o
[1046/1301] Compiling C object test/printff-tests.p/lock-valid.c.o
[1047/1301] Compiling C object test/printfi-tests.p/lock-valid.c.o
[1048/1301] Compiling C object test/time-sprintf.p/lock-valid.c.o
[1049/1301] Compiling C object test/printfm-tests.p/lock-valid.c.o
[1050/1301] Compiling C object test/time-sprintf.p/time-sprintf.c.o
[1051/1301] Compiling C object test/try-ilp32.p/lock-valid.c.o
[1052/1301] Compiling C object test/try-ilp32.p/try-ilp32.c.o
[1053/1301] Compiling C object test/hosted-exit.p/hosted-exit.c.o
[1054/1301] Compiling C object test/try-ilp32.p/try-ilp32-sub.c.o
[1055/1301] Compiling C object test/hosted-exit.p/lock-valid.c.o
[1056/1301] Compiling C object test/hosted-exit-fail.p/lock-valid.c.o
[1057/1301] Compiling C object test/hosted-exit-fail.p/hosted-exit.c.o
[1058/1301] Compiling C object test/abort.p/lock-valid.c.o
[1059/1301] Compiling C object test/abort.p/abort.c.o
[1060/1301] Compiling C object test/test-except.p/test-except.c.o
[1061/1301] Compiling C object test/test-except.p/lock-valid.c.o
[1062/1301] Compiling C object test/rounding-mode.p/rounding-mode-sub.c.o
[1063/1301] Compiling C object newlib/libm/test/math_test.p/test_is.c.o
[1064/1301] Compiling C object test/printfm_scanfm.p/printf_scanf.c.o
[1065/1301] Compiling C object test/printfi_scanfi.p/printf_scanf.c.o
[1066/1301] Compiling C object test/printfl_scanfl.p/printf_scanf.c.o
[1067/1301] Compiling C object test/printfm-tests.p/printf-tests.c.o
[1068/1301] Compiling C object test/test-ubsan.p/test-ubsan.c.o
[1069/1301] Compiling C object test/test-long-longl.p/lock-valid.c.o
[1070/1301] Compiling C object test/test-long-long.p/lock-valid.c.o
[1071/1301] Compiling C object test/regex.p/lock-valid.c.o
[1072/1301] Compiling C object test/test-long-longl.p/test-long-long.c.o
[1073/1301] Compiling C object test/ungetc.p/lock-valid.c.o
[1074/1301] Compiling C object test/ungetc.p/ungetc.c.o
[1075/1301] Compiling C object test/malloc.p/lock-valid.c.o
[1076/1301] Compiling C object test/regex.p/regex.c.o
[1077/1301] Compiling C object test/test-long-long.p/test-long-long.c.o
[1078/1301] Compiling C object test/ffs.p/lock-valid.c.o
[1079/1301] Compiling C object test/rounding-mode.p/rounding-mode.c.o
[1080/1301] Compiling C object test/setjmp.p/lock-valid.c.o
[1081/1301] Compiling C object test/printf_scanf.p/printf_scanf.c.o
[1082/1301] Compiling C object test/atexit.p/lock-valid.c.o
[1083/1301] Compiling C object test/setjmp.p/setjmp.c.o
[1084/1301] Compiling C object test/atexit.p/atexit.c.o
[1085/1301] Compiling C object test/on_exit.p/lock-valid.c.o
[1086/1301] Compiling C object test/malloc.p/malloc.c.o
[1087/1301] Compiling C object test/timegm.p/lock-valid.c.o
[1088/1301] Compiling C object test/on_exit.p/on_exit.c.o
[1089/1301] Compiling C object test/test-strchr.p/lock-valid.c.o
[1090/1301] Compiling C object test/ffs.p/ffs.c.o
[1091/1301] Compiling C object test/printff_scanff.p/printf_scanf.c.o
[1092/1301] Compiling C object test/test-memset.p/lock-valid.c.o
[1093/1301] Compiling C object test/test-put.p/lock-valid.c.o
[1094/1301] Compiling C object test/test-strchr.p/test-strchr.c.o
[1095/1301] Compiling C object test/test-raise.p/lock-valid.c.o
[1096/1301] Compiling C object test/test-sprintf-percent-n.p/test-sprintf-percent-n.c.o
[1097/1301] Compiling C object test/test-put.p/test-put.c.o
[1098/1301] Compiling C object test/test-sprintf-percent-n.p/lock-valid.c.o
[1099/1301] Compiling C object test/timegm.p/timegm.c.o
[1100/1301] Compiling C object test/test-raise.p/test-raise.c.o
[1101/1301] Compiling C object test/test-uchar.p/lock-valid.c.o
[1102/1301] Compiling C object test/printfi-tests.p/printf-tests.c.o
[1103/1301] Compiling C object test/test-ctype.p/lock-valid.c.o
[1104/1301] Compiling C object test/time-tests.p/lock-valid.c.o
[1105/1301] Compiling C object test/constructor.p/lock-valid.c.o
[1106/1301] Compiling C object test/test-memset.p/test-memset.c.o
[1107/1301] Compiling C object test/t_fmemopen.p/lock-valid.c.o
[1108/1301] Compiling C object test/constructor.p/constructor.c.o
[1109/1301] Compiling C object test/test-vfscanf-percent-a.p/lock-valid.c.o
[1110/1301] Compiling C object test/test-vfscanf-percent-a.p/test-vfscanf-percent-a.c.o
[1111/1301] Compiling C object test/test-atomic.p/lock-valid.c.o
[1112/1301] Compiling C object test/posix-io.p/lock-valid.c.o
[1113/1301] Compiling C object test/test-fopen.p/lock-valid.c.o
[1114/1301] Compiling C object test/test-atomic.p/test-atomic.c.o
[1115/1301] Compiling C object test/time-tests.p/time-tests.c.o
[1116/1301] Compiling C object newlib/libm/test/math_test.p/string.c.o
[1117/1301] Compiling C object test/posix-io.p/posix-io.c.o
[1118/1301] Compiling C object test/test-mktemp.p/lock-valid.c.o
[1119/1301] Compiling C object test/test-fopen.p/test-fopen.c.o
[1120/1301] Compiling C object test/test-fread-fwrite.p/lock-valid.c.o
[1121/1301] Compiling C object test/test-tmpnam.p/lock-valid.c.o
[1122/1301] Compiling C object test/printff-tests.p/printf-tests.c.o
[1123/1301] Compiling C object test/test-tmpnam.p/test-tmpnam.c.o
[1124/1301] Compiling C object test/test-ungetc-ftell.p/lock-valid.c.o
[1125/1301] Compiling C object test/test-uchar.p/test-uchar.c.o
[1126/1301] Compiling C object test/test-mktemp.p/test-mktemp.c.o
[1127/1301] Compiling C object test/test-fgetc.p/lock-valid.c.o
[1128/1301] Compiling C object test/test-fgets-eof.p/lock-valid.c.o
[1129/1301] Compiling C object test/printf-tests.p/printf-tests.c.o
[1130/1301] Compiling C object test/test-ungetc-ftell.p/test-ungetc-ftell.c.o
[1131/1301] Compiling C object test/test-wchar.p/lock-valid.c.o
[1132/1301] Compiling C object test/test-fgetc.p/test-fgetc.c.o
[1133/1301] Compiling C object test/fenv.p/lock-valid.c.o
[1134/1301] Compiling C object test/test-fgets-eof.p/test-fgets-eof.c.o
[1135/1301] Compiling C object test/test-wchar.p/test-wchar.c.o
[1136/1301] Compiling C object test/rand.p/lock-valid.c.o
[1137/1301] Compiling C object test/test-efcvt.p/lock-valid.c.o
[1138/1301] Compiling C object test/test-fma.p/lock-valid.c.o
[1139/1301] Compiling C object test/rand.p/rand.c.o
[1140/1301] Compiling C object test/test-strtod.p/lock-valid.c.o
[1141/1301] Compiling C object test/complex-funcs.p/lock-valid.c.o
[1142/1301] Compiling C object test/malloc_stress.p/lock-valid.c.o
[1143/1301] Compiling C object test/complex-funcs.p/complex-funcs.c.o
[1144/1301] Compiling C object test/test-ctype.p/test-ctype.c.o
[1145/1301] Compiling C object test/test-strtod.p/test-strtod.c.o
[1146/1301] Compiling C object test/math-funcs.p/lock-valid.c.o
[1147/1301] Compiling C object test/test-funopen.p/lock-valid.c.o
[1148/1301] Compiling C object test/fenv.p/fenv.c.o
[1149/1301] Compiling C object test/test-efcvt.p/test-efcvt.c.o
[1150/1301] Compiling C object test/test-fread-fwrite.p/test-fread-fwrite.c.o
[1151/1301] Compiling C object test/test-memcpy_s.p/lock-valid.c.o
[1152/1301] Compiling C object test/tls.p/lock-valid.c.o
[1153/1301] Compiling C object test/test-memset_s.p/lock-valid.c.o
[1154/1301] Compiling C object test/test-funopen.p/test-funopen.c.o
[1155/1301] Compiling C object test/test-memmove_s.p/lock-valid.c.o
[1156/1301] Compiling C object test/tls.p/tls.c.o
[1157/1301] Compiling C object test/test-strcat_s.p/lock-valid.c.o
[1158/1301] Compiling C object test/test-memcpy_s.p/test-memcpy_s.c.o
[1159/1301] Compiling C object test/test-strcpy_s.p/lock-valid.c.o
[1160/1301] Compiling C object test/test-memset_s.p/test-memset_s.c.o
[1161/1301] Compiling C object test/test-strerror_s.p/lock-valid.c.o
[1162/1301] Compiling C object test/test-memmove_s.p/test-memmove_s.c.o
[1163/1301] Compiling C object test/test-strerrorlen_s.p/lock-valid.c.o
[1164/1301] Compiling C object test/test-strncat_s.p/lock-valid.c.o
[1165/1301] Compiling C object test/test-strcpy_s.p/test-strcpy_s.c.o
[1166/1301] Compiling C object test/test-strcat_s.p/test-strcat_s.c.o
[1167/1301] Compiling C object test/test-strerror_s.p/test-strerror_s.c.o
[1168/1301] Compiling C object test/test-strncpy_s.p/lock-valid.c.o
[1169/1301] Compiling C object test/malloc_stress.p/malloc_stress.c.o
[1170/1301] Compiling C object test/test-strerrorlen_s.p/test-strerrorlen_s.c.o
[1171/1301] Compiling C object test/test-sprintf_s.p/lock-valid.c.o
[1172/1301] Compiling C object test/test-strnlen_s.p/lock-valid.c.o
[1173/1301] Compiling C object test/stack-smash.p/lock-valid.c.o
[1174/1301] Compiling C object test/test-strnlen_s.p/test-strnlen_s.c.o
[1175/1301] Compiling C object test/test-strncpy_s.p/test-strncpy_s.c.o
[1176/1301] Compiling C object test/test-strncat_s.p/test-strncat_s.c.o
[1177/1301] Compiling C object test/stack-smash.p/stack-smash.c.o
[1178/1301] Compiling C object test/test-sprintf_s.p/test-sprintf_s.c.o
[1179/1301] Compiling C++ object test/test-cplusplus.p/test-cplusplus.cpp.o
[1180/1301] Compiling C object test/libc-testsuite/basename.p/basename.c.o
[1181/1301] Linking static target dummyhost/libdummyhost.a
[1182/1301] Compiling C object test/libc-testsuite/dirname.p/dirname.c.o
[1183/1301] Linking static target newlib/libc/machine/x86/libmachine.a
[1184/1301] Linking static target newlib/libc/stdlib/libstdlib_malloc.a
[1185/1301] Linking static target newlib/libc/string/libstrcmp.a
[1186/1301] Linking static target newlib/libm.a
[1187/1301] Linking static target newlib/libg.a
[1188/1301] Linking static target newlib/libm/libmpart.a
[1189/1301] Linking static target newlib/libc/libcpart.a
[1190/1301] Compiling C object test/libc-testsuite/fnmatch.p/fnmatch.c.o
[1191/1301] Linking static target newlib/libnosys.a
[1192/1301] Compiling C object test/math-funcs.p/math-funcs.c.o
[1193/1301] Compiling C object test/libc-testsuite/snprintf.p/snprintf.c.o
[1194/1301] Compiling C object test/libc-testsuite/strtod.p/strtod.c.o
[1195/1301] Compiling C object test/libc-testsuite/qsort.p/qsort.c.o
[1196/1301] Compiling C object test/t_fmemopen.p/t_fmemopen.c.o
[1197/1301] Compiling C object test/libc-testsuite/string.p/string.c.o
[1198/1301] Linking target newlib/testsuite/newlib.iconv/iconvru
[1199/1301] Linking target newlib/testsuite/newlib.iconv/iconvnm
[1200/1301] Linking target newlib/testsuite/newlib.iconv/iconvjp
[1201/1301] Linking target newlib/testsuite/newlib.search/hsearchtest
[1202/1301] Compiling C object test/libc-testsuite/strtol.p/strtol.c.o
[1203/1301] Linking target newlib/testsuite/newlib.stdio/nulprintf
[1204/1301] Linking target newlib/testsuite/newlib.stdlib/size_max
[1205/1301] Linking target newlib/testsuite/newlib.stdlib/atexit
[1206/1301] Generating newlib/libc_duplicates with a custom command
[1207/1301] Linking target newlib/testsuite/newlib.string/memcpy-1
[1208/1301] Linking target newlib/testsuite/newlib.string/memmove1
[1209/1301] Linking target newlib/testsuite/newlib.string/strcmp-1
[1210/1301] Linking target newlib/testsuite/newlib.time/asctime
[1211/1301] Linking target newlib/testsuite/newlib.time/tzset
[1212/1301] Linking target newlib/testsuite/newlib.string/tstring
[1213/1301] Linking target newlib/testsuite/newlib.wctype/tiswctype
[1214/1301] Linking target newlib/testsuite/newlib.wctype/twctrans
[1215/1301] Linking target test/printf_scanf
[1216/1301] Linking target test/printfl_scanfl
[1217/1301] Linking target test/printff_scanff
[1218/1301] Linking target test/printfi_scanfi
[1219/1301] Compiling C object test/libc-testsuite/sscanf.p/sscanf.c.o
[1220/1301] Linking target test/printfm_scanfm
[1221/1301] Linking target test/printf-tests
[1222/1301] Linking target test/time-sprintf
[1223/1301] Linking target test/printfi-tests
[1224/1301] Linking target test/printfm-tests
[1225/1301] Linking target test/printff-tests
[1226/1301] Linking target test/hosted-exit
[1227/1301] Linking target test/hosted-exit-fail
[1228/1301] Linking target test/abort
[1229/1301] Linking target test/try-ilp32
[1230/1301] Compiling C object test/long_double.p/long_double.c.o
[1231/1301] Linking target newlib/libm/test/math_test
[1232/1301] Linking target test/rounding-mode
[1233/1301] Linking target test/test-except
[1234/1301] Linking target test/test-long-longl
[1235/1301] Linking target test/test-ubsan
[1236/1301] Linking target test/regex
[1237/1301] Linking target test/ffs
[1238/1301] Linking target test/test-long-long
[1239/1301] Linking target test/malloc
[1240/1301] Linking target test/ungetc
[1241/1301] Linking target test/setjmp
[1242/1301] Linking target test/on_exit
[1243/1301] Linking target test/atexit
[1244/1301] Linking target test/test-strchr
[1245/1301] Linking target test/timegm
[1246/1301] Linking target test/test-memset
[1247/1301] Linking target test/long_double
[1248/1301] Compiling C object test/test-fma.p/test-fma.c.o
[1249/1301] Linking target test/test-put
[1250/1301] Linking target test/test-raise
[1251/1301] Linking target test/constructor
[1252/1301] Linking target test/test-sprintf-percent-n
[1253/1301] Linking target test/test-ctype
[1254/1301] Linking target test/test-uchar
[1255/1301] Linking target test/time-tests
[1256/1301] Linking target test/test-vfscanf-percent-a
[1257/1301] Linking target test/test-atomic
[1258/1301] Linking target test/t_fmemopen
[1259/1301] Linking target test/posix-io
[1260/1301] Linking target test/test-fopen
[1261/1301] Linking target test/test-mktemp
[1262/1301] Linking target test/test-tmpnam
[1263/1301] Linking target test/test-ungetc-ftell
[1264/1301] Linking target test/test-fread-fwrite
[1265/1301] Linking target test/test-fgets-eof
[1266/1301] Linking target test/test-wchar
[1267/1301] Linking target test/test-fgetc
[1268/1301] Linking target test/rand
[1269/1301] Linking target test/fenv
[1270/1301] Linking target test/test-efcvt
[1271/1301] Linking target test/complex-funcs
[1272/1301] Linking target test/test-strtod
[1273/1301] Linking target test/test-fma
[1274/1301] Linking target test/malloc_stress
[1275/1301] Linking target test/tls
[1276/1301] Linking target test/test-funopen
[1277/1301] Linking target test/test-memset_s
[1278/1301] Linking target test/test-memmove_s
[1279/1301] Linking target test/test-memcpy_s
[1280/1301] Linking target test/test-strcat_s
[1281/1301] Linking target test/test-strcpy_s
[1282/1301] Linking target test/test-strerror_s
[1283/1301] Linking target test/test-strerrorlen_s
[1284/1301] Linking target test/test-strncpy_s
[1285/1301] Linking target test/test-strnlen_s
[1286/1301] Linking target test/test-sprintf_s
[1287/1301] Linking target test/test-strncat_s
[1288/1301] Linking target test/math-funcs
[1289/1301] Linking target test/stack-smash
[1290/1301] Linking target test/libc-testsuite/basename
[1291/1301] Linking target test/libc-testsuite/fnmatch
[1292/1301] Linking target test/test-cplusplus
[1293/1301] Linking target test/libc-testsuite/qsort
[1294/1301] Linking target test/libc-testsuite/dirname
[1295/1301] Linking target test/libc-testsuite/snprintf
[1296/1301] Linking target test/libc-testsuite/sscanf
[1297/1301] Linking target test/libc-testsuite/string
[1298/1301] Linking target test/libc-testsuite/strtol
[1299/1301] Linking target test/libc-testsuite/strtod
[1300/1301] Compiling C object test/math_errhandling.p/math_errhandling.c.o
[1301/1301] Linking target test/math_errhandling
Running phase: checkPhase
ninja: no work to do.
mesonCheckPhase flags: --timeout-multiplier=0
 1/98 picolibc:iconvnm                        OK              0.05s
 2/98 picolibc:iconvjp                        SKIP            0.05s   exit status 77
 3/98 picolibc:iconvru                        OK              0.04s
 4/98 picolibc:hsearchtest                    OK              0.04s
 5/98 picolibc:nulprintf                      OK              0.04s
 6/98 picolibc:atexit                         OK              0.03s
 7/98 picolibc:size_max                       OK              0.03s
 8/98 picolibc:memcpy-1                       OK              0.03s
 9/98 picolibc:memmove1                       OK              0.03s
10/98 picolibc:tstring                        OK              0.02s
11/98 picolibc:tzset                          OK              0.02s
12/98 picolibc:asctime                        OK              0.02s
13/98 picolibc:tiswctype                      OK              0.01s
14/98 picolibc:twctrans                       OK              0.01s
15/98 picolibc:math_test                      OK              0.05s
16/98 picolibc:strcmp-1                       OK              0.07s
17/98 picolibc:printf_scanf                   OK              0.05s
18/98 picolibc:printff_scanff                 OK              0.05s
19/98 picolibc:printfl_scanfl                 OK              0.05s
20/98 picolibc:printfi_scanfi                 OK              0.04s
21/98 picolibc:printfm_scanfm                 OK              0.04s
22/98 picolibc:printf-tests                   OK              0.04s
23/98 picolibc:printff-tests                  OK              0.03s
24/98 picolibc:printfi-tests                  OK              0.03s
25/98 picolibc:printfm-tests                  OK              0.03s
26/98 picolibc:time-sprintf                   OK              0.03s
27/98 picolibc:try-ilp32                      OK              0.02s
28/98 picolibc:hosted-exit                    OK              0.02s
29/98 picolibc:hosted-exit-fail               EXPECTEDFAIL    0.02s   exit status 1
30/98 picolibc:abort                          EXPECTEDFAIL    0.01s   (exit status 134 or signal 6 SIGABRT)
31/98 picolibc:math_errhandling               OK              0.05s
32/98 picolibc:rounding-mode                  OK              0.05s
33/98 picolibc:test-except                    SKIP            0.05s   exit status 77
34/98 picolibc:long_double                    OK              0.05s
35/98 picolibc:test-ubsan                     OK              0.04s
36/98 picolibc:regex                          OK              0.04s
37/98 picolibc:ungetc                         OK              0.04s
38/98 picolibc:ffs                            OK              0.03s
39/98 picolibc:setjmp                         OK              0.03s
40/98 picolibc:atexit                         OK              0.03s
41/98 picolibc:on_exit                        OK              0.03s
42/98 picolibc:timegm                         OK              0.02s
43/98 picolibc:test-strchr                    OK              0.02s
44/98 picolibc:test-put                       OK              0.02s
45/98 picolibc:malloc                         OK              0.07s
46/98 picolibc:test-raise                     OK              0.05s
47/98 picolibc:test-memset                    OK              0.06s
48/98 picolibc:test-sprintf-percent-n         SKIP            0.05s   exit status 77
49/98 picolibc:test-ctype                     OK              0.05s
50/98 picolibc:test-uchar                     OK              0.05s
51/98 picolibc:time-tests                     OK              0.05s
52/98 picolibc:constructor                    OK              0.05s
53/98 picolibc:t_fmemopen                     OK              0.04s
54/98 picolibc:test-vfscanf-percent-a         OK              0.04s
55/98 picolibc:test-atomic                    OK              0.04s
56/98 picolibc:posix-io                       OK              0.03s
57/98 picolibc:test-fopen                     OK              0.03s
58/98 picolibc:test-mktemp                    OK              0.03s
59/98 picolibc:test-tmpnam                    OK              0.03s
60/98 picolibc:test-ungetc-ftell              OK              0.05s
61/98 picolibc:test-fgetc                     OK              0.05s
62/98 picolibc:test-fgets-eof                 OK              0.05s
63/98 picolibc:test-wchar                     OK              0.05s
64/98 picolibc:fenv                           OK              0.05s
65/98 picolibc:rand                           OK              0.05s
66/98 picolibc:test-efcvt                     OK              0.04s
67/98 picolibc:test-fma                       OK              0.04s
68/98 picolibc:test-strtod                    OK              0.04s
69/98 picolibc:complex-funcs                  OK              0.03s
70/98 picolibc:math-funcs                     OK              0.03s
71/98 picolibc:test-funopen                   OK              0.02s
72/98 picolibc:tls                            OK              0.02s
73/98 picolibc:test-memcpy_s                  OK              0.02s
74/98 picolibc:test-memset_s                  OK              0.04s
75/98 picolibc:malloc_stress                  OK              0.06s
76/98 picolibc:test-memmove_s                 OK              0.05s
77/98 picolibc:test-strcat_s                  OK              0.04s
78/98 picolibc:test-strcpy_s                  OK              0.05s
79/98 picolibc:test-strerror_s                OK              0.04s
80/98 picolibc:test-strerrorlen_s             OK              0.04s
81/98 picolibc:test-strncat_s                 OK              0.04s
82/98 picolibc:test-strncpy_s                 OK              0.04s
83/98 picolibc:test-strnlen_s                 OK              0.03s
84/98 picolibc:test-sprintf_s                 OK              0.03s
85/98 picolibc:stack-smash                    OK              0.03s
86/98 picolibc:test-cplusplus                 OK              0.03s
87/98 picolibc:basename                       OK              0.03s
88/98 picolibc:dirname                        OK              0.02s
89/98 picolibc:fnmatch                        OK              0.03s
90/98 picolibc:qsort                          OK              0.03s
91/98 picolibc:snprintf                       OK              0.02s
92/98 picolibc:sscanf                         OK              0.02s
93/98 picolibc:test-fread-fwrite              OK              0.14s
94/98 picolibc:string                         OK              0.02s
95/98 picolibc:strtol                         OK              0.01s
96/98 picolibc:strtod                         OK              0.01s
97/98 picolibc:test-long-longl                OK              0.05s
98/98 picolibc:test-long-long                 OK              0.05s

Ok:                93  
Expected Fail:     2   
Fail:              0   
Skipped:           3   

Full log written to /build/source/build/meson-logs/testlog.txt
Running phase: installPhase
mesonInstallPhase flags: ''
Installing dummyhost/libdummyhost.a to /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/lib
Installing newlib/libc.a to /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/lib
Installing newlib/libm.a to /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/lib
Installing newlib/libg.a to /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/lib
Installing newlib/libnosys.a to /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/lib
Installing /build/source/newlib/libc/machine/x86/machine/fenv.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/machine/x86/machine/fastmath.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/tinystdio/stdio.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/tinystdio/stdio-bufio.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/sys/auxv.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/cdefs.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/config.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/custom_file.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/_default_fcntl.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/dirent.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/dir.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/errno.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/fcntl.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/features.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/file.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/iconvnls.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/_initfini.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/_intsup.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/_locale.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/lock.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/param.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/queue.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/resource.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/sched.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/select.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/_select.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/_sigset.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/stat.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/_stdint.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/string.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/syslimits.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/timeb.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/time.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/times.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/_timespec.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/timespec.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/_timeval.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/tree.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/_types.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/types.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/_tz_structs.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/unistd.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/utime.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/wait.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/sys/_wait.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/sys
Installing /build/source/newlib/libc/include/machine/ansi.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/_arc4random.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/_default_types.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/_endian.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/endian.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/fenv-softfloat.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/ieeefp.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/malloc.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/math.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/param.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/setjmp.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/stdlib.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/termios.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/_time.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/time.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/_types.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/machine/types.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/machine
Installing /build/source/newlib/libc/include/ssp/ssp.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/ssp
Installing /build/source/newlib/libc/include/ssp/stdio.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/ssp
Installing /build/source/newlib/libc/include/ssp/stdlib.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/ssp
Installing /build/source/newlib/libc/include/ssp/string.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/ssp
Installing /build/source/newlib/libc/include/ssp/strings.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/ssp
Installing /build/source/newlib/libc/include/ssp/unistd.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/ssp
Installing /build/source/newlib/libc/include/ssp/wchar.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/ssp
Installing /build/source/newlib/libc/include/rpc/types.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/rpc
Installing /build/source/newlib/libc/include/rpc/xdr.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/rpc
Installing /build/source/newlib/libc/include/arpa/inet.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/arpa
Installing /build/source/newlib/libc/include/alloca.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/argz.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/ar.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/assert.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/byteswap.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/cpio.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/ctype.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/devctl.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/dirent.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/elf.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/endian.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/envlock.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/envz.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/errno.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/fastmath.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/fcntl.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/fenv.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/fnmatch.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/getopt.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/glob.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/grp.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/iconv.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/ieeefp.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/inttypes.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/langinfo.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/libgen.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/limits.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/locale.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/malloc.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/math.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/memory.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/ndbm.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/newlib.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/paths.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/pwd.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/regdef.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/regex.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/sched.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/search.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/setjmp.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/signal.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/spawn.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/stdint.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/stdnoreturn.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/stdlib.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/string.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/strings.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/_syslist.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/tar.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/termios.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/threads.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/time.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/uchar.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/unctrl.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/unistd.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/utime.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/utmp.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/wchar.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/wctype.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/wordexp.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/complex.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/picotls.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Installing /build/source/newlib/libc/include/bits/types/mbstate_t.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include/bits/types
Installing /build/source/build/picolibc.specs to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/lib
Installing /build/source/build/picolibcpp.specs to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/lib
Installing /build/source/build/picolibc.ld to /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/lib
Installing /build/source/build/picolibcpp.ld to /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/lib
Installing /build/source/build/picolibc.h to /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/include
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2
checking for references to /build/ in /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2...
patching script interpreter paths in /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2
stripping (with command strip and flags -S -p) in  /nix/store/2a2hxpszb758x7vmhv8j8l6i74zb2lhk-picolibc-1.8.9-2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev
checking for references to /build/ in /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev...
patching script interpreter paths in /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev
stripping (with command strip and flags -S -p) in  /nix/store/wl28y7mihvyvhmidvv41d83p0xn70zdh-picolibc-1.8.9-2-dev/lib
```
with

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537028`
Commit: `1d16fb66ffee4147e352e336f9498c708596763e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- picolibc
