From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librttopo: change src to gitlab mirror
Date: Thu, 08 Jan 2026 18:58:25 +0000
Message-ID: <478160.c3725229018@nixpkgs.nixlore.dev>
In-Reply-To: <478160@nixpkgs.nixlore.dev>
References: <478160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478160#issuecomment-3725229018
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #478160
- Attribute: `librttopo`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --expr 'with import /tmp/nix-shell.kroWGi/.tmpYFgTey/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; librttopo.src' (+ --check if cached)`
- **Status**: Exit Code: 0

src Build Logs
```
/nix/store/99c17c10wpsahrj3jwd1c4r946scnfgx-source

--- Running --check to verify FOD ---
checking outputs of '/nix/store/gnxfsnd0a5kfvn4bilymqcf2vvawqn3c-source.drv'...
structuredAttrs is enabled

trying https://github.com/CGX-GROUP/librttopo/archive/librttopo-1.1.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 301187 100 301187   0     0 470707     0  --:--:-- --:--:-- --:--:-- 470707
unpacking source archive /build/download.tar.gz
/nix/store/99c17c10wpsahrj3jwd1c4r946scnfgx-source

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /tmp/nix-shell.kroWGi/.tmpYFgTey/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).librttopo' (+ --rebuild if cached)`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o rtpoint.lo rtpoint.c
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o rtpoly.lo rtpoly.c
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rtout_wkt.c  -fPIC -DPIC -o .libs/rtout_wkt.o
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o rtprint.lo rtprint.c
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rtout_x3d.c  -fPIC -DPIC -o .libs/rtout_x3d.o
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rtpoint.c  -fPIC -DPIC -o .libs/rtpoint.o
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o rtpsurface.lo rtpsurface.c
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rtpoly.c  -fPIC -DPIC -o .libs/rtpoly.o
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rtprint.c  -fPIC -DPIC -o .libs/rtprint.o
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o rtspheroid.lo rtspheroid.c
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rtpsurface.c  -fPIC -DPIC -o .libs/rtpsurface.o
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rtspheroid.c  -fPIC -DPIC -o .libs/rtspheroid.o
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o rtstroke.lo rtstroke.c
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o rtt_tpsnap.lo rtt_tpsnap.c
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o rttin.lo rttin.c
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rtstroke.c  -fPIC -DPIC -o .libs/rtstroke.o
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o rttree.lo rttree.c
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o rttriangle.lo rttriangle.c
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rtt_tpsnap.c  -fPIC -DPIC -o .libs/rtt_tpsnap.o
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o rtutil.lo rtutil.c
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o stringbuffer.lo stringbuffer.c
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.  -I../src -I../headers -I../headers   -g -O2 -c -o varint.lo varint.c
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rttin.c  -fPIC -DPIC -o .libs/rttin.o
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rttriangle.c  -fPIC -DPIC -o .libs/rttriangle.o
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rtutil.c  -fPIC -DPIC -o .libs/rtutil.o
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c varint.c  -fPIC -DPIC -o .libs/varint.o
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c stringbuffer.c  -fPIC -DPIC -o .libs/stringbuffer.o
librttopo> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../src -I../headers -I../headers -g -O2 -c rttree.c  -fPIC -DPIC -o .libs/rttree.o
librttopo> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 -version-info 2:0:1 -no-undefined  -o librttopo.la -rpath /nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0/lib box2d.lo bytebuffer.lo g_box.lo g_serialized.lo g_util.lo measures3d.lo measures.lo ptarray.lo rtalgorithm.lo rtcircstring.lo rtcollection.lo rtcompound.lo rtcurvepoly.lo rtgeodetic.lo rtgeom_api.lo rtgeom.lo rtgeom_debug.lo rtgeom_geos.lo rtgeom_geos_clean.lo rtgeom_geos_node.lo rtgeom_geos_split.lo rtgeom_topo.lo rthomogenize.lo rtin_geojson.lo rtin_twkb.lo rtin_wkb.lo rtiterator.lo rtlinearreferencing.lo rtline.lo rtmcurve.lo rtmline.lo rtmpoint.lo rtmpoly.lo rtmsurface.lo rtout_encoded_polyline.lo rtout_geojson.lo rtout_gml.lo rtout_kml.lo rtout_svg.lo rtout_twkb.lo rtout_wkb.lo rtout_wkt.lo rtout_x3d.lo rtpoint.lo rtpoly.lo rtprint.lo rtpsurface.lo rtspheroid.lo rtstroke.lo rtt_tpsnap.lo rttin.lo rttree.lo rttriangle.lo rtutil.lo stringbuffer.lo varint.lo -lm -L/nix/store/bab0m2v3wqrlsbdzy4vhsjgmr7s7wyfm-geos-3.14.1/lib -lgeos_c
librttopo> libtool: link: gcc -shared  -fPIC -DPIC  .libs/box2d.o .libs/bytebuffer.o .libs/g_box.o .libs/g_serialized.o .libs/g_util.o .libs/measures3d.o .libs/measures.o .libs/ptarray.o .libs/rtalgorithm.o .libs/rtcircstring.o .libs/rtcollection.o .libs/rtcompound.o .libs/rtcurvepoly.o .libs/rtgeodetic.o .libs/rtgeom_api.o .libs/rtgeom.o .libs/rtgeom_debug.o .libs/rtgeom_geos.o .libs/rtgeom_geos_clean.o .libs/rtgeom_geos_node.o .libs/rtgeom_geos_split.o .libs/rtgeom_topo.o .libs/rthomogenize.o .libs/rtin_geojson.o .libs/rtin_twkb.o .libs/rtin_wkb.o .libs/rtiterator.o .libs/rtlinearreferencing.o .libs/rtline.o .libs/rtmcurve.o .libs/rtmline.o .libs/rtmpoint.o .libs/rtmpoly.o .libs/rtmsurface.o .libs/rtout_encoded_polyline.o .libs/rtout_geojson.o .libs/rtout_gml.o .libs/rtout_kml.o .libs/rtout_svg.o .libs/rtout_twkb.o .libs/rtout_wkb.o .libs/rtout_wkt.o .libs/rtout_x3d.o .libs/rtpoint.o .libs/rtpoly.o .libs/rtprint.o .libs/rtpsurface.o .libs/rtspheroid.o .libs/rtstroke.o .libs/rtt_tpsnap.o .libs/rttin.o .libs/rttree.o .libs/rttriangle.o .libs/rtutil.o .libs/stringbuffer.o .libs/varint.o   -lm -L/nix/store/bab0m2v3wqrlsbdzy4vhsjgmr7s7wyfm-geos-3.14.1/lib -lgeos_c  -g -O2   -Wl,-soname -Wl,librttopo.so.1 -o .libs/librttopo.so.1.1.0
librttopo> libtool: link: (cd ".libs" && rm -f "librttopo.so.1" && ln -s "librttopo.so.1.1.0" "librttopo.so.1")
librttopo> libtool: link: (cd ".libs" && rm -f "librttopo.so" && ln -s "librttopo.so.1.1.0" "librttopo.so")
librttopo> libtool: link: ( cd ".libs" && rm -f "librttopo.la" && ln -s "../librttopo.la" "librttopo.la" )
librttopo> make[2]: Leaving directory '/build/source/src'
librttopo> make[1]: Leaving directory '/build/source/src'
librttopo> Making all in headers
librttopo> make[1]: Entering directory '/build/source/headers'
librttopo> make[1]: Nothing to be done for 'all'.
librttopo> make[1]: Leaving directory '/build/source/headers'
librttopo> make[1]: Entering directory '/build/source'
librttopo> make[1]: Nothing to be done for 'all-am'.
librttopo> make[1]: Leaving directory '/build/source'
librttopo> Running phase: installPhase
librttopo> install flags: -j24 SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash pkgconfigdir=/nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev/lib/pkgconfig m4datadir=/nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev/share/aclocal aclocaldir=/nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev/share/aclocal install
librttopo> Making install in src
librttopo> make[1]: Entering directory '/build/source/src'
librttopo> make[2]: Entering directory '/build/source/src'
librttopo> make[2]: Nothing to be done for 'install-data-am'.
librttopo>  /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/mkdir -p '/nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0/lib'
librttopo>  /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool   --mode=install /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/install -c   librttopo.la '/nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0/lib'
librttopo> libtool: install: /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/install -c .libs/librttopo.so.1.1.0 /nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0/lib/librttopo.so.1.1.0
librttopo> libtool: install: (cd /nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0/lib && { ln -s -f librttopo.so.1.1.0 librttopo.so.1 || { rm -f librttopo.so.1 && ln -s librttopo.so.1.1.0 librttopo.so.1; }; })
librttopo> libtool: install: (cd /nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0/lib && { ln -s -f librttopo.so.1.1.0 librttopo.so || { rm -f librttopo.so && ln -s librttopo.so.1.1.0 librttopo.so; }; })
librttopo> libtool: install: /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/install -c .libs/librttopo.lai /nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0/lib/librttopo.la
librttopo> libtool: finish: PATH="/nix/store/i6vhgvkyljmgncgwff2jl1f0qyw2gjjb-autoconf-2.72/bin:/nix/store/69rlrs68a54c796angg461gb48fkn1yc-automake-1.18.1/bin:/nix/store/1dax567dy7cf55x25a1ryg6z6hl3lvzw-gettext-0.25.1/bin:/nix/store/12cals1z894hi89jbp083lxfc10asylj-libtool-2.5.4/bin:/nix/store/c55ycacswk06khdykql4ffg51x5xk8qw-gnum4-1.4.20/bin:/nix/store/6lnrnr9yapsz0li8642m9049miwsbwb0-file-5.45/bin:/nix/store/wd99g2j010fdkry0ws1bhxzm52w82ssx-findutils-4.10.0/bin:/nix/store/hxn2qrz1zmk5q01wsb7n3d58brzrsizb-pkg-config-wrapper-0.29.2/bin:/nix/store/3vs2fr2mazafcdwyza15bfhpmccx1k7z-patchelf-0.15.2/bin:/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin:/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/bin:/nix/store/7ri1mm5y99nkr7657r77wycrvhg7z9x0-glibc-2.40-66-bin/bin:/nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin:/nix/store/dwiyp91lmxq864plaas14jm14m87sg3f-binutils-wrapper-2.44/bin:/nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin:/nix/store/bab0m2v3wqrlsbdzy4vhsjgmr7s7wyfm-geos-3.14.1/bin:/nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin:/nix/store/wd99g2j010fdkry0ws1bhxzm52w82ssx-findutils-4.10.0/bin:/nix/store/20zvyjvxq9x2mkp7rbnvrwjjzq2n76hh-diffutils-3.12/bin:/nix/store/k06ssckzrzn9jjvvs4n62m6567zmbx6x-gnused-4.9/bin:/nix/store/qfmq7p42ak5yn389qvx7zpxkan5i4xiy-gnugrep-3.12/bin:/nix/store/nmxm04dhkaqg1q6hai70n9zmzb0q49a5-gawk-5.3.2/bin:/nix/store/k1lcfin159706lihwx5hhvl80dbij4jw-gnutar-1.35/bin:/nix/store/0hv4z5s3r1h4lmvn0427mlxjxgvg34nr-gzip-1.14/bin:/nix/store/p61ba9fdgx3358bpp18hv4rslf6n5bq6-bzip2-1.0.8-bin/bin:/nix/store/mkm3my2067305hdh7rzmi10npwr7y17f-gnumake-4.4.1/bin:/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin:/nix/store/clrf4mjwr8xcfpvway6w34wzvqc1hry4-patch-2.8/bin:/nix/store/j1zc5jh0vi9sbxj09ldj4xklgm6kpf8n-xz-5.8.1-bin/bin:/nix/store/s2k48fw3y698j4kcvmw0520m06ihv2z4-file-5.45/bin:/sbin" ldconfig -n /nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0/lib
librttopo> ----------------------------------------------------------------------
librttopo> Libraries have been installed in:
librttopo>    /nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0/lib
librttopo> 
librttopo> If you ever happen to want to link against installed libraries
librttopo> in a given directory, LIBDIR, you must either use libtool, and
librttopo> specify the full pathname of the library, or use the '-LLIBDIR'
librttopo> flag during linking and do at least one of the following:
librttopo>    - add LIBDIR to the 'LD_LIBRARY_PATH' environment variable
librttopo>      during execution
librttopo>    - add LIBDIR to the 'LD_RUN_PATH' environment variable
librttopo>      during linking
librttopo>    - use the '-Wl,-rpath -Wl,LIBDIR' linker flag
librttopo> 
librttopo> See any operating system documentation about shared libraries for
librttopo> more information, such as the ld(1) and ld.so(8) manual pages.
librttopo> ----------------------------------------------------------------------
librttopo> make[2]: Leaving directory '/build/source/src'
librttopo> make[1]: Leaving directory '/build/source/src'
librttopo> Making install in headers
librttopo> make[1]: Entering directory '/build/source/headers'
librttopo> make[2]: Entering directory '/build/source/headers'
librttopo> make[2]: Nothing to be done for 'install-exec-am'.
librttopo>  /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/mkdir -p '/nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev/include'
librttopo>  /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/install -c -m 644  librttopo_geom.h librttopo.h '/nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev/include/.'
librttopo> make[2]: Leaving directory '/build/source/headers'
librttopo> make[1]: Leaving directory '/build/source/headers'
librttopo> make[1]: Entering directory '/build/source'
librttopo> make[2]: Entering directory '/build/source'
librttopo> make[2]: Nothing to be done for 'install-exec-am'.
librttopo>  /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/mkdir -p '/nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev/lib/pkgconfig'
librttopo>  /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/install -c -m 644 rttopo.pc '/nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev/lib/pkgconfig'
librttopo> make[2]: Leaving directory '/build/source'
librttopo> make[1]: Leaving directory '/build/source'
librttopo> Running phase: fixupPhase
librttopo> Patching '/nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev/lib/pkgconfig/rttopo.pc' includedir to output /nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev
librttopo> shrinking RPATHs of ELF executables and libraries in /nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0
librttopo> shrinking /nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0/lib/librttopo.so.1.1.0
librttopo> checking for references to /build/ in /nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0...
librttopo> patching script interpreter paths in /nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0
librttopo> stripping (with command strip and flags -S -p) in  /nix/store/bwx37z0xym9bzi018nh4fypr623n17w6-librttopo-1.1.0/lib
librttopo> shrinking RPATHs of ELF executables and libraries in /nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev
librttopo> checking for references to /build/ in /nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev...
librttopo> patching script interpreter paths in /nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev
librttopo> stripping (with command strip and flags -S -p) in  /nix/store/pr8ihlhq4xdq1p8zbf2m44kvgz0gqpln-librttopo-1.1.0-dev/lib
```
