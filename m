From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgif: 0.5.1 -> 0.5.2
Date: Thu, 26 Mar 2026 05:23:51 +0000
Message-ID: <493052.c4131772390@nixpkgs.nixlore.dev>
In-Reply-To: <493052@nixpkgs.nixlore.dev>
References: <493052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493052#issuecomment-4131772390
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493052`
Commit: `cf19d2ad83eb839b22ecdd6c9dd3fdc455b516f4`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- documenso
- nip2

  :white_check_mark: 77 packages built:

- bluesky-pds
- btc-rpc-explorer
- cgif
- chatd
- convertx
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- docuseal
- ente-desktop
- factoriolab
- faircamp
- fastmail-desktop
- gancio
- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- imaginary
- imgproxy
- immich
- lanraragi
- lemmy-ui
- librechat
- mastodon
- netlify-cli
- opencloud
- photoprism
- pleroma
- previewqt
- psitransfer
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.scooby
- python313Packages.scooby.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvips
- python314Packages.pyvips.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.scooby
- python314Packages.scooby.dist
- qq
- repath-studio
- rocketchat-desktop
- rubyPackages.ruby-vips (rubyPackages_3_4.ruby-vips)
- rubyPackages_3_3.ruby-vips
- rubyPackages_4_0.ruby-vips
- sharkey
- snapweb
- ueberzugpp
- vips
- vips.bin
- vips.dev
- vips.devdoc
- vips.man
- vips_8_17
- vips_8_17.bin
- vips_8_17.dev
- vips_8_17.devdoc
- vips_8_17.man
- vipsdisp
- waveterm
- ytfzf
- zipline

---

Error logs: `x86_64-linux`

documenso
<pre>npm error gyp ERR! cwd /build/source/node_modules/canvas
npm error gyp ERR! node -v v24.14.0
npm error gyp ERR! node-gyp -v v12.2.0
npm error gyp ERR! $npm_package_name canvas
npm error gyp ERR! $npm_package_version 2.11.2
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/4pl6afcwfmv0xn65r7mqjy3avpb785j9-nodejs-slim-24.14.0/bin/node /nix/store/sma9mk6iadva3r3b52a5zx8dmnaai4bl-nodejs-slim-24.14.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/build/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/build/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/build/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:508:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1100:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:305:5)
npm error node-pre-gyp ERR! System Linux 6.18.18
npm error node-pre-gyp ERR! command &quot;/nix/store/4pl6afcwfmv0xn65r7mqjy3avpb785j9-nodejs-slim-24.14.0/bin/node&quot; &quot;/build/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /build/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.14.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

nip2
<pre>/nix/store/4lsi1w9paqi22y1vn29ix5l5gvjikzqy-glib-2.86.3-dev/include/glib-2.0/glib/gtypes.h:580:8: note: declared here
  580 | struct _GTimeVal
      |        ^~~~~~~~~
vipsobject.c: In function &#x27;vo_free&#x27;:
vipsobject.c:74:9: warning: &#x27;vips_free&#x27; is deprecated: Use &#x27;g_free&#x27; instead [-Wdeprecated-declarations]
   74 |         im_free( vo );
      |         ^~~~~~~
In file included from /nix/store/kiac6n81dac40krw8skzh4l99792cyd2-vips-8.18.1-dev/include/vips/vips7compat.h:1764,
                 from /nix/store/kiac6n81dac40krw8skzh4l99792cyd2-vips-8.18.1-dev/include/vips/vips.h:147,
                 from ip.h:159:
/nix/store/kiac6n81dac40krw8skzh4l99792cyd2-vips-8.18.1-dev/include/vips/almostdeprecated.h:450:5: note: declared here
  450 | int vips_free(void *buf);
      |     ^~~~~~~~~
make[3]: *** [Makefile:960: nip2-vipsobject.o] Error 1
make[3]: Leaving directory &#x27;/build/nip2-8.9.1/src&#x27;
make[2]: *** [Makefile:2889: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/nip2-8.9.1/src&#x27;
make[1]: *** [Makefile:565: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/nip2-8.9.1&#x27;
make: *** [Makefile:430: all] Error 2</pre>
