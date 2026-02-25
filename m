From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librep: fix build
Date: Wed, 25 Feb 2026 07:36:56 +0000
Message-ID: <493393.c3957392948@nixpkgs.nixlore.dev>
In-Reply-To: <493393@nixpkgs.nixlore.dev>
References: <493393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493393#issuecomment-3957392948
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#493393](https://github.com/NixOS/nixpkgs/pull/493393)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493393`
Commit: [`8ba5767ed61eca2439112309612e2e79f0a3c660`](https://github.com/NixOS/nixpkgs/commit/8ba5767ed61eca2439112309612e2e79f0a3c660) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ba5767ed61eca2439112309612e2e79f0a3c660..pull/493393/head))
Merge: [`c2953d602746ce47ff9b06192a53a1f6b73274de`](https://github.com/NixOS/nixpkgs/commit/c2953d602746ce47ff9b06192a53a1f6b73274de)

Logs: https://github.com/Nivalux/nixpkgs-review-gha/actions/runs/22362072898

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- librep
- rep-gtk
- sawfish

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- librep
- rep-gtk
- sawfish

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sawfish

  :white_check_mark: 2 packages built:

- librep
- rep-gtk

---

Error logs: `x86_64-darwin`

sawfish
<pre>make[1]: *** Waiting for unfinished jobs....
/nix/build/nix-3627-2139275468/source/src/.libs/client.o -&gt; ./.libexec/sawfish/client.o
/nix/build/nix-3627-2139275468/source/src/.libs/client.so -&gt; ./.libexec/sawfish/client.so
/nix/build/nix-3627-2139275468/source/src/.libs/gradient.la -&gt; ./.libexec/sawfish/wm/util/gradient.la
mkdir ./.libexec/sawfish/wm
mkdir ./.libexec/sawfish/wm/util
/nix/build/nix-3627-2139275468/source/src/.libs/gradient.lai -&gt; ./.libexec/sawfish/wm/util/gradient.lai
/nix/build/nix-3627-2139275468/source/src/.libs/gradient.o -&gt; ./.libexec/sawfish/wm/util/gradient.o
/nix/build/nix-3627-2139275468/source/src/.libs/gradient.so -&gt; ./.libexec/sawfish/wm/util/gradient.so
/nix/build/nix-3627-2139275468/source/src/.libs/*play-sample.* -&gt; ./.libexec/sawfish/wm/util/*play-sample.*
/nix/build/nix-3627-2139275468/source/src/.libs/selection.la -&gt; ./.libexec/sawfish/wm/util/selection.la
/nix/build/nix-3627-2139275468/source/src/.libs/selection.lai -&gt; ./.libexec/sawfish/wm/util/selection.lai
/nix/build/nix-3627-2139275468/source/src/.libs/selection.o -&gt; ./.libexec/sawfish/wm/util/selection.o
/nix/build/nix-3627-2139275468/source/src/.libs/selection.so -&gt; ./.libexec/sawfish/wm/util/selection.so
/nix/build/nix-3627-2139275468/source/src/.libs/x.la -&gt; ./.libexec/sawfish/wm/util/x.la
/nix/build/nix-3627-2139275468/source/src/.libs/x.lai -&gt; ./.libexec/sawfish/wm/util/x.lai
/nix/build/nix-3627-2139275468/source/src/.libs/x.o -&gt; ./.libexec/sawfish/wm/util/x.o
/nix/build/nix-3627-2139275468/source/src/.libs/x.so -&gt; ./.libexec/sawfish/wm/util/x.so
make[1]: Leaving directory &#x27;/nix/build/nix-3627-2139275468/source/src&#x27;
make: *** [Makefile:30: all] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sawfish

  :white_check_mark: 2 packages built:

- librep
- rep-gtk

---

Error logs: `aarch64-darwin`

sawfish
<pre>/nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib/rep/libtool --tag CC --mode=link --tag=CC clang -avoid-version -module -rpath /nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib/rep  -o gradient.la gradient.lo
2 warnings generated.
libtool: link: clang -Wl,-undefined -Wl,dynamic_lookup -Wl,-no_fixup_chains -o .libs/gradient.so -bundle  .libs/gradient.o
/nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib/rep/libtool --tag CC --mode=link --tag=CC clang -avoid-version -module -rpath /nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib/rep  -o x.la x.lo
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;gradient.la&quot; &amp;&amp; ln -s &quot;../gradient.la&quot; &quot;gradient.la&quot; )
libtool: link: clang -Wl,-undefined -Wl,dynamic_lookup -Wl,-no_fixup_chains -o .libs/x.so -bundle  .libs/x.o
/nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib/rep/libtool --tag CC --mode=link --tag=CC clang -avoid-version -module -rpath /nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib/rep  -o selection.la selection.lo
libtool: link: clang -Wl,-undefined -Wl,dynamic_lookup -Wl,-no_fixup_chains -o .libs/selection.so -bundle  .libs/selection.o
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;x.la&quot; &amp;&amp; ln -s &quot;../x.la&quot; &quot;x.la&quot; )
/nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib/rep/libtool --tag CC --mode=link --tag=CC clang -avoid-version -module -rpath /nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib/rep  -o client.la client.lo libclient_.lo -lX11 -L/nix/store/bihfdjz89332774hmnky9ka8c2408wmd-libx11-1.8.12/lib -lX11 -lXext -lXrender  -lICE -lSM -lXtst -L/nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib -lrep -lcrypt -lgmp -lm
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;selection.la&quot; &amp;&amp; ln -s &quot;../selection.la&quot; &quot;selection.la&quot; )
libtool: link: clang -o sawfish colors.o cursors.o display.o events.o fonts.o frames.o flippers.o functions.o images.o keys.o main.o multihead.o pixmap-cache.o property-cache.o server.o session.o stacking-list.o windows.o  -L/nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib /nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib/librep.dylib /nix/store/561dx368yy6fkgbfz6ckp1d52bvxs3nv-libxcrypt-4.5.2/lib/libcrypt.dylib -lgmp -lm -L/nix/store/ccc9k907n0b2dk4j3h42vg376ssscvwn-glib-2.86.3/lib -L/nix/store/na67w3kb6fblwvqik8jd9ynllxkpsrys-fontconfig-2.17.1-lib/lib -L/nix/store/s34kxs7c3bm9sf30rnmkc3q2shll72i3-freetype-2.13.3/lib -L/nix/store/z6240p7l6fmnr202181d1py4zi496jfi-pango-1.57.0/lib -L/nix/store/5dknw9wy464z2mrq5a72r201x2xmnlck-harfbuzz-12.3.0/lib -L/nix/store/yx09zn8ms3zqbagcp3jlni68icbh2h3v-libxft-2.3.9/lib -lpangoxft-1.0 -lpangoft2-1.0 -lpango-1.0 -lharfbuzz /nix/store/na67w3kb6fblwvqik8jd9ynllxkpsrys-fontconfig-2.17.1-lib/lib/libfontconfig.dylib /nix/store/s34kxs7c3bm9sf30rnmkc3q2shll72i3-freetype-2.13.3/lib/libfreetype.dylib -L/nix/store/m1i3gmkmsdrcbm9m2axajj604rsfdna6-zlib-1.3.1-static/lib -L/nix/store/zrcjwa4f88lphgsrvjfb6alxvhyyvgkj-zlib-1.3.1/lib -L/nix/store/ackbh62vksv270gr0185hhmbk34sfjw1-bzip2-1.0.8/lib -L/nix/store/j4sy8ayc2mq53fl9ajyjbmgia80bk01d-libpng-apng-1.6.54/lib -L/nix/store/7b9qkm8r162kaa17fvxshg40l9gcl1yp-brotli-1.2.0-lib/lib -lz /nix/store/ackbh62vksv270gr0185hhmbk34sfjw1-bzip2-1.0.8/lib/libbz2.dylib /nix/store/j4sy8ayc2mq53fl9ajyjbmgia80bk01d-libpng-apng-1.6.54/lib/libpng16.dylib -lbrotlidec -lpthread -L/nix/store/lvd3ryp2jiwibwwl5dmb2xcz48jykh3l-gdk-pixbuf-xlib-2.40.2/lib -L/nix/store/f1163x63f3pcy2b1si7n5xl06fj1mi53-gdk-pixbuf-2.44.5/lib -L/nix/store/bihfdjz89332774hmnky9ka8c2408wmd-libx11-1.8.12/lib -lgdk_pixbuf_xlib-2.0 -lgdk_pixbuf-2.0 -lgobject-2.0 -lglib-2.0 /nix/store/bihfdjz89332774hmnky9ka8c2408wmd-libx11-1.8.12/lib/libX11.dylib /nix/store/905kfaxbkbsg9xw706pyf075wm99p3la-libxrender-0.9.12/lib/libXrender.dylib /nix/store/x9p53c16fn7kcj661rgzcr3bnnkf8wmj-libice-1.1.2/lib/libICE.dylib /nix/store/5fjxricqsfky4k46kr929r5q1xbzwajc-libsm-1.2.6/lib/libSM.dylib /nix/store/m9nr9ajf9vj3820vvv1zpbj3qh3jdl8l-libxtst-1.2.5/lib/libXtst.dylib /nix/store/hd7pm0181fh6ip1xdmgqj1wbp6mzsmvg-libxinerama-1.1.6/lib/libXinerama.dylib /nix/store/ka7v8j8p6ibshan72xx9b016zbw7bw5s-libxrandr-1.5.5/lib/libXrandr.dylib /nix/store/yx09zn8ms3zqbagcp3jlni68icbh2h3v-libxft-2.3.9/lib/libXft.dylib /nix/store/wrv8sq7629f73d0y3rmnz5xyq4a1kd5d-libxext-1.3.7/lib/libXext.dylib -pthread
libtool: link: clang -Wl,-undefined -Wl,dynamic_lookup -Wl,-no_fixup_chains -o .libs/client.so -bundle  .libs/client.o .libs/libclient_.o   -L/nix/store/bihfdjz89332774hmnky9ka8c2408wmd-libx11-1.8.12/lib /nix/store/bihfdjz89332774hmnky9ka8c2408wmd-libx11-1.8.12/lib/libX11.dylib -lXext -lXrender -lICE -lSM -lXtst -L/nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib /nix/store/jcyxqrsqh2d9204bjk5nzssdxcinc0bm-librep-0.92.7/lib/librep.dylib -lcrypt /nix/store/35a4xm9sh4jkn25f9v3dmxzjp5xg4r8w-gmp-with-cxx-6.3.0/lib/libgmp.dylib -lm
ld: library not found for -lgmp
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:45: sawfish] Error 1
make[1]: *** Waiting for unfinished jobs....
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;client.la&quot; &amp;&amp; ln -s &quot;../client.la&quot; &quot;client.la&quot; )
make[1]: Leaving directory &#x27;/nix/build/nix-3189-4259821255/source/src&#x27;
make: *** [Makefile:30: all] Error 1</pre>
