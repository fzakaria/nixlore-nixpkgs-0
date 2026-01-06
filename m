From: "Draculestein" <Draculestein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: epsonscan2
Date: Tue, 06 Jan 2026 17:29:15 +0000
Message-ID: <477500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477500
X-GitHub-Login: Draculestein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Add `pkgs.epsonscan2` to `hardware.sane.extraBackends`.
2. Build the system with the latest unstable

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317834331

### Relevant log output

```console
[ 55%] [32mBuilding C object src/Controller/CMakeFiles/epsonscan2.dir/__/__/thirdparty/zlib/deflate.c.o[0m
[01m[K/build/source/thirdparty/zlib/infback.c:[m[K In function '[01m[KinflateBackEnd[m[K':
[01m[K/build/source/thirdparty/zlib/infback.c:631:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  631 | int ZEXPORT [01;35m[KinflateBackEnd[m[K(strm)
      |             [01;35m[K^~~~~~~~~~~~~~[m[K
[ 55%] [32mBuilding C object src/Controller/CMakeFiles/epsonscan2.dir/__/__/thirdparty/zlib/gzlib.c.o[0m
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[K_tr_init[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:379:20:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  379 | void ZLIB_INTERNAL [01;35m[K_tr_init[m[K(s)
      |                    [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Kinit_block[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:407:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  407 | local void [01;35m[Kinit_block[m[K(s)
      |            [01;35m[K^~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Kpqdownheap[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:451:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  451 | local void [01;35m[Kpqdownheap[m[K(s, tree, k)
      |            [01;35m[K^~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Kgen_bitlen[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:486:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  486 | local void [01;35m[Kgen_bitlen[m[K(s, desc)
      |            [01;35m[K^~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Kgen_codes[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:572:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  572 | local void [01;35m[Kgen_codes[m[K (tree, max_code, bl_count)
      |            [01;35m[K^~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Kbuild_tree[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:615:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  615 | local void [01;35m[Kbuild_tree[m[K(s, desc)
      |            [01;35m[K^~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Kscan_tree[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:703:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  703 | local void [01;35m[Kscan_tree[m[K (s, tree, max_code)
      |            [01;35m[K^~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Ksend_tree[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:748:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  748 | local void [01;35m[Ksend_tree[m[K (s, tree, max_code)
      |            [01;35m[K^~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Kbuild_bl_tree[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:799:11:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  799 | local int [01;35m[Kbuild_bl_tree[m[K(s)
      |           [01;35m[K^~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Ksend_all_trees[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:834:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  834 | local void [01;35m[Ksend_all_trees[m[K(s, lcodes, dcodes, blcodes)
      |            [01;35m[K^~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[K_tr_stored_block[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:863:20:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  863 | void ZLIB_INTERNAL [01;35m[K_tr_stored_block[m[K(s, buf, stored_len, last)
      |                    [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[K_tr_flush_bits[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:886:20:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  886 | void ZLIB_INTERNAL [01;35m[K_tr_flush_bits[m[K(s)
      |                    [01;35m[K^~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[K_tr_align[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:896:20:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  896 | void ZLIB_INTERNAL [01;35m[K_tr_align[m[K(s)
      |                    [01;35m[K^~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[K_tr_flush_block[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:911:20:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  911 | void ZLIB_INTERNAL [01;35m[K_tr_flush_block[m[K(s, buf, stored_len, last)
      |                    [01;35m[K^~~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[K_tr_tally[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:1014:19:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1014 | int ZLIB_INTERNAL [01;35m[K_tr_tally[m[K (s, dist, lc)
      |                   [01;35m[K^~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/zutil.c:[m[K In function '[01m[KzError[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Kcompress_block[m[K':
[01m[K/build/source/thirdparty/zlib/zutil.c:133:22:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  133 | const char * ZEXPORT [01;35m[KzError[m[K(err)
      |                      [01;35m[K^~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:1064:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1064 | local void [01;35m[Kcompress_block[m[K(s, ltree, dtree)
      |            [01;35m[K^~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/zutil.c:[m[K In function '[01m[Kzcalloc[m[K':
[01m[K/build/source/thirdparty/zlib/zutil.c:305:22:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  305 | voidpf ZLIB_INTERNAL [01;35m[Kzcalloc[m[K (opaque, items, size)
      |                      [01;35m[K^~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/zutil.c:[m[K In function '[01m[Kzcfree[m[K':
[01m[K/build/source/thirdparty/zlib/zutil.c:315:20:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  315 | void ZLIB_INTERNAL [01;35m[Kzcfree[m[K (opaque, ptr)
      |                    [01;35m[K^~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Kdetect_data_type[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:1124:11:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1124 | local int [01;35m[Kdetect_data_type[m[K(s)
      |           [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Kbi_reverse[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:1158:16:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1158 | local unsigned [01;35m[Kbi_reverse[m[K(code, len)
      |                [01;35m[K^~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Kbi_flush[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:1173:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1173 | local void [01;35m[Kbi_flush[m[K(s)
      |            [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/trees.c:[m[K In function '[01m[Kbi_windup[m[K':
[01m[K/build/source/thirdparty/zlib/trees.c:1190:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1190 | local void [01;35m[Kbi_windup[m[K(s)
      |            [01;35m[K^~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/compress.c:[m[K In function '[01m[Kcompress2[m[K':
[01m[K/build/source/thirdparty/zlib/compress.c:22:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
   22 | int ZEXPORT [01;35m[Kcompress2[m[K (dest, destLen, source, sourceLen, level)
      |             [01;35m[K^~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/compress.c:[m[K In function '[01m[Kcompress[m[K':
[01m[K/build/source/thirdparty/zlib/compress.c:68:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
   68 | int ZEXPORT [01;35m[Kcompress[m[K (dest, destLen, source, sourceLen)
      |             [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/compress.c:[m[K In function '[01m[KcompressBound[m[K':
[01m[K/build/source/thirdparty/zlib/compress.c:81:15:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
   81 | uLong ZEXPORT [01;35m[KcompressBound[m[K (sourceLen)
      |               [01;35m[K^~~~~~~~~~~~~[m[K
[ 55%] [32mBuilding C object src/Controller/CMakeFiles/epsonscan2.dir/__/__/thirdparty/zlib/gzwrite.c.o[0m
[ 55%] [32mBuilding C object src/Controller/CMakeFiles/epsonscan2.dir/__/__/thirdparty/zlib/inffast.c.o[0m
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[Kslide_hash[m[K':
[ 56%] [32mBuilding C object src/Controller/CMakeFiles/epsonscan2.dir/__/__/thirdparty/zlib/inftrees.c.o[0m
[01m[K/build/source/thirdparty/zlib/deflate.c:201:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  201 | local void [01;35m[Kslide_hash[m[K(s)
      |            [01;35m[K^~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateInit_[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:228:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  228 | int ZEXPORT [01;35m[KdeflateInit_[m[K(strm, level, version, stream_size)
      |             [01;35m[K^~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateInit2_[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:240:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  240 | int ZEXPORT [01;35m[KdeflateInit2_[m[K(strm, level, method, windowBits, memLevel, strategy,
      |             [01;35m[K^~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateStateCheck[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:353:11:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  353 | local int [01;35m[KdeflateStateCheck[m[K (strm)
      |           [01;35m[K^~~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateSetDictionary[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:376:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  376 | int ZEXPORT [01;35m[KdeflateSetDictionary[m[K (strm, dictionary, dictLength)
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateGetDictionary[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:445:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  445 | int ZEXPORT [01;35m[KdeflateGetDictionary[m[K (strm, dictionary, dictLength)
      |             [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateResetKeep[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:467:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  467 | int ZEXPORT [01;35m[KdeflateResetKeep[m[K (strm)
      |             [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateReset[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:505:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  505 | int ZEXPORT [01;35m[KdeflateReset[m[K (strm)
      |             [01;35m[K^~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateSetHeader[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:517:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  517 | int ZEXPORT [01;35m[KdeflateSetHeader[m[K (strm, head)
      |             [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflatePending[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:528:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  528 | int ZEXPORT [01;35m[KdeflatePending[m[K (strm, pending, bits)
      |             [01;35m[K^~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflatePrime[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:542:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  542 | int ZEXPORT [01;35m[KdeflatePrime[m[K (strm, bits, value)
      |             [01;35m[K^~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateParams[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:568:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  568 | int ZEXPORT [01;35m[KdeflateParams[m[K(strm, level, strategy)
      |             [01;35m[K^~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateTune[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:617:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  617 | int ZEXPORT [01;35m[KdeflateTune[m[K(strm, good_length, max_lazy, nice_length, max_chain)
      |             [01;35m[K^~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateBound[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:652:15:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  652 | uLong ZEXPORT [01;35m[KdeflateBound[m[K(strm, sourceLen)
      |               [01;35m[K^~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KputShortMSB[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:716:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  716 | local void [01;35m[KputShortMSB[m[K (s, b)
      |            [01;35m[K^~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[Kflush_pending[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:730:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  730 | local void [01;35m[Kflush_pending[m[K(strm)
      |            [01;35m[K^~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[Kdeflate[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:763:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  763 | int ZEXPORT [01;35m[Kdeflate[m[K (strm, flush)
      |             [01;35m[K^~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateEnd[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:1076:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1076 | int ZEXPORT [01;35m[KdeflateEnd[m[K (strm)
      |             [01;35m[K^~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[KdeflateCopy[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:1102:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1102 | int ZEXPORT [01;35m[KdeflateCopy[m[K (dest, source)
      |             [01;35m[K^~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[Kread_buf[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:1164:16:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1164 | local unsigned [01;35m[Kread_buf[m[K(strm, buf, size)
      |                [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[Klm_init[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:1194:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1194 | local void [01;35m[Klm_init[m[K (s)
      |            [01;35m[K^~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[Klongest_match[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:1236:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1236 | local uInt [01;35m[Klongest_match[m[K(s, cur_match)
      |            [01;35m[K^~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[Kfill_window[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:1482:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1482 | local void [01;35m[Kfill_window[m[K(s)
      |            [01;35m[K^~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[Kdeflate_stored[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:1643:19:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1643 | local block_state [01;35m[Kdeflate_stored[m[K(s, flush)
      |                   [01;35m[K^~~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[Kdeflate_fast[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:1824:19:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1824 | local block_state [01;35m[Kdeflate_fast[m[K(s, flush)
      |                   [01;35m[K^~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[Kdeflate_slow[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:1926:19:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 1926 | local block_state [01;35m[Kdeflate_slow[m[K(s, flush)
      |                   [01;35m[K^~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[Kdeflate_rle[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgz_reset[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:76:12:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
   76 | local void [01;35m[Kgz_reset[m[K(state)
      |            [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgz_open[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:92:14:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
   92 | local gzFile [01;35m[Kgz_open[m[K(path, fd, mode)
      |              [01;35m[K^~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:2057:19:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 2057 | local block_state [01;35m[Kdeflate_rle[m[K(s, flush)
      |                   [01;35m[K^~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgzopen[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:271:16:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  271 | gzFile ZEXPORT [01;35m[Kgzopen[m[K(path, mode)
      |                [01;35m[K^~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgzopen64[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:279:16:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  279 | gzFile ZEXPORT [01;35m[Kgzopen64[m[K(path, mode)
      |                [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgzdopen[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:287:16:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  287 | gzFile ZEXPORT [01;35m[Kgzdopen[m[K(fd, mode)
      |                [01;35m[K^~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgzbuffer[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:317:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  317 | int ZEXPORT [01;35m[Kgzbuffer[m[K(file, size)
      |             [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgzrewind[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:344:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  344 | int ZEXPORT [01;35m[Kgzrewind[m[K(file)
      |             [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgzseek64[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:367:19:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  367 | z_off64_t ZEXPORT [01;35m[Kgzseek64[m[K(file, offset, whence)
      |                   [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgzseek[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:444:17:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  444 | z_off_t ZEXPORT [01;35m[Kgzseek[m[K(file, offset, whence)
      |                 [01;35m[K^~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgztell64[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:456:19:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  456 | z_off64_t ZEXPORT [01;35m[Kgztell64[m[K(file)
      |                   [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgztell[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:473:17:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  473 | z_off_t ZEXPORT [01;35m[Kgztell[m[K(file)
      |                 [01;35m[K^~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgzoffset64[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:483:19:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  483 | z_off64_t ZEXPORT [01;35m[Kgzoffset64[m[K(file)
      |                   [01;35m[K^~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgzoffset[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:506:17:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  506 | z_off_t ZEXPORT [01;35m[Kgzoffset[m[K(file)
      |                 [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgzeof[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:516:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  516 | int ZEXPORT [01;35m[Kgzeof[m[K(file)
      |             [01;35m[K^~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgzerror[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:533:22:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  533 | const char * ZEXPORT [01;35m[Kgzerror[m[K(file, errnum)
      |                      [01;35m[K^~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgzclearerr[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:554:14:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  554 | void ZEXPORT [01;35m[Kgzclearerr[m[K(file)
      |              [01;35m[K^~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/deflate.c:[m[K In function '[01m[Kdeflate_huff[m[K':
[01m[K/build/source/thirdparty/zlib/deflate.c:2130:19:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
 2130 | local block_state [01;35m[Kdeflate_huff[m[K(s, flush)
      |                   [01;35m[K^~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzlib.c:[m[K In function '[01m[Kgz_error[m[K':
[01m[K/build/source/thirdparty/zlib/gzlib.c:580:20:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  580 | void ZLIB_INTERNAL [01;35m[Kgz_error[m[K(state, err, msg)
      |                    [01;35m[K^~~~~~~~[m[K
[ 56%] [32mBuilding C object src/Controller/CMakeFiles/epsonscan2.dir/__/__/thirdparty/zlib/uncompr.c.o[0m
[ 56%] [32mBuilding C object src/Controller/CMakeFiles/epsonscan2.dir/__/__/thirdparty/sha1/sha1.c.o[0m
[01m[K/build/source/thirdparty/zlib/inffast.c:[m[K In function '[01m[Kinflate_fast[m[K':
[01m[K/build/source/thirdparty/zlib/inffast.c:50:20:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
   50 | void ZLIB_INTERNAL [01;35m[Kinflate_fast[m[K(strm, start)
      |                    [01;35m[K^~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzwrite.c:[m[K In function '[01m[Kgz_init[m[K':
[01m[K/build/source/thirdparty/zlib/gzwrite.c:18:11:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
   18 | local int [01;35m[Kgz_init[m[K(state)
      |           [01;35m[K^~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzwrite.c:[m[K In function '[01m[Kgz_comp[m[K':
[01m[K/build/source/thirdparty/zlib/gzwrite.c:74:11:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
   74 | local int [01;35m[Kgz_comp[m[K(state, flush)
      |           [01;35m[K^~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzwrite.c:[m[K In function '[01m[Kgz_zero[m[K':
[01m[K/build/source/thirdparty/zlib/gzwrite.c:146:11:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  146 | local int [01;35m[Kgz_zero[m[K(state, len)
      |           [01;35m[K^~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzwrite.c:[m[K In function '[01m[Kgz_write[m[K':
[01m[K/build/source/thirdparty/zlib/gzwrite.c:179:16:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  179 | local z_size_t [01;35m[Kgz_write[m[K(state, buf, len)
      |                [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzwrite.c:[m[K In function '[01m[Kgzwrite[m[K':
[01m[K/build/source/thirdparty/zlib/gzwrite.c:247:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  247 | int ZEXPORT [01;35m[Kgzwrite[m[K(file, buf, len)
      |             [01;35m[K^~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzwrite.c:[m[K In function '[01m[Kgzfwrite[m[K':
[01m[K/build/source/thirdparty/zlib/gzwrite.c:275:18:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  275 | z_size_t ZEXPORT [01;35m[Kgzfwrite[m[K(buf, size, nitems, file)
      |                  [01;35m[K^~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzwrite.c:[m[K In function '[01m[Kgzputc[m[K':
[01m[K/build/source/thirdparty/zlib/gzwrite.c:305:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  305 | int ZEXPORT [01;35m[Kgzputc[m[K(file, c)
      |             [01;35m[K^~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzwrite.c:[m[K In function '[01m[Kgzputs[m[K':
[01m[K/build/source/thirdparty/zlib/gzwrite.c:353:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  353 | int ZEXPORT [01;35m[Kgzputs[m[K(file, str)
      |             [01;35m[K^~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzwrite.c:[m[K In function '[01m[Kgzflush[m[K':
[01m[K/build/source/thirdparty/zlib/gzwrite.c:554:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  554 | int ZEXPORT [01;35m[Kgzflush[m[K(file, flush)
      |             [01;35m[K^~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzwrite.c:[m[K In function '[01m[Kgzsetparams[m[K':
[01m[K/build/source/thirdparty/zlib/gzwrite.c:586:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  586 | int ZEXPORT [01;35m[Kgzsetparams[m[K(file, level, strategy)
      |             [01;35m[K^~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/gzwrite.c:[m[K In function '[01m[Kgzclose_w[m[K':
[01m[K/build/source/thirdparty/zlib/gzwrite.c:628:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
  628 | int ZEXPORT [01;35m[Kgzclose_w[m[K(file)
      |             [01;35m[K^~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/inftrees.c:[m[K In function '[01m[Kinflate_table[m[K':
[01m[K/build/source/thirdparty/zlib/inftrees.c:32:19:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
   32 | int ZLIB_INTERNAL [01;35m[Kinflate_table[m[K(type, lens, codes, table, bits, work)
      |                   [01;35m[K^~~~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/uncompr.c:[m[K In function '[01m[Kuncompress2[m[K':
[01m[K/build/source/thirdparty/zlib/uncompr.c:27:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
   27 | int ZEXPORT [01;35m[Kuncompress2[m[K (dest, destLen, source, sourceLen)
      |             [01;35m[K^~~~~~~~~~~[m[K
[01m[K/build/source/thirdparty/zlib/uncompr.c:[m[K In function '[01m[Kuncompress[m[K':
[01m[K/build/source/thirdparty/zlib/uncompr.c:86:13:[m[K [01;35m[Kwarning: [m[Kold-style function definition [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition]8;;[m[K]
   86 | int ZEXPORT [01;35m[Kuncompress[m[K (dest, destLen, source, sourceLen)
      |             [01;35m[K^~~~~~~~~~[m[K
[ 57%] [1m[32mLinking CXX shared library /tmp/build/libepsonscan2.so[0m
[ 57%] Built target epsonscan2
make: *** [Makefile:136: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251225.3e2499d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/0lc6kbmhkqk8vmgflpn2n1d1qb3vl2f5-source`

### Notify maintainers

@james-atkins 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477500
