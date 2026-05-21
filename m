From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vips (on darwin)
Date: Thu, 21 May 2026 12:38:22 +0000
Message-ID: <522639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522639
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Found during build of Sharkey, which indirectly depends on vips. Fails on aarch64-darwin and x86_64-darwin.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/329526454

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/wx4ldk4rdwrvqqp0nx1inh1dl05bvilr-source
source root is source
Running phase: patchPhase
patching script interpreter paths in .
./cplusplus/gen-operators.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/j5pq82wa3azbpj1wnbjk9hhysqrhmh8c-python3-3.13.13-env/bin/python3"
./test/test_formats.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
./test/test_seq.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
./test/test_token.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
./test/test_thumbnail.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
./test/test_cli.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
./test/test_descriptors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
./test/test_connections.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
./test/test_threading.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
./test/test_stall.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
./test/test_keep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
./libvips/foreign/libnsgif/update.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/bash"
./libvips/colour/wrap-profiles.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/bash"
./examples/vipsprofile: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/j5pq82wa3azbpj1wnbjk9hhysqrhmh8c-python3-3.13.13-env/bin/python3"
./doc/check-sections.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/j5pq82wa3azbpj1wnbjk9hhysqrhmh8c-python3-3.13.13-env/bin/python3"
./doc/fixup-gir-for-doc.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/j5pq82wa3azbpj1wnbjk9hhysqrhmh8c-python3-3.13.13-env/bin/python3"
./doc/gen-function-list.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/j5pq82wa3azbpj1wnbjk9hhysqrhmh8c-python3-3.13.13-env/bin/python3"
./fuzz/test_fuzz.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/sh"
./fuzz/oss_fuzz_build.sh: interpreter directive changed from "#!/bin/bash -eu" to "/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/bash -eu"
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/n2cwgr7gxhqwsl053l2yf6ari5zy3znw-vips-8.18.2 --libdir=/nix/store/n2cwgr7gxhqwsl053l2yf6ari5zy3znw-vips-8.18.2/lib --libexecdir=/nix/store/n2cwgr7gxhqwsl053l2yf6ari5zy3znw-vips-8.18.2/libexec --bindir=/nix/store/ak81z1kszlzg2s8s28g6lwj623r7wq3i-vips-8.18.2-bin/bin --sbindir=/nix/store/ak81z1kszlzg2s8s28g6lwj623r7wq3i-vips-8.18.2-bin/sbin --includedir=/nix/store/4hpxdps3srggmxss0xgkq6yq42hjcvlq-vips-8.18.2-dev/include --mandir=/nix/store/f7xvk4fppmg03wkxvd67pjz6mjih8paz-vips-8.18.2-man/share/man --infodir=/nix/store/ak81z1kszlzg2s8s28g6lwj623r7wq3i-vips-8.18.2-bin/share/info --localedir=/nix/store/n2cwgr7gxhqwsl053l2yf6ari5zy3znw-vips-8.18.2/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dpdfium=disabled -Dnifti=disabled -Dspng=disabled -Dintrospection=enabled
The Meson build system
Version: 1.10.2
Source dir: /nix/var/nix/builds/nix-91770-4186612799/source
Build dir: /nix/var/nix/builds/nix-91770-4186612799/source/build
Build type: native build
Project name: vips
Project version: 8.18.2
C compiler for the host machine: clang (clang 21.1.8 "clang version 21.1.8")
C linker for the host machine: clang ld64 956.6
C++ compiler for the host machine: clang++ (clang 21.1.8 "clang version 21.1.8")
C++ linker for the host machine: clang++ ld64 956.6
Host machine cpu family: aarch64
Host machine cpu: aarch64
Compiler for C supports arguments -Werror=pointer-arith: YES 
Found pkg-config: YES (/nix/store/lzrwr375jqhhbca116kja96xf1md83l8-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency glib-2.0 found: YES 2.88.1
Run-time dependency gio-2.0 found: YES 2.88.1
Run-time dependency gobject-2.0 found: YES 2.88.1
Run-time dependency gmodule-no-export-2.0 found: YES 2.88.1
Run-time dependency expat found: YES 2.8.0
Run-time dependency threads found: YES
Library m found: YES
Compiler for C supports link arguments -Wl,-z,nodelete: NO 
Compiler for C supports function attribute visibility:hidden: YES 
Checking if "Has vector arithmetic" with dependency -lm compiles: YES 
Checking if "Has signed constants in vector templates" with dependency -lm compiles: YES 
Checking if "Has target_clones attribute" runs: DID NOT COMPILE
Checking for function "_aligned_malloc" : NO 
Checking for function "posix_memalign" : YES 
Checking for function "memalign" : NO 
Checking for function "pthread_setattr_default_np" with dependency threads: NO 
Run-time dependency zlib found: YES 1.3.2
Run-time dependency libarchive found: YES 3.8.7
Run-time dependency fftw3 found: YES 3.3.10
Run-time dependency magickcore found: YES 7.1.2
Checking for function "ImportImagePixels" with dependency MagickCore: YES 
Checking for function "ImagesToBlob" with dependency MagickCore: YES 
Run-time dependency cfitsio found: YES 4.6.4
Run-time dependency imagequant found: YES 4.1.0
Run-time dependency cgif found: YES 0.5.3
Fetching value of define "CGIF_ATTR_NO_LOOP" with dependency cgif: (1uL << 4) 
Fetching value of define "CGIF_FRAME_ATTR_INTERLACED" with dependency cgif: (1uL << 3) 
Fetching value of define "CGIF_GEN_KEEP_IDENT_FRAMES" with dependency cgif: (1uL << 0) 
Run-time dependency libexif found: YES 0.6.26
Has header "exif-data.h" with dependency libexif: NO 
Run-time dependency libjpeg found: YES 3.1.4
Checking for function "jpeg_c_bool_param_supported" with dependency libjpeg: NO 
Run-time dependency libuhdr found: YES 1.4.0
Run-time dependency libpng found: YES 1.6.56
Checking for function "png_set_chunk_malloc_max" with dependency libpng: YES 
Run-time dependency libwebp found: YES 1.6.0
Run-time dependency libwebpmux found: YES 1.6.0
Run-time dependency libwebpdemux found: YES 1.6.0
Run-time dependency pangocairo found: YES 1.57.1
Run-time dependency pangoft2 found: YES 1.57.1
Run-time dependency fontconfig found: YES 2.17.1
Run-time dependency libtiff-4 found: YES 4.7.1
Fetching value of define "COMPRESSION_WEBP" with dependency libtiff-4: 50001 
Checking for function "TIFFOpenOptionsAlloc" with dependency libtiff-4: YES 
Checking for function "TIFFOpenOptionsSetMaxCumulatedMemAlloc" with dependency libtiff-4: YES 
Run-time dependency librsvg-2.0 found: YES 2.62.1
Run-time dependency cairo found: YES 1.18.4
Checking for type "CAIRO_FORMAT_RGBA128F" with dependency cairo: YES 
Run-time dependency openslide found: YES 4.0.0
Checking for function "openslide_get_icc_profile_size" with dependency openslide: YES 
Checking for function "openslide_cache_create" with dependency openslide: YES 
Run-time dependency matio found: YES 1.5.29
Run-time dependency lcms2 found: YES 2.18
Run-time dependency openexr found: YES 3.4.10
Run-time dependency libraw_r found: YES 0.22.1
Run-time dependency libopenjp2 found: YES 2.5.4
Run-time dependency libhwy found: YES 1.3.0
Dependency pdfium skipped: feature pdfium disabled
Run-time dependency libheif found: YES 1.21.2
Checking for function "heif_encoder_parameter_get_valid_integer_values" with dependency libheif: YES 
Checking whether type "struct heif_encoding_options" has member "output_nclx_profile" with dependency libheif: YES 
Checking whether type "struct heif_encoding_options" has member "image_orientation" with dependency libheif: YES 
Checking for function "heif_get_disabled_security_limits" with dependency libheif: YES 
Checking whether type "struct heif_security_limits" has member "max_total_memory" with dependency libheif: YES 
Run-time dependency libjxl found: YES 0.11.2
Run-time dependency libjxl_threads found: YES 0.11.2
Run-time dependency poppler-glib found: YES 25.10.0
Run-time dependency niftiio found: NO (tried pkgconfig)
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency nifti found: NO (tried cmake)
Has header "sys/file.h" : YES 
Has header "sys/param.h" : YES 
Has header "sys/mman.h" : YES 
Has header "unistd.h" : YES 
Has header "io.h" : NO 
Has header "direct.h" : NO 
Checking for function "ngettext" : YES 
Checking for function "bind_textdomain_codeset" : YES 
Configuring config.h using configuration
Program g-ir-scanner found: YES (/nix/store/snxn8l0092bigf31hh9493wssvnfj7wn-gobject-introspection-wrapped-1.86.0-dev/bin/g-ir-scanner)
Dependency glib-2.0 found: YES 2.88.1 (cached)
Program /nix/store/285c41x52g9p1bc6sljq0vhk4hr5ill8-glib-2.88.1-dev/bin/glib-mkenums found: YES (/nix/store/285c41x52g9p1bc6sljq0vhk4hr5ill8-glib-2.88.1-dev/bin/glib-mkenums)
Dependency glib-2.0 found: YES 2.88.1 (cached)
Program /nix/store/285c41x52g9p1bc6sljq0vhk4hr5ill8-glib-2.88.1-dev/bin/glib-mkenums found: YES (/nix/store/285c41x52g9p1bc6sljq0vhk4hr5ill8-glib-2.88.1-dev/bin/glib-mkenums)
Configuring version.h using configuration
Dependency glib-2.0 found: YES 2.88.1 (cached)
Program /nix/store/285c41x52g9p1bc6sljq0vhk4hr5ill8-glib-2.88.1-dev/bin/glib-genmarshal found: YES (/nix/store/285c41x52g9p1bc6sljq0vhk4hr5ill8-glib-2.88.1-dev/bin/glib-genmarshal)
Found pkg-config: YES (/nix/store/lzrwr375jqhhbca116kja96xf1md83l8-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency gobject-introspection-1.0 found: YES 1.86.0
Dependency gobject-introspection-1.0 found: YES 1.86.0 (cached)
Program /nix/store/p58k5hqadnkg38mr1ynpjhgdn92glnv0-gobject-introspection-1.86.0-dev/bin/g-ir-scanner found: YES (/nix/store/p58k5hqadnkg38mr1ynpjhgdn92glnv0-gobject-introspection-1.86.0-dev/bin/g-ir-scanner)
Dependency gobject-introspection-1.0 found: YES 1.86.0 (cached)
Program /nix/store/p58k5hqadnkg38mr1ynpjhgdn92glnv0-gobject-introspection-1.86.0-dev/bin/g-ir-compiler found: YES (/nix/store/p58k5hqadnkg38mr1ynpjhgdn92glnv0-gobject-introspection-1.86.0-dev/bin/g-ir-compiler)
Program msgfmt found: YES (/nix/store/i5aw4v15lklq5r5w5clvcy8dxc2igjck-gettext-1.0/bin/msgfmt)
Program msginit found: YES (/nix/store/i5aw4v15lklq5r5w5clvcy8dxc2igjck-gettext-1.0/bin/msginit)
Program msgmerge found: YES (/nix/store/i5aw4v15lklq5r5w5clvcy8dxc2igjck-gettext-1.0/bin/msgmerge)
Program xgettext found: YES (/nix/store/i5aw4v15lklq5r5w5clvcy8dxc2igjck-gettext-1.0/bin/xgettext)
Program python3 found: YES (/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13)
Configuring variables.sh using configuration
Build targets in project: 71

vips 8.18.2

  Dependencies
    glib-2.0                          : 2.88.1
    gio-2.0                           : 2.88.1
    gobject-2.0                       : 2.88.1
    gmodule-no-export-2.0             : 2.88.1
    expat                             : 2.8.0
    zlib                              : 1.3.2
    libarchive                        : 3.8.7
    fftw3                             : 3.3.10
    cfitsio                           : 4.6.4
    imagequant                        : 4.1.0
    cgif                              : 0.5.3
    libexif                           : 0.6.26
    libjpeg                           : 3.1.4
    libuhdr                           : 1.4.0
    libpng                            : 1.6.56
    libwebp                           : 1.6.0
    libwebpmux                        : 1.6.0
    libwebpdemux                      : 1.6.0
    pangocairo                        : 1.57.1
    pangoft2                          : 1.57.1
    fontconfig                        : 2.17.1
    libtiff-4                         : 4.7.1
    librsvg-2.0                       : 2.62.1
    cairo                             : 1.18.4
    matio                             : 1.5.29
    lcms2                             : 2.18
    OpenEXR                           : 3.4.10
    libraw_r                          : 0.22.1
    libopenjp2                        : 2.5.4
    libhwy                            : 1.3.0
    MagickCore                        : 7.1.2
    openslide                         : 4.0.0
    libheif                           : 1.21.2
    libjxl                            : 0.11.2
    libjxl_threads                    : 0.11.2
    poppler-glib                      : 25.10.0

  Build options
    enable debug                      : NO
    enable deprecated                 : YES
    enable modules                    : YES
    enable docs                       : NO
    enable C++ docs                   : NO
    enable introspection              : YES
    enable examples                   : YES
    enable C++ binding                : YES
    enable RAD load/save              : YES
    enable Analyze7 load              : YES
    enable PPM load/save              : YES
    enable GIF load                   : YES

  Optional external packages
    FFTs with fftw3                   : YES
    SIMD support with libhwy          : YES
    ICC profile support with lcms2    : YES
    deflate compression with zlib     : YES
    text rendering with pangocairo    : YES
    font file support with fontconfig : YES
    EXIF metadata support with libexif: YES

  External image format libraries
    JPEG load/save with libjpeg       : YES
    UHDR load/save with libuhdr       : YES
    JXL load/save with libjxl         : YES (dynamic module: YES)
    JPEG2000 load/save with libopenjp2: YES
    PNG load/save with libpng         : YES
    image quantisation with imagequant: YES
    TIFF load/save with libtiff-4     : YES
    image pyramid save with libarchive: YES
    HEIC/AVIF load/save with libheif  : YES (dynamic module: YES)
    WebP load/save with libwebp       : YES
    PDF load with poppler-glib        : YES (dynamic module: YES)
    SVG load with librsvg-2.0         : YES
    EXR load with OpenEXR             : YES
    WSI load with openslide           : YES (dynamic module: YES)
    Matlab load with matio            : YES
    NIfTI load/save with libnifti     : NO
    FITS load/save with cfitsio       : YES
    GIF save with cgif                : YES
    RAW load with libraw_r            : YES
    Magick load/save with MagickCore  : YES (dynamic module: YES)

  User defined options
    auto_features                     : enabled
    bindir                            : /nix/store/ak81z1kszlzg2s8s28g6lwj623r7wq3i-vips-8.18.2-bin/bin
    buildtype                         : plain
    includedir                        : /nix/store/4hpxdps3srggmxss0xgkq6yq42hjcvlq-vips-8.18.2-dev/include
    infodir                           : /nix/store/ak81z1kszlzg2s8s28g6lwj623r7wq3i-vips-8.18.2-bin/share/info
    introspection                     : enabled
    libdir                            : /nix/store/n2cwgr7gxhqwsl053l2yf6ari5zy3znw-vips-8.18.2/lib
    libexecdir                        : /nix/store/n2cwgr7gxhqwsl053l2yf6ari5zy3znw-vips-8.18.2/libexec
    localedir                         : /nix/store/n2cwgr7gxhqwsl053l2yf6ari5zy3znw-vips-8.18.2/share/locale
    mandir                            : /nix/store/f7xvk4fppmg03wkxvd67pjz6mjih8paz-vips-8.18.2-man/share/man
    nifti                             : disabled
    pdfium                            : disabled
    prefix                            : /nix/store/n2cwgr7gxhqwsl053l2yf6ari5zy3znw-vips-8.18.2
    sbindir                           : /nix/store/ak81z1kszlzg2s8s28g6lwj623r7wq3i-vips-8.18.2-bin/sbin
    spng                              : disabled
    wrap_mode                         : nodownload

Found ninja-1.13.2 at /nix/store/bqykhrblarkj4fl0hz2mf8ngwfv6x6bz-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j2

<SNIP>

[485/564] Generating libvips/Vips-8.0.gir with a custom command (wrapped by meson to set env)
FAILED: [code=1] libvips/Vips-8.0.gir 
env PKG_CONFIG_PATH=/nix/var/nix/builds/nix-91770-4186612799/source/build/meson-uninstalled:/nix/store/snxn8l0092bigf31hh9493wssvnfj7wn-gobject-introspection-wrapped-1.86.0-dev/lib/pkgconfig:/nix/store/w7dzmiqzvyi34aw6xxpa4jbwpgni41h7-libffi-40-dev/lib/pkgconfig:/nix/store/285c41x52g9p1bc6sljq0vhk4hr5ill8-glib-2.88.1-dev/lib/pkgconfig:/nix/store/qa3fdfbs0ypr76higqa87rc169fnq2gx-zlib-1.3.2-dev/share/pkgconfig:/nix/store/p58k5hqadnkg38mr1ynpjhgdn92glnv0-gobject-introspection-1.86.0-dev/lib/pkgconfig:/nix/store/vz3g2lkiyjwpj0xw9sm3qq5lxwqr24xq-libxml2-2.15.2-dev/lib/pkgconfig:/nix/store/y3pxvn6blyrh7k0rwdpi6pr0m4qlfxhf-expat-2.8.0-dev/lib/pkgconfig:/nix/store/j5pq82wa3azbpj1wnbjk9hhysqrhmh8c-python3-3.13.13-env/lib/pkgconfig:/nix/store/bi295nlgkqayb30w8jyb4p6kb3hmizk7-cfitsio-4.6.4-dev/lib/pkgconfig:/nix/store/g8q9k9m14sjvw1q1f92mal4dgnvzx1b1-cgif-0.5.3/lib/pkgconfig:/nix/store/bsz6qy1bdp87qs4hqkqcki4b4j8iv4ys-fftw-double-3.3.10-dev/lib/pkgconfig:/nix/store/4as8dc7lb02lnnqdi7278705h7ayc4zg-imagemagick-7.1.2-23-dev/lib/pkgconfig:/nix/store/z43571apx58qpq4kdz207f4vcbbzd6nj-curl-8.20.0-dev/lib/pkgconfig:/nix/store/qvykrmzwy61rwdhmsm1wny62ws3cjjv2-brotli-1.2.0-dev/lib/pkgconfig:/nix/store/76w2z3mgdn9581iz9xp6082v0s3mqaly-krb5-1.22.1-dev/lib/pkgconfig:/nix/store/myf75wyk65bxqxmhxzm5zhwnlcg9ffy9-nghttp2-1.69.0-dev/lib/pkgconfig:/nix/store/xs0bjk196ifjrcym0cpzh99a0gpn125y-nghttp3-1.15.0-dev/lib/pkgconfig:/nix/store/814y8m5jqsvhxkvslz1xpnhmlz3zysvr-ngtcp2-1.22.1-dev/lib/pkgconfig:/nix/store/vhymvrily4x201i0zljynkjcayc6mn31-libidn2-2.3.8-dev/lib/pkgconfig:/nix/store/8g69q86jfk5rpa34gny4rh057h5yb1nw-openssl-3.6.2-dev/lib/pkgconfig:/nix/store/89nqvjnr2q20ypbc95l5ag249av97l9f-libpsl-0.21.5-dev/lib/pkgconfig:/nix/store/isi43z7q4ssdxp6zyll3l6l8mpj5ljry-libssh2-1.11.1-dev/lib/pkgconfig:/nix/store/jg2ki5fvwby45jdv5qmwmn6808gfvvks-zstd-1.5.7-dev/lib/pkgconfig:/nix/store/ndp5g6g334a8jcy1vhic7xjbv4vbix1z-bzip2-1.0.8-dev/lib/pkgconfig:/nix/store/5kbgxv51fmaicj2xrdyqgpd2bs4hs576-freetype-2.14.2-dev/lib/pkgconfig:/nix/store/sldd0cg3kzn33r0n3apl4ia03b3a1f1w-libpng-apng-1.6.56-dev/lib/pkgconfig:/nix/store/0a7s99l4wvk54r4fr1fglcb3qdg4nd4s-libjpeg-turbo-3.1.4-dev/lib/pkgconfig:/nix/store/5p584csvlrvyxqqavm9wx1ij62s6l4v4-lcms2-2.18-dev/lib/pkgconfig:/nix/store/lxlnik9l80b53kmax9v7ly5dhr8937vp-libx11-1.8.13-dev/lib/pkgconfig:/nix/store/6kjnfd0zi6fwbijppffw7gsvwszzsb48-xorgproto-2025.1/share/pkgconfig:/nix/store/2zji4vwy31wyrp7x5q8pfh343v6qrz9y-libxt-1.3.1-dev/lib/pkgconfig:/nix/store/dvm1zw191x25kjc6hfqp64xgyzj8jxxk-libsm-1.2.6-dev/lib/pkgconfig:/nix/store/p1nnrf0xzhazcqccmqxvn26cj1qlb6fw-libice-1.1.2-dev/lib/pkgconfig:/nix/store/29422zhl8b4pldca52ynskii2zxklml3-libwebp-1.6.0/lib/pkgconfig:/nix/store/92mr06a1j49bbpwn0b4fikg07551jzsv-libarchive-3.8.7-dev/lib/pkgconfig:/nix/store/3j7a0p62l2873qqhl5z6f12zfbh9dv24-libexif-0.6.26/lib/pkgconfig:/nix/store/3qnlk8k0fpga2wdph9rs13151yxq3ga4-libheif-1.21.2-dev/lib/pkgconfig:/nix/store/7lr1pyd61vvxi78nld6wfm3jzdjd80m8-libhwy-1.3.0/lib/pkgconfig:/nix/store/izn4978f1g3w1kwncp1s3gzgw46nr83c-libimagequant-4.4.1/lib/pkgconfig:/nix/store/9sl13nwapw21p79fhzpzsd04s4cp1n7y-libjxl-0.11.2-dev/lib/pkgconfig:/nix/store/cx59ymsys17x87agypffyx1iw49p4dlk-libraw-0.22.1-dev/lib/pkgconfig:/nix/store/rcir5zza56zq40392jh1f93g7w7fvrxa-librsvg-2.62.1-dev/lib/pkgconfig:/nix/store/lwjhjryp85jjnpvf450s9wb2v5l8m7i3-gdk-pixbuf-2.44.6-dev/lib/pkgconfig:/nix/store/a1mi5642jwddvfnrfjva9fxnbskkx5h7-libtiff-4.7.1-dev/lib/pkgconfig:/nix/store/03ali8w12km019vrc4sdhmmwpnamw8nv-cairo-1.18.4-dev/lib/pkgconfig:/nix/store/z9jrriydk8i8dd4mkkkh0623vljb1xs5-fontconfig-2.17.1-dev/lib/pkgconfig:/nix/store/wk9ii195pqhm49kl1pri0jv2b7p5im0q-pixman-0.46.4/lib/pkgconfig:/nix/store/4zzrmxi0zvjnl4rd14jf466a7z81jw6h-libxext-1.3.7-dev/lib/pkgconfig:/nix/store/6cfxn4d8c7v0wn8r5x74kc457m2h7i8y-libxau-1.0.12-dev/lib/pkgconfig:/nix/store/m0l8caqi4yffvfkyjb0zbcp87g1drclf-libxrender-0.9.12-dev/lib/pkgconfig:/nix/store/wlm7vdmgabkjbz9bqfxrsaqax0cgzpya-libxcb-1.17.0-dev/lib/pkgconfig:/nix/store/nwzb760zf6xgr0vbcbpbh5irhxmxdg9k-libultrahdr-1.4.0-dev/lib/pkgconfig:/nix/store/3qz169g96yxfijbilfidv3pdlmsx6jrl-matio-1.5.29/lib/pkgconfig:/nix/store/a306zqifb8iym0gbz0lpv4p8gdy0sba6-openexr-3.4.10-dev/lib/pkgconfig:/nix/store/33836q01d78llcvys44wcxx5ycl6r57k-imath-3.2.2/lib/pkgconfig:/nix/store/vqrwlnvr1wq43nnlx6q092v0hmnvlxnf-libdeflate-1.25/lib/pkgconfig:/nix/store/n2kb19midzb3ysz6rbj88ka0vyfs885b-openjpeg-2.5.4-dev/lib/pkgconfig:/nix/store/aykp1wpldj59k7dp2vrnys9q0xj02kwd-openslide-4.0.0/lib/pkgconfig:/nix/store/dpw0wl76sv5ckfl0zlplilbbj0ahk2w9-pango-1.57.1-dev/lib/pkgconfig:/nix/store/i3hsha2findbrbvyx8hl50iwvj5r4vcp-harfbuzz-13.2.1-dev/lib/pkgconfig:/nix/store/p9f8v9jg8k55xsh6nhdahrhgpaddpb9y-graphite2-1.3.14-dev/lib/pkgconfig:/nix/store/g923zf96l5k0bzlp32m8npdafq9626sv-poppler-glib-25.10.0-dev/lib/pkgconfig:/nix/store/il964pbgsgpigyjxlgm7kl3aj16qzsfa-nss-3.112.5-dev/lib/pkgconfig:/nix/store/6hwlcw17jjqmdpgr96m6ypz7byq3ldy9-nspr-4.39-dev/lib/pkgconfig PKG_CONFIG=/nix/store/lzrwr375jqhhbca116kja96xf1md83l8-pkg-config-wrapper-0.29.2/bin/pkg-config CC=clang CFLAGS= /nix/store/p58k5hqadnkg38mr1ynpjhgdn92glnv0-gobject-introspection-1.86.0-dev/bin/g-ir-scanner --quiet --no-libtool --namespace=Vips --nsversion=8.0 --warn-all --output libvips/Vips-8.0.gir --c-include=vips/vips.h -I/nix/var/nix/builds/nix-91770-4186612799/source/libvips -I/nix/var/nix/builds/nix-91770-4186612799/source/build/libvips -I/nix/var/nix/builds/nix-91770-4186612799/source/. -I/nix/var/nix/builds/nix-91770-4186612799/source/build/. -I/nix/var/nix/builds/nix-91770-4186612799/source/libvips/include/vips/.. -I/nix/var/nix/builds/nix-91770-4186612799/source/build/libvips/include/vips/.. --filelist=/nix/var/nix/builds/nix-91770-4186612799/source/build/libvips/libvips.42.dylib.p/Vips_8.0_gir_filelist --include=GObject-2.0 --include=Gio-2.0 --symbol-prefix=vips --identifier-prefix=Vips --pkg-export=vips --cflags-begin -DG_DISABLE_CAST_CHECKS -DG_DISABLE_CHECKS -DG_DISABLE_ASSERT -I/nix/var/nix/builds/nix-91770-4186612799/source/. -I/nix/var/nix/builds/nix-91770-4186612799/source/build/. -I/nix/var/nix/builds/nix-91770-4186612799/source/libvips/include/vips/.. -I/nix/var/nix/builds/nix-91770-4186612799/source/build/libvips/include/vips/.. -DHAVE_CONFIG_H -I/nix/store/285c41x52g9p1bc6sljq0vhk4hr5ill8-glib-2.88.1-dev/include/glib-2.0 -I/nix/store/ffz616wjbidqjfx5azbslfapzj8f0hc7-glib-2.88.1/lib/glib-2.0/include -I/nix/store/285c41x52g9p1bc6sljq0vhk4hr5ill8-glib-2.88.1-dev/include -I/nix/store/y3pxvn6blyrh7k0rwdpi6pr0m4qlfxhf-expat-2.8.0-dev/include -I/nix/store/qa3fdfbs0ypr76higqa87rc169fnq2gx-zlib-1.3.2-dev/include -I/nix/store/92mr06a1j49bbpwn0b4fikg07551jzsv-libarchive-3.8.7-dev/include -I/nix/store/bsz6qy1bdp87qs4hqkqcki4b4j8iv4ys-fftw-double-3.3.10-dev/include -I/nix/store/bi295nlgkqayb30w8jyb4p6kb3hmizk7-cfitsio-4.6.4-dev/include -I/nix/store/izn4978f1g3w1kwncp1s3gzgw46nr83c-libimagequant-4.4.1/include -I/nix/store/g8q9k9m14sjvw1q1f92mal4dgnvzx1b1-cgif-0.5.3/include -I/nix/store/3j7a0p62l2873qqhl5z6f12zfbh9dv24-libexif-0.6.26/include -I/nix/store/0a7s99l4wvk54r4fr1fglcb3qdg4nd4s-libjpeg-turbo-3.1.4-dev/include -I/nix/store/nwzb760zf6xgr0vbcbpbh5irhxmxdg9k-libultrahdr-1.4.0-dev/include -I/nix/store/sldd0cg3kzn33r0n3apl4ia03b3a1f1w-libpng-apng-1.6.56-dev/include/libpng16 -I/nix/store/29422zhl8b4pldca52ynskii2zxklml3-libwebp-1.6.0/include -I/nix/store/03ali8w12km019vrc4sdhmmwpnamw8nv-cairo-1.18.4-dev/include/cairo -I/nix/store/5kbgxv51fmaicj2xrdyqgpd2bs4hs576-freetype-2.14.2-dev/include/freetype2 -I/nix/store/5kbgxv51fmaicj2xrdyqgpd2bs4hs576-freetype-2.14.2-dev/include -I/nix/store/dpw0wl76sv5ckfl0zlplilbbj0ahk2w9-pango-1.57.1-dev/include/pango-1.0 -I/nix/store/i3hsha2findbrbvyx8hl50iwvj5r4vcp-harfbuzz-13.2.1-dev/include/harfbuzz -I/nix/store/z9jrriydk8i8dd4mkkkh0623vljb1xs5-fontconfig-2.17.1-dev/include -I/nix/store/a1mi5642jwddvfnrfjva9fxnbskkx5h7-libtiff-4.7.1-dev/include -I/nix/store/rcir5zza56zq40392jh1f93g7w7fvrxa-librsvg-2.62.1-dev/include/librsvg-2.0 -I/nix/store/lwjhjryp85jjnpvf450s9wb2v5l8m7i3-gdk-pixbuf-2.44.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/3qz169g96yxfijbilfidv3pdlmsx6jrl-matio-1.5.29/include -I/nix/store/5p584csvlrvyxqqavm9wx1ij62s6l4v4-lcms2-2.18-dev/include -I/nix/store/a306zqifb8iym0gbz0lpv4p8gdy0sba6-openexr-3.4.10-dev/include -I/nix/store/a306zqifb8iym0gbz0lpv4p8gdy0sba6-openexr-3.4.10-dev/include/OpenEXR -I/nix/store/33836q01d78llcvys44wcxx5ycl6r57k-imath-3.2.2/include -I/nix/store/33836q01d78llcvys44wcxx5ycl6r57k-imath-3.2.2/include/Imath -I/nix/store/cx59ymsys17x87agypffyx1iw49p4dlk-libraw-0.22.1-dev/include/libraw -I/nix/store/cx59ymsys17x87agypffyx1iw49p4dlk-libraw-0.22.1-dev/include -I/nix/store/n2kb19midzb3ysz6rbj88ka0vyfs885b-openjpeg-2.5.4-dev/include/openjpeg-2.5 -DHWY_STATIC_DEFINE -I/nix/store/7lr1pyd61vvxi78nld6wfm3jzdjd80m8-libhwy-1.3.0/include -I/nix/store/p58k5hqadnkg38mr1ynpjhgdn92glnv0-gobject-introspection-1.86.0-dev/include/gobject-introspection-1.0 --cflags-end --add-include-path=/nix/store/p58k5hqadnkg38mr1ynpjhgdn92glnv0-gobject-introspection-1.86.0-dev/share/gir-1.0 -L/nix/var/nix/builds/nix-91770-4186612799/source/build/libvips --library vips -L/nix/store/ffz616wjbidqjfx5azbslfapzj8f0hc7-glib-2.88.1/lib --extra-library=glib-2.0 --extra-library=gio-2.0 --extra-library=gobject-2.0 --extra-library=gmodule-2.0 -L/nix/store/yxxnl1wqyr8vqragaqgmaakwsd50ldic-expat-2.8.0/lib --extra-library=expat -L/nix/store/c2sl2xgzjv2d6n2j0d2v7wadsnxf2s48-zlib-1.3.2-static/lib -L/nix/store/7fd0wqc1740i2aarz17d32q27df3kzz4-zlib-1.3.2/lib --extra-library=z -L/nix/store/5gy08jxdar6a1babgz4bvh4n5rqj4iyc-libarchive-3.8.7-lib/lib --extra-library=archive -L/nix/store/l2x9hj4gzsnzfszlbyiavc98gl6ksp4c-fftw-double-3.3.10/lib --extra-library=fftw3 -L/nix/store/6m9xgpqdpdf0ls869xbf451qy93jbs75-cfitsio-4.6.4/lib --extra-library=cfitsio -L/nix/store/izn4978f1g3w1kwncp1s3gzgw46nr83c-libimagequant-4.4.1/lib --extra-library=imagequant -L/nix/store/g8q9k9m14sjvw1q1f92mal4dgnvzx1b1-cgif-0.5.3/lib --extra-library=cgif -L/nix/store/3j7a0p62l2873qqhl5z6f12zfbh9dv24-libexif-0.6.26/lib --extra-library=exif -L/nix/store/w2p4mqmibyga0ky3vc3gnc3cx8h1z71b-libjpeg-turbo-3.1.4/lib --extra-library=jpeg -L/nix/store/4wphkwqlb59y8yybwq05wy0528h4arrc-libultrahdr-1.4.0/lib --extra-library=uhdr -L/nix/store/v3ikgn81d6y9rfbwh7d8zrhiydqzwcr1-libpng-apng-1.6.56/lib --extra-library=png16 -L/nix/store/29422zhl8b4pldca52ynskii2zxklml3-libwebp-1.6.0/lib --extra-library=webp --extra-library=webpmux --extra-library=webpdemux -L/nix/store/hsaqfx5xh7fr2kggyissk4ikc022np0k-cairo-1.18.4/lib -L/nix/store/88695svqh0ii3c8ax51vgkv53rsdfnwn-pango-1.57.1/lib -L/nix/store/qlnyhi8j8p0ks4hd8dlaxbjzx03mrq2n-harfbuzz-13.2.1/lib --extra-library=pangocairo-1.0 --extra-library=pango-1.0 --extra-library=harfbuzz --extra-library=cairo -L/nix/store/fj3p5vnkw69gv9x2321xgzplpr2dlirn-freetype-2.14.2/lib -L/nix/store/27baqcz7fz5dawq1hykr8d2m42884xxc-fontconfig-2.17.1-lib/lib --extra-library=pangoft2-1.0 --extra-library=fontconfig --extra-library=freetype -L/nix/store/z6bj80hy9fbrk7zchsvw23dv4z079j4n-libtiff-4.7.1/lib --extra-library=tiff -L/nix/store/a87mh5xvirgn6rd4n9hzc1il9xvi50mf-librsvg-2.62.1/lib -L/nix/store/f5q5qhflsijx1drbsanwcjx0m9l717ix-gdk-pixbuf-2.44.6/lib --extra-library=rsvg-2 --extra-library=gdk_pixbuf-2.0 -L/nix/store/3qz169g96yxfijbilfidv3pdlmsx6jrl-matio-1.5.29/lib --extra-library=matio -L/nix/store/xc1kx77b2gyq100cjghwr1ynm2fwpnga-lcms2-2.18/lib --extra-library=lcms2 -L/nix/store/jlr3jv51k05w86jlyjz80x4lqj5ri249-openexr-3.4.10/lib -L/nix/store/33836q01d78llcvys44wcxx5ycl6r57k-imath-3.2.2/lib --extra-library=OpenEXR-3_4 --extra-library=OpenEXRUtil-3_4 --extra-library=OpenEXRCore-3_4 --extra-library=Iex-3_4 --extra-library=IlmThread-3_4 --extra-library=Imath-3_2 -L/nix/store/ja2bk9ckgw77jdnkvi0b4fdi5kri9bs5-libraw-0.22.1-lib/lib --extra-library=raw_r --extra-library=stdc++ -L/nix/store/g7aj9r1b34ykcraiv6kczjhlgrrkfzy0-openjpeg-2.5.4/lib --extra-library=openjp2 -L/nix/store/7lr1pyd61vvxi78nld6wfm3jzdjd80m8-libhwy-1.3.0/lib --extra-library=hwy --extra-library=m -L/nix/store/hvzmaws5d20bn3s55177vvyas21csib8-gobject-introspection-1.86.0/lib --extra-library=girepository-1.0 --sources-top-dirs /nix/var/nix/builds/nix-91770-4186612799/source/ --sources-top-dirs /nix/var/nix/builds/nix-91770-4186612799/source/build/
dyld[31910]: Library not loaded: @rpath/libhdf5.310.dylib
  Referenced from: <978E7C1C-8640-3A93-8283-710F2797BE58> /nix/store/3qz169g96yxfijbilfidv3pdlmsx6jrl-matio-1.5.29/lib/libmatio.13.dylib
  Reason: tried: './libhdf5.310.dylib' (no such file), '/nix/var/nix/builds/nix-91770-4186612799/source/build/libvips/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/var/nix/builds/nix-91770-4186612799/source/build/libvips/libhdf5.310.dylib' (no such file), '/nix/store/ffz616wjbidqjfx5azbslfapzj8f0hc7-glib-2.88.1/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/ffz616wjbidqjfx5azbslfapzj8f0hc7-glib-2.88.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/yxxnl1wqyr8vqragaqgmaakwsd50ldic-expat-2.8.0/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/yxxnl1wqyr8vqragaqgmaakwsd50ldic-expat-2.8.0/lib/libhdf5.310.dylib' (no such file), '/nix/store/c2sl2xgzjv2d6n2j0d2v7wadsnxf2s48-zlib-1.3.2-static/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/c2sl2xgzjv2d6n2j0d2v7wadsnxf2s48-zlib-1.3.2-static/lib/libhdf5.310.dylib' (no such file), '/nix/store/7fd0wqc1740i2aarz17d32q27df3kzz4-zlib-1.3.2/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/7fd0wqc1740i2aarz17d32q27df3kzz4-zlib-1.3.2/lib/libhdf5.310.dylib' (no such file), '/nix/store/5gy08jxdar6a1babgz4bvh4n5rqj4iyc-libarchive-3.8.7-lib/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/5gy08jxdar6a1babgz4bvh4n5rqj4iyc-libarchive-3.8.7-lib/lib/libhdf5.310.dylib' (no such file), '/nix/store/l2x9hj4gzsnzfszlbyiavc98gl6ksp4c-fftw-double-3.3.10/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/l2x9hj4gzsnzfszlbyiavc98gl6ksp4c-fftw-double-3.3.10/lib/libhdf5.310.dylib' (no such file), '/nix/store/6m9xgpqdpdf0ls869xbf451qy93jbs75-cfitsio-4.6.4/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/6m9xgpqdpdf0ls869xbf451qy93jbs75-cfitsio-4.6.4/lib/libhdf5.310.dylib' (no such file), '/nix/store/izn4978f1g3w1kwncp1s3gzgw46nr83c-libimagequant-4.4.1/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/izn4978f1g3w1kwncp1s3gzgw46nr83c-libimagequant-4.4.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/g8q9k9m14sjvw1q1f92mal4dgnvzx1b1-cgif-0.5.3/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/g8q9k9m14sjvw1q1f92mal4dgnvzx1b1-cgif-0.5.3/lib/libhdf5.310.dylib' (no such file), '/nix/store/3j7a0p62l2873qqhl5z6f12zfbh9dv24-libexif-0.6.26/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/3j7a0p62l2873qqhl5z6f12zfbh9dv24-libexif-0.6.26/lib/libhdf5.310.dylib' (no such file), '/nix/store/w2p4mqmibyga0ky3vc3gnc3cx8h1z71b-libjpeg-turbo-3.1.4/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/w2p4mqmibyga0ky3vc3gnc3cx8h1z71b-libjpeg-turbo-3.1.4/lib/libhdf5.310.dylib' (no such file), '/nix/store/4wphkwqlb59y8yybwq05wy0528h4arrc-libultrahdr-1.4.0/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/4wphkwqlb59y8yybwq05wy0528h4arrc-libultrahdr-1.4.0/lib/libhdf5.310.dylib' (no such file), '/nix/store/v3ikgn81d6y9rfbwh7d8zrhiydqzwcr1-libpng-apng-1.6.56/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/v3ikgn81d6y9rfbwh7d8zrhiydqzwcr1-libpng-apng-1.6.56/lib/libhdf5.310.dylib' (no such file), '/nix/store/29422zhl8b4pldca52ynskii2zxklml3-libwebp-1.6.0/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/29422zhl8b4pldca52ynskii2zxklml3-libwebp-1.6.0/lib/libhdf5.310.dylib' (no such file), '/nix/store/hsaqfx5xh7fr2kggyissk4ikc022np0k-cairo-1.18.4/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/hsaqfx5xh7fr2kggyissk4ikc022np0k-cairo-1.18.4/lib/libhdf5.310.dylib' (no such file), '/nix/store/88695svqh0ii3c8ax51vgkv53rsdfnwn-pango-1.57.1/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/88695svqh0ii3c8ax51vgkv53rsdfnwn-pango-1.57.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/qlnyhi8j8p0ks4hd8dlaxbjzx03mrq2n-harfbuzz-13.2.1/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/qlnyhi8j8p0ks4hd8dlaxbjzx03mrq2n-harfbuzz-13.2.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/fj3p5vnkw69gv9x2321xgzplpr2dlirn-freetype-2.14.2/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/fj3p5vnkw69gv9x2321xgzplpr2dlirn-freetype-2.14.2/lib/libhdf5.310.dylib' (no such file), '/nix/store/27baqcz7fz5dawq1hykr8d2m42884xxc-fontconfig-2.17.1-lib/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/27baqcz7fz5dawq1hykr8d2m42884xxc-fontconfig-2.17.1-lib/lib/libhdf5.310.dylib' (no such file), '/nix/store/z6bj80hy9fbrk7zchsvw23dv4z079j4n-libtiff-4.7.1/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/z6bj80hy9fbrk7zchsvw23dv4z079j4n-libtiff-4.7.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/a87mh5xvirgn6rd4n9hzc1il9xvi50mf-librsvg-2.62.1/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/a87mh5xvirgn6rd4n9hzc1il9xvi50mf-librsvg-2.62.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/f5q5qhflsijx1drbsanwcjx0m9l717ix-gdk-pixbuf-2.44.6/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/f5q5qhflsijx1drbsanwcjx0m9l717ix-gdk-pixbuf-2.44.6/lib/libhdf5.310.dylib' (no such file), '/nix/store/3qz169g96yxfijbilfidv3pdlmsx6jrl-matio-1.5.29/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/3qz169g96yxfijbilfidv3pdlmsx6jrl-matio-1.5.29/lib/libhdf5.310.dylib' (no such file), '/nix/store/xc1kx77b2gyq100cjghwr1ynm2fwpnga-lcms2-2.18/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/xc1kx77b2gyq100cjghwr1ynm2fwpnga-lcms2-2.18/lib/libhdf5.310.dylib' (no such file), '/nix/store/jlr3jv51k05w86jlyjz80x4lqj5ri249-openexr-3.4.10/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/jlr3jv51k05w86jlyjz80x4lqj5ri249-openexr-3.4.10/lib/libhdf5.310.dylib' (no such file), '/nix/store/33836q01d78llcvys44wcxx5ycl6r57k-imath-3.2.2/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/33836q01d78llcvys44wcxx5ycl6r57k-imath-3.2.2/lib/libhdf5.310.dylib' (no such file), '/nix/store/ja2bk9ckgw77jdnkvi0b4fdi5kri9bs5-libraw-0.22.1-lib/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/ja2bk9ckgw77jdnkvi0b4fdi5kri9bs5-libraw-0.22.1-lib/lib/libhdf5.310.dylib' (no such file), '/nix/store/g7aj9r1b34ykcraiv6kczjhlgrrkfzy0-openjpeg-2.5.4/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/g7aj9r1b34ykcraiv6kczjhlgrrkfzy0-openjpeg-2.5.4/lib/libhdf5.310.dylib' (no such file), '/nix/store/7lr1pyd61vvxi78nld6wfm3jzdjd80m8-libhwy-1.3.0/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/7lr1pyd61vvxi78nld6wfm3jzdjd80m8-libhwy-1.3.0/lib/libhdf5.310.dylib' (no such file), '/nix/store/hvzmaws5d20bn3s55177vvyas21csib8-gobject-introspection-1.86.0/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/hvzmaws5d20bn3s55177vvyas21csib8-gobject-introspection-1.86.0/lib/libhdf5.310.dylib' (no such file), './libhdf5.310.dylib' (no such file), '/nix/var/nix/builds/nix-91770-4186612799/source/build/libvips/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/var/nix/builds/nix-91770-4186612799/source/build/libvips/libhdf5.310.dylib' (no such file), '/nix/store/ffz616wjbidqjfx5azbslfapzj8f0hc7-glib-2.88.1/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/ffz616wjbidqjfx5azbslfapzj8f0hc7-glib-2.88.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/yxxnl1wqyr8vqragaqgmaakwsd50ldic-expat-2.8.0/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/yxxnl1wqyr8vqragaqgmaakwsd50ldic-expat-2.8.0/lib/libhdf5.310.dylib' (no such file), '/nix/store/c2sl2xgzjv2d6n2j0d2v7wadsnxf2s48-zlib-1.3.2-static/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/c2sl2xgzjv2d6n2j0d2v7wadsnxf2s48-zlib-1.3.2-static/lib/libhdf5.310.dylib' (no such file), '/nix/store/7fd0wqc1740i2aarz17d32q27df3kzz4-zlib-1.3.2/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/7fd0wqc1740i2aarz17d32q27df3kzz4-zlib-1.3.2/lib/libhdf5.310.dylib' (no such file), '/nix/store/5gy08jxdar6a1babgz4bvh4n5rqj4iyc-libarchive-3.8.7-lib/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/5gy08jxdar6a1babgz4bvh4n5rqj4iyc-libarchive-3.8.7-lib/lib/libhdf5.310.dylib' (no such file), '/nix/store/l2x9hj4gzsnzfszlbyiavc98gl6ksp4c-fftw-double-3.3.10/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/l2x9hj4gzsnzfszlbyiavc98gl6ksp4c-fftw-double-3.3.10/lib/libhdf5.310.dylib' (no such file), '/nix/store/6m9xgpqdpdf0ls869xbf451qy93jbs75-cfitsio-4.6.4/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/6m9xgpqdpdf0ls869xbf451qy93jbs75-cfitsio-4.6.4/lib/libhdf5.310.dylib' (no such file), '/nix/store/izn4978f1g3w1kwncp1s3gzgw46nr83c-libimagequant-4.4.1/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/izn4978f1g3w1kwncp1s3gzgw46nr83c-libimagequant-4.4.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/g8q9k9m14sjvw1q1f92mal4dgnvzx1b1-cgif-0.5.3/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/g8q9k9m14sjvw1q1f92mal4dgnvzx1b1-cgif-0.5.3/lib/libhdf5.310.dylib' (no such file), '/nix/store/3j7a0p62l2873qqhl5z6f12zfbh9dv24-libexif-0.6.26/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/3j7a0p62l2873qqhl5z6f12zfbh9dv24-libexif-0.6.26/lib/libhdf5.310.dylib' (no such file), '/nix/store/w2p4mqmibyga0ky3vc3gnc3cx8h1z71b-libjpeg-turbo-3.1.4/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/w2p4mqmibyga0ky3vc3gnc3cx8h1z71b-libjpeg-turbo-3.1.4/lib/libhdf5.310.dylib' (no such file), '/nix/store/4wphkwqlb59y8yybwq05wy0528h4arrc-libultrahdr-1.4.0/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/4wphkwqlb59y8yybwq05wy0528h4arrc-libultrahdr-1.4.0/lib/libhdf5.310.dylib' (no such file), '/nix/store/v3ikgn81d6y9rfbwh7d8zrhiydqzwcr1-libpng-apng-1.6.56/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/v3ikgn81d6y9rfbwh7d8zrhiydqzwcr1-libpng-apng-1.6.56/lib/libhdf5.310.dylib' (no such file), '/nix/store/29422zhl8b4pldca52ynskii2zxklml3-libwebp-1.6.0/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/29422zhl8b4pldca52ynskii2zxklml3-libwebp-1.6.0/lib/libhdf5.310.dylib' (no such file), '/nix/store/hsaqfx5xh7fr2kggyissk4ikc022np0k-cairo-1.18.4/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/hsaqfx5xh7fr2kggyissk4ikc022np0k-cairo-1.18.4/lib/libhdf5.310.dylib' (no such file), '/nix/store/88695svqh0ii3c8ax51vgkv53rsdfnwn-pango-1.57.1/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/88695svqh0ii3c8ax51vgkv53rsdfnwn-pango-1.57.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/qlnyhi8j8p0ks4hd8dlaxbjzx03mrq2n-harfbuzz-13.2.1/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/qlnyhi8j8p0ks4hd8dlaxbjzx03mrq2n-harfbuzz-13.2.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/fj3p5vnkw69gv9x2321xgzplpr2dlirn-freetype-2.14.2/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/fj3p5vnkw69gv9x2321xgzplpr2dlirn-freetype-2.14.2/lib/libhdf5.310.dylib' (no such file), '/nix/store/27baqcz7fz5dawq1hykr8d2m42884xxc-fontconfig-2.17.1-lib/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/27baqcz7fz5dawq1hykr8d2m42884xxc-fontconfig-2.17.1-lib/lib/libhdf5.310.dylib' (no such file), '/nix/store/z6bj80hy9fbrk7zchsvw23dv4z079j4n-libtiff-4.7.1/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/z6bj80hy9fbrk7zchsvw23dv4z079j4n-libtiff-4.7.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/a87mh5xvirgn6rd4n9hzc1il9xvi50mf-librsvg-2.62.1/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/a87mh5xvirgn6rd4n9hzc1il9xvi50mf-librsvg-2.62.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/f5q5qhflsijx1drbsanwcjx0m9l717ix-gdk-pixbuf-2.44.6/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/f5q5qhflsijx1drbsanwcjx0m9l717ix-gdk-pixbuf-2.44.6/lib/libhdf5.310.dylib' (no such file), '/nix/store/3qz169g96yxfijbilfidv3pdlmsx6jrl-matio-1.5.29/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/3qz169g96yxfijbilfidv3pdlmsx6jrl-matio-1.5.29/lib/libhdf5.310.dylib' (no such file), '/nix/store/xc1kx77b2gyq100cjghwr1ynm2fwpnga-lcms2-2.18/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/xc1kx77b2gyq100cjghwr1ynm2fwpnga-lcms2-2.18/lib/libhdf5.310.dylib' (no such file), '/nix/store/jlr3jv51k05w86jlyjz80x4lqj5ri249-openexr-3.4.10/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/jlr3jv51k05w86jlyjz80x4lqj5ri249-openexr-3.4.10/lib/libhdf5.310.dylib' (no such file), '/nix/store/33836q01d78llcvys44wcxx5ycl6r57k-imath-3.2.2/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/33836q01d78llcvys44wcxx5ycl6r57k-imath-3.2.2/lib/libhdf5.310.dylib' (no such file), '/nix/store/ja2bk9ckgw77jdnkvi0b4fdi5kri9bs5-libraw-0.22.1-lib/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/ja2bk9ckgw77jdnkvi0b4fdi5kri9bs5-libraw-0.22.1-lib/lib/libhdf5.310.dylib' (no such file), '/nix/store/g7aj9r1b34ykcraiv6kczjhlgrrkfzy0-openjpeg-2.5.4/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/g7aj9r1b34ykcraiv6kczjhlgrrkfzy0-openjpeg-2.5.4/lib/libhdf5.310.dylib' (no such file), '/nix/store/7lr1pyd61vvxi78nld6wfm3jzdjd80m8-libhwy-1.3.0/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/7lr1pyd61vvxi78nld6wfm3jzdjd80m8-libhwy-1.3.0/lib/libhdf5.310.dylib' (no such file), '/nix/store/hvzmaws5d20bn3s55177vvyas21csib8-gobject-introspection-1.86.0/lib/libhdf5.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/hvzmaws5d20bn3s55177vvyas21csib8-gobject-introspection-1.86.0/lib/libhdf5.310.dylib' (no such file), '/nix/var/nix/builds/nix-91770-4186612799/source/build/libvips/libhdf5.310.dylib' (no such file), '/nix/store/ffz616wjbidqjfx5azbslfapzj8f0hc7-glib-2.88.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/yxxnl1wqyr8vqragaqgmaakwsd50ldic-expat-2.8.0/lib/libhdf5.310.dylib' (no such file), '/nix/store/c2sl2xgzjv2d6n2j0d2v7wadsnxf2s48-zlib-1.3.2-static/lib/libhdf5.310.dylib' (no such file), '/nix/store/7fd0wqc1740i2aarz17d32q27df3kzz4-zlib-1.3.2/lib/libhdf5.310.dylib' (no such file), '/nix/store/5gy08jxdar6a1babgz4bvh4n5rqj4iyc-libarchive-3.8.7-lib/lib/libhdf5.310.dylib' (no such file), '/nix/store/l2x9hj4gzsnzfszlbyiavc98gl6ksp4c-fftw-double-3.3.10/lib/libhdf5.310.dylib' (no such file), '/nix/store/6m9xgpqdpdf0ls869xbf451qy93jbs75-cfitsio-4.6.4/lib/libhdf5.310.dylib' (no such file), '/nix/store/izn4978f1g3w1kwncp1s3gzgw46nr83c-libimagequant-4.4.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/g8q9k9m14sjvw1q1f92mal4dgnvzx1b1-cgif-0.5.3/lib/libhdf5.310.dylib' (no such file), '/nix/store/3j7a0p62l2873qqhl5z6f12zfbh9dv24-libexif-0.6.26/lib/libhdf5.310.dylib' (no such file), '/nix/store/w2p4mqmibyga0ky3vc3gnc3cx8h1z71b-libjpeg-turbo-3.1.4/lib/libhdf5.310.dylib' (no such file), '/nix/store/4wphkwqlb59y8yybwq05wy0528h4arrc-libultrahdr-1.4.0/lib/libhdf5.310.dylib' (no such file), '/nix/store/v3ikgn81d6y9rfbwh7d8zrhiydqzwcr1-libpng-apng-1.6.56/lib/libhdf5.310.dylib' (no such file), '/nix/store/29422zhl8b4pldca52ynskii2zxklml3-libwebp-1.6.0/lib/libhdf5.310.dylib' (no such file), '/nix/store/hsaqfx5xh7fr2kggyissk4ikc022np0k-cairo-1.18.4/lib/libhdf5.310.dylib' (no such file), '/nix/store/88695svqh0ii3c8ax51vgkv53rsdfnwn-pango-1.57.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/qlnyhi8j8p0ks4hd8dlaxbjzx03mrq2n-harfbuzz-13.2.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/fj3p5vnkw69gv9x2321xgzplpr2dlirn-freetype-2.14.2/lib/libhdf5.310.dylib' (no such file), '/nix/store/27baqcz7fz5dawq1hykr8d2m42884xxc-fontconfig-2.17.1-lib/lib/libhdf5.310.dylib' (no such file), '/nix/store/z6bj80hy9fbrk7zchsvw23dv4z079j4n-libtiff-4.7.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/a87mh5xvirgn6rd4n9hzc1il9xvi50mf-librsvg-2.62.1/lib/libhdf5.310.dylib' (no such file), '/nix/store/f5q5qhflsijx1drbsanwcjx0m9l717ix-gdk-pixbuf-2.44.6/lib/libhdf5.310.dylib' (no such file), '/nix/store/3qz169g96yxfijbilfidv3pdlmsx6jrl-matio-1.5.29/lib/libhdf5.310.dylib' (no such file), '/nix/store/xc1kx77b2gyq100cjghwr1ynm2fwpnga-lcms2-2.18/lib/libhdf5.310.dylib' (no such file), '/nix/store/jlr3jv51k05w86jlyjz80x4lqj5ri249-openexr-3.4.10/lib/libhdf5.310.dylib' (no such file), '/nix/store/33836q01d78llcvys44wcxx5ycl6r57k-imath-3.2.2/lib/libhdf5.310.dylib' (no such file), '/nix/store/ja2bk9ckgw77jdnkvi0b4fdi5kri9bs5-libraw-0.22.1-lib/lib/libhdf5.310.dylib' (no such file), '/nix/store/g7aj9r1b34ykcraiv6kczjhlgrrkfzy0-openjpeg-2.5.4/lib/libhdf5.310.dylib' (no such file), '/nix/store/7lr1pyd61vvxi78nld6wfm3jzdjd80m8-libhwy-1.3.0/lib/libhdf5.310.dylib' (no such file), '/nix/store/hvzmaws5d20bn3s55177vvyas21csib8-gobject-introspection-1.86.0/lib/libhdf5.310.dylib' (no such file)
Command '['/nix/var/nix/builds/nix-91770-4186612799/source/build/tmp-introspectzs3e5688/Vips-8.0', '--introspect-dump=/nix/var/nix/builds/nix-91770-4186612799/source/build/tmp-introspectzs3e5688/functions.txt,/nix/var/nix/builds/nix-91770-4186612799/source/build/tmp-introspectzs3e5688/dump.xml']' died with <Signals.SIGABRT: 6>.
[486/564] Compiling C++ object cplusplus/libvips-cpp.42.dylib.p/VInterpolate.cpp.o
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

Not built myself, found during review of #522247.

### Notify maintainers

@KoviRobi @anthonyroussel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/522639
