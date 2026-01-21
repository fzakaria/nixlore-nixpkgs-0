From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick6: 6.9.13-10 -> 6.9.13-38
Date: Wed, 21 Jan 2026 23:41:00 +0000
Message-ID: <482465.c3781649682@nixpkgs.nixlore.dev>
In-Reply-To: <482465@nixpkgs.nixlore.dev>
References: <482465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482465#issuecomment-3781649682
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482465`
Commit: `99ab01875ed2b2b5553c26b611dd4ee95e2cb8ea`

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
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/x0jwcfn3nh7g1qcdhd44pphscjlbw75n-pfstools-2.2.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/x0jwcfn3nh7g1qcdhd44pphscjlbw75n-pfstools-2.2.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/x0jwcfn3nh7g1qcdhd44pphscjlbw75n-pfstools-2.2.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/x0jwcfn3nh7g1qcdhd44pphscjlbw75n-pfstools-2.2.0/share/doc/pfstools -DCMAKE_INSTALL_INFODIR=/nix/store/x0jwcfn3nh7g1qcdhd44pphscjlbw75n-pfstools-2.2.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/vhv078l9gzx33x4v7q93847r6jgd3ry1-pfstools-2.2.0-man/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/qnsljzkqg4dk9k0v5ljxg51wgs33fzzl-pfstools-2.2.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/x0jwcfn3nh7g1qcdhd44pphscjlbw75n-pfstools-2.2.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/x0jwcfn3nh7g1qcdhd44pphscjlbw75n-pfstools-2.2.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/x0jwcfn3nh7g1qcdhd44pphscjlbw75n-pfstools-2.2.0/lib -DCMAKE_STRIP=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/x0jwcfn3nh7g1qcdhd44pphscjlbw75n-pfstools-2.2.0 -DWITH_MATLAB=false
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
gcc -DHAVE_CONFIG_H -I. -I.. -I../src   -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -I/nix/store/3azhadi7whwgvdnfmpni6q28iziyp8dd-imagemagick-6.9.13-38-dev/include/ImageMagick-6 -O2 -Wall  -c -o matrixview-matrixview_textures.o `test -f &#x27;matrixview_textures.c&#x27; || echo &#x27;./&#x27;`matrixview_textures.c
/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool --tag=CC   --mode=link gcc -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -I/nix/store/3azhadi7whwgvdnfmpni6q28iziyp8dd-imagemagick-6.9.13-38-dev/include/ImageMagick-6 -O2 -Wall    -o matrixview matrixview-driver.o matrixview-matrixview.o matrixview-matrixview_textures.o -lbz2  -L/nix/store/rw6jid6jkffl9rlx22x6zp8fsaya3ngm-imagemagick-6.9.13-38/lib -lMagickWand-6.Q16 -lMagickCore-6.Q16 -lXext -lGLU -lGL   -lSM -lICE -lX11  -lm
libtool: link: gcc -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -fopenmp -DMAGICKCORE_HDRI_ENABLE=0 -DMAGICKCORE_QUANTUM_DEPTH=16 -I/nix/store/3azhadi7whwgvdnfmpni6q28iziyp8dd-imagemagick-6.9.13-38-dev/include/ImageMagick-6 -O2 -Wall -o matrixview matrixview-driver.o matrixview-matrixview.o matrixview-matrixview_textures.o  /nix/store/0c22zivvf0yspdvr2960rvmjgiwwi5wm-bzip2-1.0.8/lib/libbz2.so -L/nix/store/rw6jid6jkffl9rlx22x6zp8fsaya3ngm-imagemagick-6.9.13-38/lib /nix/store/rw6jid6jkffl9rlx22x6zp8fsaya3ngm-imagemagick-6.9.13-38/lib/libMagickWand-6.Q16.so /nix/store/rw6jid6jkffl9rlx22x6zp8fsaya3ngm-imagemagick-6.9.13-38/lib/libMagickCore-6.Q16.so /nix/store/zshby6nalhw4mvap0rr97hv042808c2k-libxext-1.3.6/lib/libXext.so -lGLU /nix/store/x4sc437gdbhrfbm4b0hja9lfv38njvi1-libglvnd-1.7.0/lib/libGL.so /nix/store/s3syj0fs1a4rfi51fvgjmngagfyiiz9i-libsm-1.2.6/lib/libSM.so /nix/store/7yr1yymvbrkqyqxfp6hf0y7k2f8s91c7-libice-1.1.2/lib/libICE.so /nix/store/ii3ybky5dqjikcrw7vdnh1j76ssy0ycm-libx11-1.8.12/lib/libX11.so -lm -fopenmp -pthread -Wl,-rpath -Wl,/nix/store/0c22zivvf0yspdvr2960rvmjgiwwi5wm-bzip2-1.0.8/lib -Wl,-rpath -Wl,/nix/store/rw6jid6jkffl9rlx22x6zp8fsaya3ngm-imagemagick-6.9.13-38/lib -Wl,-rpath -Wl,/nix/store/zshby6nalhw4mvap0rr97hv042808c2k-libxext-1.3.6/lib -Wl,-rpath -Wl,/nix/store/x4sc437gdbhrfbm4b0hja9lfv38njvi1-libglvnd-1.7.0/lib -Wl,-rpath -Wl,/nix/store/s3syj0fs1a4rfi51fvgjmngagfyiiz9i-libsm-1.2.6/lib -Wl,-rpath -Wl,/nix/store/7yr1yymvbrkqyqxfp6hf0y7k2f8s91c7-libice-1.1.2/lib -Wl,-rpath -Wl,/nix/store/ii3ybky5dqjikcrw7vdnh1j76ssy0ycm-libx11-1.8.12/lib -Wl,-rpath -Wl,/nix/store/0c22zivvf0yspdvr2960rvmjgiwwi5wm-bzip2-1.0.8/lib -Wl,-rpath -Wl,/nix/store/rw6jid6jkffl9rlx22x6zp8fsaya3ngm-imagemagick-6.9.13-38/lib -Wl,-rpath -Wl,/nix/store/zshby6nalhw4mvap0rr97hv042808c2k-libxext-1.3.6/lib -Wl,-rpath -Wl,/nix/store/x4sc437gdbhrfbm4b0hja9lfv38njvi1-libglvnd-1.7.0/lib -Wl,-rpath -Wl,/nix/store/s3syj0fs1a4rfi51fvgjmngagfyiiz9i-libsm-1.2.6/lib -Wl,-rpath -Wl,/nix/store/7yr1yymvbrkqyqxfp6hf0y7k2f8s91c7-libice-1.1.2/lib -Wl,-rpath -Wl,/nix/store/ii3ybky5dqjikcrw7vdnh1j76ssy0ycm-libx11-1.8.12/lib
/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash ../libtool --tag=CC   --mode=link gcc  -O2 -Wall    -o pixelcity driver.o -LPixelCity -lPixelCity -lXext -lGLU -lGL   -lSM -lICE -lX11  -lm
libtool: link: gcc -O2 -Wall -o pixelcity driver.o  -L/build/rss-glx_0.9.1/src/PixelCity /build/rss-glx_0.9.1/src/PixelCity/.libs/libPixelCity.a /nix/store/zshby6nalhw4mvap0rr97hv042808c2k-libxext-1.3.6/lib/libXext.so -lGLU /nix/store/x4sc437gdbhrfbm4b0hja9lfv38njvi1-libglvnd-1.7.0/lib/libGL.so /nix/store/s3syj0fs1a4rfi51fvgjmngagfyiiz9i-libsm-1.2.6/lib/libSM.so /nix/store/7yr1yymvbrkqyqxfp6hf0y7k2f8s91c7-libice-1.1.2/lib/libICE.so /nix/store/ii3ybky5dqjikcrw7vdnh1j76ssy0ycm-libx11-1.8.12/lib/libX11.so -lm -Wl,-rpath -Wl,/nix/store/zshby6nalhw4mvap0rr97hv042808c2k-libxext-1.3.6/lib -Wl,-rpath -Wl,/nix/store/x4sc437gdbhrfbm4b0hja9lfv38njvi1-libglvnd-1.7.0/lib -Wl,-rpath -Wl,/nix/store/s3syj0fs1a4rfi51fvgjmngagfyiiz9i-libsm-1.2.6/lib -Wl,-rpath -Wl,/nix/store/7yr1yymvbrkqyqxfp6hf0y7k2f8s91c7-libice-1.1.2/lib -Wl,-rpath -Wl,/nix/store/ii3ybky5dqjikcrw7vdnh1j76ssy0ycm-libx11-1.8.12/lib -Wl,-rpath -Wl,/nix/store/zshby6nalhw4mvap0rr97hv042808c2k-libxext-1.3.6/lib -Wl,-rpath -Wl,/nix/store/x4sc437gdbhrfbm4b0hja9lfv38njvi1-libglvnd-1.7.0/lib -Wl,-rpath -Wl,/nix/store/s3syj0fs1a4rfi51fvgjmngagfyiiz9i-libsm-1.2.6/lib -Wl,-rpath -Wl,/nix/store/7yr1yymvbrkqyqxfp6hf0y7k2f8s91c7-libice-1.1.2/lib -Wl,-rpath -Wl,/nix/store/ii3ybky5dqjikcrw7vdnh1j76ssy0ycm-libx11-1.8.12/lib
/nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: /build/rss-glx_0.9.1/src/PixelCity/.libs/libPixelCity.a(Deco.o): undefined reference to symbol &#x27;_ZTVN10__cxxabiv121__vmi_class_type_infoE@@CXXABI_1.3&#x27;
/nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: /nix/store/xc0ga87wdclrx54qjaryahkkmkmqi9qz-gcc-15.2.0-lib/lib/libstdc++.so.6: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:617: pixelcity] Error 1
make[3]: Leaving directory &#x27;/build/rss-glx_0.9.1/src&#x27;
make[2]: *** [Makefile:1037: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/rss-glx_0.9.1/src&#x27;
make[1]: *** [Makefile:312: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/rss-glx_0.9.1&#x27;
make: *** [Makefile:241: all] Error 2</pre>
