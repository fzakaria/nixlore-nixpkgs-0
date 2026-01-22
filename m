From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] imagemagick6: 6.9.13-10 -> 6.9.13-38
Date: Thu, 22 Jan 2026 00:42:31 +0000
Message-ID: <482477.c3781889399@nixpkgs.nixlore.dev>
In-Reply-To: <482477@nixpkgs.nixlore.dev>
References: <482477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482477#issuecomment-3781889399
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482477`
Commit: `273e2b89aef21d30c92841e87a7815d49f677087`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- pfstools
- pfstools.dev
- pfstools.man
- rss-glx

  :white_check_mark: 9 packages built:

- imagemagick6
- imagemagick6.dev
- imagemagick6.doc
- imagemagick6Big
- imagemagick6Big.dev
- imagemagick6Big.doc
- imagemagick6_light
- imagemagick6_light.dev
- imagemagick6_light.doc

---

Error logs: `x86_64-linux`

pfstools
<pre>applying patch /nix/store/39vwsr28y02pqyzs3df3y0ypbksnj8fy-pfstools.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 331 (offset 11 lines).
applying patch /nix/store/wlhvlxvc1rp2khjk82v89sc6qx9im6z2-pfsalign.patch
patching file src/camera/CMakeLists.txt
Hunk #1 succeeded at 9 with fuzz 2.
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/bxdbkfviz953qxhahvzaz0bwmvwx3m10-pfstools-2.2.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/bxdbkfviz953qxhahvzaz0bwmvwx3m10-pfstools-2.2.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/bxdbkfviz953qxhahvzaz0bwmvwx3m10-pfstools-2.2.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/bxdbkfviz953qxhahvzaz0bwmvwx3m10-pfstools-2.2.0/share/doc/pfstools -DCMAKE_INSTALL_INFODIR=/nix/store/bxdbkfviz953qxhahvzaz0bwmvwx3m10-pfstools-2.2.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/3rgqi6wafchz5mbwhmfa9k7ir9ncp432-pfstools-2.2.0-man/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/1airfx33ik7nn6h6kmpvskfgvph1606a-pfstools-2.2.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/bxdbkfviz953qxhahvzaz0bwmvwx3m10-pfstools-2.2.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/bxdbkfviz953qxhahvzaz0bwmvwx3m10-pfstools-2.2.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/bxdbkfviz953qxhahvzaz0bwmvwx3m10-pfstools-2.2.0/lib -DCMAKE_STRIP=/nix/store/myvv172x2am72534zgn9wx0qp5amq6a8-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/myvv172x2am72534zgn9wx0qp5amq6a8-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/myvv172x2am72534zgn9wx0qp5amq6a8-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/bxdbkfviz953qxhahvzaz0bwmvwx3m10-pfstools-2.2.0 -DWITH_MATLAB=false
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

rss-glx
<pre>      |                                                       ^~~~
matrixview.c:241:25: note: some parts of macro expansion are not guarded by this &#x27;if&#x27; clause
  241 |                         if (!pics)
      |                         ^~
./stringify matrixview_textures/cfont matrixview_textures/cpics &gt; matrixview_textures.c
gcc -DHAVE_CONFIG_H -I. -I.. -I../src   -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -I/nix/store/i87hl8xd6m19z88msb3mwmbny9zg9wi5-imagemagick-6.9.13-38-dev/include/ImageMagick-6 -O2 -Wall  -c -o matrixview-matrixview_textures.o `test -f &#x27;matrixview_textures.c&#x27; || echo &#x27;./&#x27;`matrixview_textures.c
/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/bash ../libtool --tag=CC   --mode=link gcc -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -I/nix/store/i87hl8xd6m19z88msb3mwmbny9zg9wi5-imagemagick-6.9.13-38-dev/include/ImageMagick-6 -O2 -Wall    -o matrixview matrixview-driver.o matrixview-matrixview.o matrixview-matrixview_textures.o -lbz2  -L/nix/store/lji9f728q1rdpq6fblpp4r4zhizxd8q9-imagemagick-6.9.13-38/lib -lMagickWand-6.Q16 -lMagickCore-6.Q16 -lXext -lGLU -lGL   -lSM -lICE -lX11  -lm
libtool: link: gcc -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -I/nix/store/i87hl8xd6m19z88msb3mwmbny9zg9wi5-imagemagick-6.9.13-38-dev/include/ImageMagick-6 -O2 -Wall -o matrixview matrixview-driver.o matrixview-matrixview.o matrixview-matrixview_textures.o  /nix/store/f0rzmqp8qmlrpsnm1jp6hgh4f7030fsa-bzip2-1.0.8/lib/libbz2.so -L/nix/store/lji9f728q1rdpq6fblpp4r4zhizxd8q9-imagemagick-6.9.13-38/lib /nix/store/lji9f728q1rdpq6fblpp4r4zhizxd8q9-imagemagick-6.9.13-38/lib/libMagickWand-6.Q16.so /nix/store/lji9f728q1rdpq6fblpp4r4zhizxd8q9-imagemagick-6.9.13-38/lib/libMagickCore-6.Q16.so /nix/store/451lmaz6gc7dxjhliyywywpb4fgbwad1-libxext-1.3.6/lib/libXext.so -lGLU /nix/store/bzc78zhlja8kvpq2lxlh2f9y622bcpfd-libglvnd-1.7.0/lib/libGL.so /nix/store/32n7h6j754ipgjp08pisj3jzng00fbyr-libsm-1.2.6/lib/libSM.so /nix/store/gjy3cvnh1a2lkw0ld90anrxpabxqvaa9-libice-1.1.2/lib/libICE.so /nix/store/sqipwxa26zz6dadvawhy7xb66hs7zs8v-libx11-1.8.12/lib/libX11.so -lm -fopenmp -pthread -Wl,-rpath -Wl,/nix/store/f0rzmqp8qmlrpsnm1jp6hgh4f7030fsa-bzip2-1.0.8/lib -Wl,-rpath -Wl,/nix/store/lji9f728q1rdpq6fblpp4r4zhizxd8q9-imagemagick-6.9.13-38/lib -Wl,-rpath -Wl,/nix/store/451lmaz6gc7dxjhliyywywpb4fgbwad1-libxext-1.3.6/lib -Wl,-rpath -Wl,/nix/store/bzc78zhlja8kvpq2lxlh2f9y622bcpfd-libglvnd-1.7.0/lib -Wl,-rpath -Wl,/nix/store/32n7h6j754ipgjp08pisj3jzng00fbyr-libsm-1.2.6/lib -Wl,-rpath -Wl,/nix/store/gjy3cvnh1a2lkw0ld90anrxpabxqvaa9-libice-1.1.2/lib -Wl,-rpath -Wl,/nix/store/sqipwxa26zz6dadvawhy7xb66hs7zs8v-libx11-1.8.12/lib -Wl,-rpath -Wl,/nix/store/f0rzmqp8qmlrpsnm1jp6hgh4f7030fsa-bzip2-1.0.8/lib -Wl,-rpath -Wl,/nix/store/lji9f728q1rdpq6fblpp4r4zhizxd8q9-imagemagick-6.9.13-38/lib -Wl,-rpath -Wl,/nix/store/451lmaz6gc7dxjhliyywywpb4fgbwad1-libxext-1.3.6/lib -Wl,-rpath -Wl,/nix/store/bzc78zhlja8kvpq2lxlh2f9y622bcpfd-libglvnd-1.7.0/lib -Wl,-rpath -Wl,/nix/store/32n7h6j754ipgjp08pisj3jzng00fbyr-libsm-1.2.6/lib -Wl,-rpath -Wl,/nix/store/gjy3cvnh1a2lkw0ld90anrxpabxqvaa9-libice-1.1.2/lib -Wl,-rpath -Wl,/nix/store/sqipwxa26zz6dadvawhy7xb66hs7zs8v-libx11-1.8.12/lib
/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/bash ../libtool --tag=CC   --mode=link gcc  -O2 -Wall    -o pixelcity driver.o -LPixelCity -lPixelCity -lXext -lGLU -lGL   -lSM -lICE -lX11  -lm
libtool: link: gcc -O2 -Wall -o pixelcity driver.o  -L/build/rss-glx_0.9.1/src/PixelCity /build/rss-glx_0.9.1/src/PixelCity/.libs/libPixelCity.a /nix/store/451lmaz6gc7dxjhliyywywpb4fgbwad1-libxext-1.3.6/lib/libXext.so -lGLU /nix/store/bzc78zhlja8kvpq2lxlh2f9y622bcpfd-libglvnd-1.7.0/lib/libGL.so /nix/store/32n7h6j754ipgjp08pisj3jzng00fbyr-libsm-1.2.6/lib/libSM.so /nix/store/gjy3cvnh1a2lkw0ld90anrxpabxqvaa9-libice-1.1.2/lib/libICE.so /nix/store/sqipwxa26zz6dadvawhy7xb66hs7zs8v-libx11-1.8.12/lib/libX11.so -lm -Wl,-rpath -Wl,/nix/store/451lmaz6gc7dxjhliyywywpb4fgbwad1-libxext-1.3.6/lib -Wl,-rpath -Wl,/nix/store/bzc78zhlja8kvpq2lxlh2f9y622bcpfd-libglvnd-1.7.0/lib -Wl,-rpath -Wl,/nix/store/32n7h6j754ipgjp08pisj3jzng00fbyr-libsm-1.2.6/lib -Wl,-rpath -Wl,/nix/store/gjy3cvnh1a2lkw0ld90anrxpabxqvaa9-libice-1.1.2/lib -Wl,-rpath -Wl,/nix/store/sqipwxa26zz6dadvawhy7xb66hs7zs8v-libx11-1.8.12/lib -Wl,-rpath -Wl,/nix/store/451lmaz6gc7dxjhliyywywpb4fgbwad1-libxext-1.3.6/lib -Wl,-rpath -Wl,/nix/store/bzc78zhlja8kvpq2lxlh2f9y622bcpfd-libglvnd-1.7.0/lib -Wl,-rpath -Wl,/nix/store/32n7h6j754ipgjp08pisj3jzng00fbyr-libsm-1.2.6/lib -Wl,-rpath -Wl,/nix/store/gjy3cvnh1a2lkw0ld90anrxpabxqvaa9-libice-1.1.2/lib -Wl,-rpath -Wl,/nix/store/sqipwxa26zz6dadvawhy7xb66hs7zs8v-libx11-1.8.12/lib
/nix/store/v9zpzmigqkcjrw1jpf0zjc49y47cm55s-binutils-2.44/bin/ld: /build/rss-glx_0.9.1/src/PixelCity/.libs/libPixelCity.a(Deco.o): undefined reference to symbol &#x27;_ZTVN10__cxxabiv121__vmi_class_type_infoE@@CXXABI_1.3&#x27;
/nix/store/v9zpzmigqkcjrw1jpf0zjc49y47cm55s-binutils-2.44/bin/ld: /nix/store/gnpwfj9gpk8ll7dhf65a6r5gjbs4qbap-gcc-14.3.0-lib/lib/libstdc++.so.6: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:617: pixelcity] Error 1
make[3]: Leaving directory &#x27;/build/rss-glx_0.9.1/src&#x27;
make[2]: *** [Makefile:1037: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/rss-glx_0.9.1/src&#x27;
make[1]: *** [Makefile:312: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/rss-glx_0.9.1&#x27;
make: *** [Makefile:241: all] Error 2</pre>
