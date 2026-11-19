From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rmint (aarch64-linux)
Date: Thu, 19 Nov 2026 22:51:23 +0000
Message-ID: <590646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590646
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build `rmlint` for `aarch64-linux`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5p9lync2pjfsqv8jv1gx296nm1r70qp8-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/yn0333sapxhijwgm2bn6v94hz2820lij-scons-nix-env.patch
patching file SConstruct
patch unexpectedly ends in middle of line
Hunk #1 succeeded at 187 with fuzz 1.
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
scons build flags: --without-gui PREFIX=/nix/store/ph153jlgb8zqx2hyv3yqxy1z91zdi8gq-rmlint-2.11.0
scons: Reading SConscript files ...
>> Using compiler: gcc
>> Using ar: ar
>> Using nm: nm
>> Using ranlib: ranlib
Checking whether the C compiler works... yes
Checking for git revision... (cached) fd20430e
Checking for pkg-config... yes
Checking for glib-2.0 >= 2.74... yes
Checking for gio-unix-2.0... yes
Checking for blkid... yes
Checking for json-glib-1.0... yes
Checking target arch... and OS... x86=0 x86_64=0 aarch64_le=1 apple=0 windows=0 cygwin=0
Checking whether _mm_crc32_u64 is declared... no
Checking whether __clang__ is declared... no
Checking whether __builtin_cpu_supports is available... no
Checking whether blkid_devno_to_wholedisk is declared... yes
Checking for existence of /sys/block... (cached) no
Checking for gelf_getchdr(0, 0) in C library libelf... yes
Checking for C type struct fiemap... yes
Checking for C header file sys/xattr.h... yes
Checking for C function getxattr()... yes
Checking for C function setxattr()... yes
Checking for C function removexattr()... yes
Checking for C function listxattr()... yes
Checking for C header file sys/xattr.h... yes
Checking for C function lgetxattr()... yes
Checking for C function lsetxattr()... yes
Checking for C function lremovexattr()... yes
Checking for C function llistxattr()... yes
Checking for C header file sys/extattr.h... no
Checking for C header file locale.h... yes
Checking for C header file libintl.h... yes
Checking for C header file linux/limits.h... yes
Checking whether posix_fadvise is declared... yes
Checking for C header file linux/btrfs.h... yes
Checking for C header file linux/fs.h... yes
Checking for C header file sys/utsname.h... yes
Checking for C header file sys/sysmacros.h... yes
Checking for C23 #embed support...yes
Using compiler optimisation -O2 (to change, run scons with O=<level>, or O=(release|debug)
Running with --jobs=32
Compiling BLAKE3 using AArch64 NEON
Building rmlint
scons: done reading SConscript files.
scons: Building targets ...
Generating lib/config.h
[94mCompiling [95m==> [93mlib/checksums/highwayhash.c[0m
[94mCompiling [95m==> [93mlib/hash-utility.c[0m
[94mCompiling [95m==> [93mlib/checksum.c[0m
[94mCompiling [95m==> [93mlib/md-scheduler.c[0m
[94mCompiling [95m==> [93mlib/traverse.c[0m
[94mCompiling [95m==> [93mlib/xattr.c[0m
[94mCompiling [95m==> [93mlib/formats.c[0m
[94mCompiling [95m==> [93mlib/rank.c[0m
[94mCompiling [95m==> [93mlib/cfg.c[0m
[94mCompiling [95m==> [93mlib/cmdline.c[0m
[94mCompiling [95m==> [93mlib/logger.c[0m
[94mCompiling [95m==> [93mlib/shredder.c[0m
[94mCompiling [95m==> [93msrc/rmlint.c[0m
[94mCompiling [95m==> [93mlib/utilities.c[0m
[94mCompiling [95m==> [93mlib/preprocess.c[0m
[94mCompiling [95m==> [93mlib/gui.c[0m
[94mCompiling [95m==> [93mlib/replay.c[0m
[94mCompiling [95m==> [93mlib/reflink.c[0m
[94mCompiling [95m==> [93mlib/hasher.c[0m
[94mCompiling [95m==> [93mlib/session.c[0m
[94mCompiling [95m==> [93mlib/file.c[0m
[94mCompiling [95m==> [93mlib/pathtricia.c[0m
[94mCompiling [95m==> [93mlib/treemerge.c[0m
[94mCompiling [95m==> [93mlib/checksums/metrohash128.c[0m
[94mCompiling [95m==> [93mlib/checksums/murmur3.c[0m
[94mCompiling [95m==> [93mlib/checksums/xxhash/xxhash.c[0m
[94mCompiling [95m==> [93mlib/checksums/blake2/blake2b-ref.c[0m
[94mCompiling [95m==> [93mlib/checksums/blake2/blake2bp-ref.c[0m
[94mCompiling [95m==> [93mlib/checksums/blake2/blake2s-ref.c[0m
[94mCompiling [95m==> [93mlib/checksums/blake2/blake2sp-ref.c[0m
[94mCompiling [95m==> [93mlib/checksums/blake2/blake2xb-ref.c[0m
[94mCompiling [95m==> [93mlib/checksums/blake2/blake2xs-ref.c[0m
[94mCompiling [95m==> [93mlib/checksums/blake3/blake3.c[0m
[94mCompiling [95m==> [93mlib/checksums/blake3/blake3_portable.c[0m
[94mCompiling [95m==> [93mlib/checksums/blake3/blake3_neon.c[0m
[94mCompiling [95m==> [93mlib/checksums/blake3/blake3_dispatch.c[0m
[94mCompiling [95m==> [93mlib/checksums/sha3/sha3.c[0m
[94mCompiling [95m==> [93mlib/formats/py.c[0m
[94mCompiling [95m==> [93mlib/formats/sh.c[0m
[94mCompiling [95m==> [93mlib/formats/_equal.c[0m
[94mCompiling [95m==> [93mlib/formats/csv.c[0m
[94mCompiling [95m==> [93mlib/formats/fdupes.c[0m
[94mCompiling [95m==> [93mlib/formats/json.c[0m
[94mCompiling [95m==> [93mlib/formats/null.c[0m
[94mCompiling [95m==> [93mlib/formats/pretty.c[0m
[94mCompiling [95m==> [93mlib/formats/progressbar.c[0m
[94mCompiling [95m==> [93mlib/formats/stats.c[0m
[94mCompiling [95m==> [93mlib/formats/summary.c[0m
[94mCompiling [95m==> [93mlib/formats/timestamp.c[0m
[94mCompiling [95m==> [93mlib/formats/uniques.c[0m
[94mCompiling [95m==> [93mlib/fts/fts.c[0m
Building manpage from rst...
In file included from [01m[K/nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/string.h:580[m[K,
                 from [01m[Klib/checksums/blake3/blake3.c:3[m[K:
In function ‘[01m[Kmemcpy[m[K’,
    inlined from ‘[01m[Kcompress_parents_parallel[m[K’ at [01m[Klib/checksums/blake3/blake3.c:243:5[m[K,
    inlined from ‘[01m[Kcompress_subtree_to_parent_node[m[K’ at [01m[Klib/checksums/blake3/blake3.c:376:9[m[K,
    inlined from ‘[01m[Kblake3_hasher_update_base[m[K’ at [01m[Klib/checksums/blake3/blake3.c:561:7[m[K,
    inlined from ‘[01m[Kblake3_hasher_update.part.0[m[K’ at [01m[Klib/checksums/blake3/blake3.c:588:3[m[K:
[01m[K/nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/bits/string_fortified.h:29:10:[m[K [01;31m[Kerror: [m[K‘[01m[K__builtin___memcpy_chk[m[K’ offset [64, 95] is out of the bounds [0, 64] of object ‘[01m[Kout_array[m[K’ with type ‘[01m[Kuint8_t[64][m[K’ {aka [m[K‘[01m[Kunsigned char[64][m[K’} [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Warray-bounds-Werror=array-bounds=]8;;[m[K]
   29 |   return [01;31m[K__builtin___memcpy_chk (__dest, __src, __len,[m[K
      |          [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   30 | [01;31m[K                                 __glibc_objsize0 (__dest))[m[K;
      |                                  [01;31m[K~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klib/checksums/blake3/blake3.c:[m[K In function ‘[01m[Kblake3_hasher_update.part.0[m[K’:
[01m[Klib/checksums/blake3/blake3.c:373:11:[m[K [01;36m[Knote: [m[K‘[01m[Kout_array[m[K’ declared here
  373 |   uint8_t [01;36m[Kout_array[m[K[MAX_SIMD_DEGREE_OR_2 * BLAKE3_OUT_LEN / 2];
      |           [01;36m[K^~~~~~~~~[m[K
In function ‘[01m[Kmemcpy[m[K’,
    inlined from ‘[01m[Kcompress_subtree_to_parent_node[m[K’ at [01m[Klib/checksums/blake3/blake3.c:377:5[m[K,
    inlined from ‘[01m[Kblake3_hasher_update_base[m[K’ at [01m[Klib/checksums/blake3/blake3.c:561:7[m[K,
    inlined from ‘[01m[Kblake3_hasher_update.part.0[m[K’ at [01m[Klib/checksums/blake3/blake3.c:588:3[m[K:
[01m[K/nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/bits/string_fortified.h:29:10:[m[K [01;31m[Kerror: [m[K‘[01m[K__builtin_memcpy[m[K’ forming offset [64, 95] is out of the bounds [0, 64] of object ‘[01m[Kout_array[m[K’ with type ‘[01m[Kuint8_t[64][m[K’ {aka [m[K‘[01m[Kunsigned char[64][m[K’} [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Warray-bounds-Werror=array-bounds=]8;;[m[K]
   29 |   return [01;31m[K__builtin___memcpy_chk (__dest, __src, __len,[m[K
      |          [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   30 | [01;31m[K                                 __glibc_objsize0 (__dest))[m[K;
      |                                  [01;31m[K~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klib/checksums/blake3/blake3.c:[m[K In function ‘[01m[Kblake3_hasher_update.part.0[m[K’:
[01m[Klib/checksums/blake3/blake3.c:373:11:[m[K [01;36m[Knote: [m[K‘[01m[Kout_array[m[K’ declared here
  373 |   uint8_t [01;36m[Kout_array[m[K[MAX_SIMD_DEGREE_OR_2 * BLAKE3_OUT_LEN / 2];
      |           [01;36m[K^~~~~~~~~[m[K
cc1: all warnings being treated as errors
scons: *** [lib/checksums/blake3/blake3.o] Error 1
scons: building terminated because of errors.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.11 (Zokor), 26.11.20261111.d4f25a3`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.35.6`
 - channels(lunik1): `""`
 - nixpkgs: `/nix/store/yxkqzvl5bf7knrh55lbl5xjxksq6ydmp-source`

### Notify maintainers

@aaschmid @k0ral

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
GitHub: https://github.com/NixOS/nixpkgs/issues/590646
