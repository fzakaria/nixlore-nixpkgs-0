From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: podofo on darwin
Date: Sun, 18 Oct 2026 17:09:07 +0000
Message-ID: <575667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575667
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

build podofo on aarch64-darwin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345337052

### Relevant log output
```console
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/vmn5zh6xnwiivvwd7mjckr176043wg12-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/d3vvcbp8xm199yzsxb10hj02ps9zk0px-podofo-1.1.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/d3vvcbp8xm199yzsxb10hj02ps9zk0px-podofo-1.1.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/d3vvcbp8xm199yzsxb10hj02ps9zk0px-podofo-1.1.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/d3vvcbp8xm199yzsxb10hj02ps9zk0px-podofo-1.1.2/share/doc/PoDoFo -DCMAKE_INSTALL_INFODIR=/nix/store/d3vvcbp8xm199yzsxb10hj02ps9zk0px-podofo-1.1.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/d3vvcbp8xm199yzsxb10hj02ps9zk0px-podofo-1.1.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/47q38l0ajasrlnhdmxxlmgah3xmlxnwz-podofo-1.1.2-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/d3vvcbp8xm199yzsxb10hj02ps9zk0px-podofo-1.1.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/d3vvcbp8xm199yzsxb10hj02ps9zk0px-podofo-1.1.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/d3vvcbp8xm199yzsxb10hj02ps9zk0px-podofo-1.1.2/lib -DCMAKE_STRIP=/nix/store/2yfrcmkvspsrjhj283gdawqp37aghxva-clang-wrapper-21.1.8/bin/strip -DCMAKE_RANLIB=/nix/store/2yfrcmkvspsrjhj283gdawqp37aghxva-clang-wrapper-21.1.8/bin/ranlib -DCMAKE_AR=/nix/store/2yfrcmkvspsrjhj283gdawqp37aghxva-clang-wrapper-21.1.8/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/d3vvcbp8xm199yzsxb10hj02ps9zk0px-podofo-1.1.2 -DPODOFO_BUILD_STATIC:BOOL=FALSE -DCMAKE_BUILD_WITH_INSTALL_NAME_DIR:BOOL=TRUE
-- The C compiler identification is Clang 21.1.8
-- The CXX compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/2yfrcmkvspsrjhj283gdawqp37aghxva-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/2yfrcmkvspsrjhj283gdawqp37aghxva-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
PoDoFo version: 1.1.2
PoDoFo SO version: 4
Host system: Darwin-25.6.0
C++ compiler ID: Clang
C++ compiler version: 21.1.8
CMake version: 4.4.2
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE) 
-- Binary output directory is "/nix/var/nix/builds/nix-38133-3445602832/source/build/target"
Will install libraries to /nix/store/d3vvcbp8xm199yzsxb10hj02ps9zk0px-podofo-1.1.2/lib
-- Found ZLIB: /nix/store/s0y18hp1bzr1vwrasdcrmvkj6py2izpi-zlib-1.3.2/lib/libz.dylib (found version "1.3.2")
Found zlib headers in /nix/store/jqxhgcps9gsyrvhpl68r3zccyvs26fvq-zlib-1.3.2-dev/include, library at /nix/store/s0y18hp1bzr1vwrasdcrmvkj6py2izpi-zlib-1.3.2/lib/libz.dylib
-- Found OpenSSL: /nix/store/w2nw8isfr6vaqw8yyg5kznpx1npd35ps-openssl-3.6.4/lib/libcrypto.dylib (found version "3.6.4")
Found OpenSSL headers in /nix/store/j98cg87pb9fyp25qc55qyxy6gc7z723v-openssl-3.6.4-dev/include, libraries at /nix/store/w2nw8isfr6vaqw8yyg5kznpx1npd35ps-openssl-3.6.4/lib/libssl.dylib;/nix/store/w2nw8isfr6vaqw8yyg5kznpx1npd35ps-openssl-3.6.4/lib/libcrypto.dylib
-- Found JPEG: /nix/store/8lbypfjd68nszdmnk8s4pbbxbmvxq0wn-libjpeg-turbo-3.1.4.1/lib/libjpeg.dylib (found version "62")
Found libjpeg headers in /nix/store/pkvpd7hf537cs9fvxqly8hgjzjjwc7jz-libjpeg-turbo-3.1.4.1-dev/include, library at /nix/store/8lbypfjd68nszdmnk8s4pbbxbmvxq0wn-libjpeg-turbo-3.1.4.1/lib/libjpeg.dylib
-- Found TIFF: /nix/store/mk8gkc0n7f250p9x47fxq1nw6n390zfp-libtiff-4.7.2-dev/lib/cmake/tiff (found version "4.7.2")
Found libtiff headers in /nix/store/mk8gkc0n7f250p9x47fxq1nw6n390zfp-libtiff-4.7.2-dev/include, library at optimized;/nix/store/7rzqbmww8i9mzwi57v6wccy66ihbjiwd-libtiff-4.7.2/lib/libtiff.6.3.0.dylib;debug;/nix/store/7rzqbmww8i9mzwi57v6wccy66ihbjiwd-libtiff-4.7.2/lib/libtiff.6.3.0.dylib
-- Found PNG: /nix/store/rjwrpb68xdb0rw9vp742rw7fa713jgnd-libpng-apng-1.6.58/lib/libpng.dylib (found version "1.6.58")
Found LibPng headers in /nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include;/nix/store/jqxhgcps9gsyrvhpl68r3zccyvs26fvq-zlib-1.3.2-dev/include, library at /nix/store/rjwrpb68xdb0rw9vp742rw7fa713jgnd-libpng-apng-1.6.58/lib/libpng.dylib;/nix/store/s0y18hp1bzr1vwrasdcrmvkj6py2izpi-zlib-1.3.2/lib/libz.dylib
-- Found Freetype: /nix/store/jm8q9dfpaxl1sax1ccvnyqz2flvg9zxn-freetype-2.14.3/lib/libfreetype.dylib (found version "2.14.3")
Found freetype library at /nix/store/jm8q9dfpaxl1sax1ccvnyqz2flvg9zxn-freetype-2.14.3/lib/libfreetype.dylib, headers /nix/store/fhccrzr0klzz2wxa8y1hp9s3c9504jj1-freetype-2.14.3-dev/include/freetype2
-- Found Fontconfig: /nix/store/6z5v2fgzzgzs6g3f1dxs27r7jq11qx32-fontconfig-2.18.3-lib/lib/libfontconfig.dylib (found version "2.18.3")
Found fontconfig headers in /nix/store/hqgmk9m1wqbswnvyy2f475grzw7jqvy9-fontconfig-2.18.3-dev/include, library at /nix/store/6z5v2fgzzgzs6g3f1dxs27r7jq11qx32-fontconfig-2.18.3-lib/lib/libfontconfig.dylib
-- Found LibXml2: /nix/store/flrdr2qx33ka42z1y2gxj6y2m4pfm5kw-libxml2-2.15.4/lib/libxml2.dylib (found version "2.15.4")
Found libxml2 library at /nix/store/flrdr2qx33ka42z1y2gxj6y2m4pfm5kw-libxml2-2.15.4/lib/libxml2.dylib, headers /nix/store/qzajihvk3g9wr5x6igc6a7g74iqzm7pz-libxml2-2.15.4-dev/include/libxml2;/nix/store/qzajihvk3g9wr5x6igc6a7g74iqzm7pz-libxml2-2.15.4-dev/include/libxml2
Building shared podofo library
-- Configuring done (10.7s)
-- Generating done (0.1s)
CMake Warning (unused-cli):
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /nix/var/nix/builds/nix-38133-3445602832/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j8 SHELL=/nix/store/lb6nd0iyy9x0bm7yfx2fkw0wbjllg4ic-bash-5.3p15/bin/bash
[  0%] Building CXX object test/common/CMakeFiles/podofo_test.dir/PdfTest.cpp.o
[  0%] Building CXX object 3rdparty/CMakeFiles/podofo_3rdparty.dir/chromium/pdfium/core/fxcodec/fax/faxmodule.cpp.o
[  1%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/absfont/absfont_afm.c.o
[  2%] Building CXX object 3rdparty/CMakeFiles/podofo_3rdparty.dir/chromium/pdfium/core/fxcodec/scanlinedecoder.cpp.o
[  2%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/CmsContext.cpp.o
[  2%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/absfont/absfont.c.o
[  2%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/absfont/absfont_compare.c.o
[  2%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/absfont/absfont_desc.c.o
[  3%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/absfont/absfont_draw.c.o
[  4%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/FontTrueTypeSubset.cpp.o
[  4%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/absfont/absfont_dump.c.o
[  5%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/absfont/absfont_metrics.c.o
[  5%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/FontUtilsAFDKO.cpp.o
[  5%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/absfont/absfont_path.c.o
[  6%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/cffread/cffread.c.o
[  6%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/cffwrite/cffwrite.c.o
[  7%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/cffwrite/cffwrite_charset.c.o
[  8%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/FreetypePrivate.cpp.o
[  8%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/ImageUtils.cpp.o
[  8%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/cffwrite/cffwrite_dict.c.o
[  8%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/JpegCommon.cpp.o
[  8%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/cffwrite/cffwrite_encoding.c.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/FontTrueTypeSubset.cpp:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/FontTrueTypeSubset.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfFontMetrics.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCMapEncoding.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfEncodingMap.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/FontUtilsAFDKO.cpp:10:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/FontUtilsAFDKO.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfFontMetrics.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCMapEncoding.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfEncodingMap.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
[  9%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/cffwrite/cffwrite_fdselect.c.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/test/common/PdfTest.cpp:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/test/common/PdfTest.h:17:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/podofo.h:29:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfArray.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDataContainer.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
[  9%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/cffwrite/cffwrite_sindex.c.o
[ 10%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/cffwrite/cffwrite_subr.c.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/ImageUtils.cpp:5:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/ImageUtils.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfColorSpaceFilter.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfColor.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfArray.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDataContainer.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
1 warning generated.
[ 11%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/OpenSSLInternal.cpp.o
1 warning generated.
[ 12%] Linking CXX static library ../../target/libpodofo_test.a
[ 12%] Built target podofo_test
[ 12%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/OpenSSLInternal_CmsDigest.cpp.o
[ 12%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/cffwrite/cffwrite_t2cstr.c.o
[ 13%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfDeclarationsPrivate.cpp.o
[ 14%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/cffwrite/cffwrite_varstore.c.o
[ 14%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/ctutil/ctutil.c.o
[ 14%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfDrawingOperations.cpp.o
1 warning generated.
[ 15%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/dynarr/dynarr.c.o
[ 15%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/nameread/nameread.c.o
[ 15%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/pstoken/pstoken.c.o
[ 16%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/sfntread/sfntread.c.o
[ 16%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/sha1/sha1.c.o
[ 17%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/support/canthappen.c.o
[ 18%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfEncodingPrivate.cpp.o
[ 18%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/support/fixed.c.o
[ 19%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/t1cstr/t1cstr.c.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfDeclarationsPrivate.cpp:24:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfTreeNode.h:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDocument.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfTrailer.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
[ 19%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/t1read/t1read.c.o
1 warning generated.
[ 19%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfFilter.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfDrawingOperations.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfDrawingOperations.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDictionary.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDataContainer.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
[ 19%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/t2cstr/t2cstr.c.o
[ 19%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfFilterFactory.cpp.o
[ 20%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/adobe/afdko/source/varread/varread.c.o
[ 20%] Building C object 3rdparty/CMakeFiles/podofo_3rdparty.dir/utf8proc/utf8proc.c.o
[ 21%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfFiltersImpl.cpp.o
1 warning generated.
[ 21%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfImmediateWriter.cpp.o
[ 22%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfObjectStreamParser.cpp.o
[ 23%] Linking CXX static library ../target/libpodofo_3rdparty.a
[ 23%] Built target podofo_3rdparty
[ 23%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfParser.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfFilterFactory.cpp:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDictionary.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDataContainer.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
[ 24%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfParserObject.cpp.o
[ 24%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfStandard14FontData.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfImmediateWriter.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfImmediateWriter.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfWriter.h:10:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfIndirectObjectList.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfObjectStreamParser.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfObjectStreamParser.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfParserObject.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfFiltersImpl.cpp:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDictionary.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDataContainer.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
1 warning generated.
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfParser.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfParser.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfIndirectObjectList.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
[ 25%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfStandard14FontFiles.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfParserObject.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfParserObject.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
1 warning generated.
[ 25%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfStreamedObjectStream.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfStandard14FontData.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfStandard14FontData.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfFontMetricsStandard14.h:10:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfFontMetrics.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCMapEncoding.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfEncodingMap.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfStandard14FontFiles.cpp:2:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfStandard14FontData.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfFontMetricsStandard14.h:10:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfFontMetrics.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCMapEncoding.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfEncodingMap.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfStreamedObjectStream.cpp:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDocument.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfTrailer.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
1 warning generated.
[ 25%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfWriter.cpp.o
1 warning generated.
[ 26%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfXRef.cpp.o
1 warning generated.
1 warning generated.
1 warning generated.
[ 26%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfXRefEntry.cpp.o
[ 26%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfXRefStreamParserObject.cpp.o
[ 27%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/PdfXRefStream.cpp.o
1 warning generated.
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfWriter.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfWriter.h:10:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfIndirectObjectList.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
[ 28%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/SASLprep.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfXRef.cpp:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfWriter.h:10:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfIndirectObjectList.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
1 warning generated.
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfXRefStreamParserObject.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfXRefStreamParserObject.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfParserObject.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
[ 28%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/XMPUtils.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfXRefStream.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfXRefStream.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfArray.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDataContainer.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
1 warning generated.
[ 28%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/XMPUtilsData.cpp.o
[ 29%] Building CXX object src/podofo/private/CMakeFiles/podofo_private.dir/XmlUtils.cpp.o
1 warning generated.
1 warning generated.
1 warning generated.
1 warning generated.
[ 29%] Linking CXX static library ../../../target/libpodofo_private.a
[ 29%] Built target podofo_private
[ 29%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfAction.cpp.o
[ 30%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfAnnotationCollection.cpp.o
[ 30%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfAnnotation_Types.cpp.o
[ 31%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfAcroForm.cpp.o
[ 31%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfAnnotationActionBase.cpp.o
[ 32%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfAnnotation.cpp.o
[ 32%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfAnnotationWidget.cpp.o
[ 33%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfArray.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfArray.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfArray.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDataContainer.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationWidget.cpp:5:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationWidget.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationActionBase.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation.cpp:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation_Types.cpp:5:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation_Types.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationActionBase.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAction.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAction.h:10:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationActionBase.cpp:5:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationActionBase.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationCollection.cpp:5:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationCollection.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAcroForm.cpp:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAcroForm.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfField.h:12:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationWidget.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationActionBase.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
1 warning generated.
[ 33%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfBaseDataTypes.cpp.o
1 warning generated.
[ 34%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfButton.cpp.o
1 warning generated.
1 warning generated.
[ 34%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfCIDToGIDMap.cpp.o
[ 35%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfCMapEncoding.cpp.o
1 warning generated.
[ 35%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfCanvas.cpp.o
1 warning generated.
[ 36%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfCanvasInputDevice.cpp.o
1 warning generated.
[ 36%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfCatalog.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfButton.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfButton.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfField.h:12:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationWidget.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationActionBase.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCIDToGIDMap.cpp:5:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCIDToGIDMap.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCMapEncoding.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCMapEncoding.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfEncodingMap.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfBaseDataTypes.cpp:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDictionary.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDataContainer.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCanvas.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCanvas.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfResources.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
1 warning generated.
1 warning generated.
[ 36%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfCharCodeMap.cpp.o
[ 37%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfCheckBox.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCatalog.cpp:5:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCatalog.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCanvasInputDevice.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCanvas.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfResources.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
1 warning generated.
[ 37%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfChoiceField.cpp.o
1 warning generated.
[ 38%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfColor.cpp.o
1 warning generated.
[ 38%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfColorSpace.cpp.o
1 warning generated.
[ 39%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfColorSpaceFilter.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCheckBox.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCheckBox.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfButton.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfField.h:12:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationWidget.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationActionBase.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
1 warning generated.
[ 39%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfComboBox.cpp.o
1 warning generated.
[ 39%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfCommon.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfChoiceField.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfChoiceField.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfField.h:12:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationWidget.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationActionBase.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfColor.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfColor.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfArray.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDataContainer.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfColorSpace.cpp:5:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfColorSpace.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfColorSpaceFilter.cpp:5:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfColorSpaceFilter.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfColor.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfArray.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfDataContainer.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfColor.cpp:5:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/private/PdfDeclarationsPrivate.h:360:18: error: 'from_chars' is unavailable: introduced in macOS 26.0
  360 |         if (std::from_chars(str.data(), str.data() + str.size(), val, fmt).ec == std::errc())
      |                  ^
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfColor.cpp:529:20: note: in instantiation of function template specialization 'utls::TryParse<double, void>' requested here
  529 |         if (!utls::TryParse(name.substr(1), grayVal))
      |                    ^
/nix/store/9z187ss3liak3pngakax2ip7nb1dc7z5-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__charconv/from_chars_floating_point.h:63:1: note: 'from_chars' has been explicitly marked unavailable here
   63 | from_chars(const char* __first, const char* __last, double& __value, chars_format __fmt = chars_format::general) {
      | ^
1 warning generated.
1 warning and 1 error generated.
make[2]: *** [src/podofo/CMakeFiles/podofo_shared.dir/build.make:331: src/podofo/CMakeFiles/podofo_shared.dir/main/PdfColor.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 40%] Building CXX object src/podofo/CMakeFiles/podofo_shared.dir/main/PdfContentStreamReader.cpp.o
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfComboBox.cpp:6:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfComboBox.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfChoiceField.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfField.h:12:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationWidget.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotationActionBase.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfAnnotation.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
1 warning generated.
1 warning generated.
1 warning generated.
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfCommon.cpp:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfFontManager.h:10:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfFont.h:12:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfEncoding.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfEncodingMap.h:9:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfContentStreamReader.cpp:5:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfContentStreamReader.h:7:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfXObject.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfElement.h:8:
In file included from /nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObject.h:9:
/nix/var/nix/builds/nix-38133-3445602832/source/src/podofo/main/PdfObjectStream.h:97:13: warning: virtual method '~PdfObjectStream' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
   97 |     virtual ~PdfObjectStream();
      |             ^
1 warning generated.
1 warning generated.
1 warning generated.
make[1]: *** [CMakeFiles/Makefile2:347: src/podofo/CMakeFiles/podofo_shared.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```
### Additional context

_No response_

### System metadata

Not Applicable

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575667
