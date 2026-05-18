From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick6: 6.9.13-38 -> 6.9.13-48
Date: Mon, 18 May 2026 09:41:47 +0000
Message-ID: <521501.c4476390499@nixpkgs.nixlore.dev>
In-Reply-To: <521501@nixpkgs.nixlore.dev>
References: <521501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521501#issuecomment-4476390499
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521501`
Commit: `8e4ab0a26e041c7145a56da63bc3868110f1554f`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- haskellPackages.HDRUtils
- haskellPackages.HDRUtils.doc
- pfstools
- pfstools.dev
- pfstools.man
- rss-glx

  :white_check_mark: 10 packages built:

- imagemagick6
- imagemagick6.dev
- imagemagick6.doc
- imagemagick6Big
- imagemagick6Big.dev
- imagemagick6Big.doc
- imagemagick6_light
- imagemagick6_light.dev
- imagemagick6_light.doc
- nixpkgs-manual

---

Error logs: `x86_64-linux`

pfstools
<pre>Hunk #1 succeeded at 331 (offset 11 lines).
applying patch /nix/store/wlhvlxvc1rp2khjk82v89sc6qx9im6z2-pfsalign.patch
patching file src/camera/CMakeLists.txt
Hunk #1 succeeded at 9 with fuzz 2.
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/n6f5wky2iy63filrz48vgqlc49i747x1-pfstools-2.2.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/n6f5wky2iy63filrz48vgqlc49i747x1-pfstools-2.2.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/n6f5wky2iy63filrz48vgqlc49i747x1-pfstools-2.2.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/n6f5wky2iy63filrz48vgqlc49i747x1-pfstools-2.2.0/share/doc/pfstools -DCMAKE_INSTALL_INFODIR=/nix/store/n6f5wky2iy63filrz48vgqlc49i747x1-pfstools-2.2.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/vbs9hww11p4p8m8qfapgpyqfyh18kjik-pfstools-2.2.0-man/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/6sb8qln57ac9c0r1zyq15zry63d0pldm-pfstools-2.2.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/n6f5wky2iy63filrz48vgqlc49i747x1-pfstools-2.2.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/n6f5wky2iy63filrz48vgqlc49i747x1-pfstools-2.2.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/n6f5wky2iy63filrz48vgqlc49i747x1-pfstools-2.2.0/lib -DCMAKE_STRIP=/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/n6f5wky2iy63filrz48vgqlc49i747x1-pfstools-2.2.0 -DWITH_MATLAB=false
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
gcc -DHAVE_CONFIG_H -I. -I.. -I../src   -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -I/nix/store/393ygxfrah4yygn055va2q3415mrg47i-imagemagick-6.9.13-48-dev/include/ImageMagick-6 -O2 -Wall  -c -o matrixview-matrixview_textures.o `test -f &#x27;matrixview_textures.c&#x27; || echo &#x27;./&#x27;`matrixview_textures.c
/nix/store/3hgg7pr65imdrifqqh3flg3arvkc2r22-bash-5.3p3/bin/bash ../libtool --tag=CC   --mode=link gcc -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -I/nix/store/393ygxfrah4yygn055va2q3415mrg47i-imagemagick-6.9.13-48-dev/include/ImageMagick-6 -O2 -Wall    -o matrixview matrixview-driver.o matrixview-matrixview.o matrixview-matrixview_textures.o -lbz2  -L/nix/store/3al8n5wjlka99id133xkm2a58d8hwbsp-imagemagick-6.9.13-48/lib -lMagickWand-6.Q16 -lMagickCore-6.Q16 -lXext -lGLU -lGL   -lSM -lICE -lX11  -lm
libtool: link: gcc -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -I/nix/store/393ygxfrah4yygn055va2q3415mrg47i-imagemagick-6.9.13-48-dev/include/ImageMagick-6 -O2 -Wall -o matrixview matrixview-driver.o matrixview-matrixview.o matrixview-matrixview_textures.o  /nix/store/c9gi6iyyki9z92gycdb13wbpjqxwsxis-bzip2-1.0.8/lib/libbz2.so -L/nix/store/3al8n5wjlka99id133xkm2a58d8hwbsp-imagemagick-6.9.13-48/lib /nix/store/3al8n5wjlka99id133xkm2a58d8hwbsp-imagemagick-6.9.13-48/lib/libMagickWand-6.Q16.so /nix/store/3al8n5wjlka99id133xkm2a58d8hwbsp-imagemagick-6.9.13-48/lib/libMagickCore-6.Q16.so /nix/store/4s53fg7fq2las9cmbzrbklmhvsff6hq9-libxext-1.3.6/lib/libXext.so -lGLU /nix/store/208r91rq2yr19cxqldvj8qf47bcvrxmq-libglvnd-1.7.0/lib/libGL.so /nix/store/lickmng2hcs2qp27cclmv2hx2796q8il-libsm-1.2.6/lib/libSM.so /nix/store/hi5inxnz0zfml9nrs5lhjmpiim8j8777-libice-1.1.2/lib/libICE.so /nix/store/k4959ixlc96j07hkbafb7ngypir7fkwq-libx11-1.8.12/lib/libX11.so -lm -fopenmp -pthread -Wl,-rpath -Wl,/nix/store/c9gi6iyyki9z92gycdb13wbpjqxwsxis-bzip2-1.0.8/lib -Wl,-rpath -Wl,/nix/store/3al8n5wjlka99id133xkm2a58d8hwbsp-imagemagick-6.9.13-48/lib -Wl,-rpath -Wl,/nix/store/4s53fg7fq2las9cmbzrbklmhvsff6hq9-libxext-1.3.6/lib -Wl,-rpath -Wl,/nix/store/208r91rq2yr19cxqldvj8qf47bcvrxmq-libglvnd-1.7.0/lib -Wl,-rpath -Wl,/nix/store/lickmng2hcs2qp27cclmv2hx2796q8il-libsm-1.2.6/lib -Wl,-rpath -Wl,/nix/store/hi5inxnz0zfml9nrs5lhjmpiim8j8777-libice-1.1.2/lib -Wl,-rpath -Wl,/nix/store/k4959ixlc96j07hkbafb7ngypir7fkwq-libx11-1.8.12/lib -Wl,-rpath -Wl,/nix/store/c9gi6iyyki9z92gycdb13wbpjqxwsxis-bzip2-1.0.8/lib -Wl,-rpath -Wl,/nix/store/3al8n5wjlka99id133xkm2a58d8hwbsp-imagemagick-6.9.13-48/lib -Wl,-rpath -Wl,/nix/store/4s53fg7fq2las9cmbzrbklmhvsff6hq9-libxext-1.3.6/lib -Wl,-rpath -Wl,/nix/store/208r91rq2yr19cxqldvj8qf47bcvrxmq-libglvnd-1.7.0/lib -Wl,-rpath -Wl,/nix/store/lickmng2hcs2qp27cclmv2hx2796q8il-libsm-1.2.6/lib -Wl,-rpath -Wl,/nix/store/hi5inxnz0zfml9nrs5lhjmpiim8j8777-libice-1.1.2/lib -Wl,-rpath -Wl,/nix/store/k4959ixlc96j07hkbafb7ngypir7fkwq-libx11-1.8.12/lib
/nix/store/3hgg7pr65imdrifqqh3flg3arvkc2r22-bash-5.3p3/bin/bash ../libtool --tag=CC   --mode=link gcc  -O2 -Wall    -o pixelcity driver.o -LPixelCity -lPixelCity -lXext -lGLU -lGL   -lSM -lICE -lX11  -lm
libtool: link: gcc -O2 -Wall -o pixelcity driver.o  -L/build/rss-glx_0.9.1/src/PixelCity /build/rss-glx_0.9.1/src/PixelCity/.libs/libPixelCity.a /nix/store/4s53fg7fq2las9cmbzrbklmhvsff6hq9-libxext-1.3.6/lib/libXext.so -lGLU /nix/store/208r91rq2yr19cxqldvj8qf47bcvrxmq-libglvnd-1.7.0/lib/libGL.so /nix/store/lickmng2hcs2qp27cclmv2hx2796q8il-libsm-1.2.6/lib/libSM.so /nix/store/hi5inxnz0zfml9nrs5lhjmpiim8j8777-libice-1.1.2/lib/libICE.so /nix/store/k4959ixlc96j07hkbafb7ngypir7fkwq-libx11-1.8.12/lib/libX11.so -lm -Wl,-rpath -Wl,/nix/store/4s53fg7fq2las9cmbzrbklmhvsff6hq9-libxext-1.3.6/lib -Wl,-rpath -Wl,/nix/store/208r91rq2yr19cxqldvj8qf47bcvrxmq-libglvnd-1.7.0/lib -Wl,-rpath -Wl,/nix/store/lickmng2hcs2qp27cclmv2hx2796q8il-libsm-1.2.6/lib -Wl,-rpath -Wl,/nix/store/hi5inxnz0zfml9nrs5lhjmpiim8j8777-libice-1.1.2/lib -Wl,-rpath -Wl,/nix/store/k4959ixlc96j07hkbafb7ngypir7fkwq-libx11-1.8.12/lib -Wl,-rpath -Wl,/nix/store/4s53fg7fq2las9cmbzrbklmhvsff6hq9-libxext-1.3.6/lib -Wl,-rpath -Wl,/nix/store/208r91rq2yr19cxqldvj8qf47bcvrxmq-libglvnd-1.7.0/lib -Wl,-rpath -Wl,/nix/store/lickmng2hcs2qp27cclmv2hx2796q8il-libsm-1.2.6/lib -Wl,-rpath -Wl,/nix/store/hi5inxnz0zfml9nrs5lhjmpiim8j8777-libice-1.1.2/lib -Wl,-rpath -Wl,/nix/store/k4959ixlc96j07hkbafb7ngypir7fkwq-libx11-1.8.12/lib
/nix/store/i7mdvmliqcb5lz0nqija8rq55vws6gi8-binutils-2.44/bin/ld: /build/rss-glx_0.9.1/src/PixelCity/.libs/libPixelCity.a(Deco.o): undefined reference to symbol &#x27;_ZTVN10__cxxabiv121__vmi_class_type_infoE@@CXXABI_1.3&#x27;
/nix/store/i7mdvmliqcb5lz0nqija8rq55vws6gi8-binutils-2.44/bin/ld: /nix/store/ybp235ps7m4yd85v0pgvqkhd4xmxf6jq-gcc-14.3.0-lib/lib/libstdc++.so.6: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:617: pixelcity] Error 1
make[3]: Leaving directory &#x27;/build/rss-glx_0.9.1/src&#x27;
make[2]: *** [Makefile:1037: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/rss-glx_0.9.1/src&#x27;
make[1]: *** [Makefile:312: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/rss-glx_0.9.1&#x27;
make: *** [Makefile:241: all] Error 2</pre>
