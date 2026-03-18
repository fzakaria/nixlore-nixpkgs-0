From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.18.0 -> 8.18.1
Date: Wed, 18 Mar 2026 16:43:31 +0000
Message-ID: <501060.c4083993713@nixpkgs.nixlore.dev>
In-Reply-To: <501060@nixpkgs.nixlore.dev>
References: <501060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501060#issuecomment-4083993713
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501060`
Commit: `e20bc817730ddca69cab0702f8cd87d60ae39236`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- documenso
- nip2

  :white_check_mark: 70 packages built:

- bluesky-pds
- btc-rpc-explorer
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
- vipsdisp
- waveterm
- ytfzf
- zipline

---

Error logs: `x86_64-linux`

documenso
<pre>Validating consistency between /build/source/package-lock.json and /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps
Installing dependencies
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;auto-install-peers&quot;. This will stop working in the next major version of npm.
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/ajv failed: cache mode is &#x27;only-if-cached&#x27; but no cached response is available.
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

nip2
<pre>/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gtypes.h:580:8: note: declared here
  580 | struct _GTimeVal
      |        ^~~~~~~~~
vipsobject.c: In function &#x27;vo_free&#x27;:
vipsobject.c:74:9: warning: &#x27;vips_free&#x27; is deprecated: Use &#x27;g_free&#x27; instead [-Wdeprecated-declarations]
   74 |         im_free( vo );
      |         ^~~~~~~
In file included from /nix/store/bmz8a63v5frcg8n6l47z9wpgrka42izn-vips-8.18.1-dev/include/vips/vips7compat.h:1764,
                 from /nix/store/bmz8a63v5frcg8n6l47z9wpgrka42izn-vips-8.18.1-dev/include/vips/vips.h:147,
                 from ip.h:159:
/nix/store/bmz8a63v5frcg8n6l47z9wpgrka42izn-vips-8.18.1-dev/include/vips/almostdeprecated.h:450:5: note: declared here
  450 | int vips_free(void *buf);
      |     ^~~~~~~~~
make[3]: *** [Makefile:960: nip2-vipsobject.o] Error 1
make[3]: Leaving directory &#x27;/build/nip2-8.9.1/src&#x27;
make[2]: *** [Makefile:2889: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/nip2-8.9.1/src&#x27;
make[1]: *** [Makefile:565: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/nip2-8.9.1&#x27;
make: *** [Makefile:430: all] Error 2</pre>
