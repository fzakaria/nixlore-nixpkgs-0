From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vips: 8.18.2 -> 8.18.3
Date: Thu, 02 Jul 2026 13:26:17 +0000
Message-ID: <537730.c4866232429@nixpkgs.nixlore.dev>
In-Reply-To: <537730@nixpkgs.nixlore.dev>
References: <537730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537730#issuecomment-4866232429
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like on master / unstable, `documenso` was already broken before the update.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537730`
Commit: `8bd87e8605375cf79dc7a00e0f1908d3eac7d8fe`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- documenso

  :white_check_mark: 53 packages built:

- bluesky-pds
- btc-rpc-explorer
- chatd
- convertx
- copyparty-full-buggy
- copyparty-most
- docuseal
- ente-desktop
- factoriolab
- faircamp
- fastmail-desktop
- gancio
- haskellPackages.gi-vips
- imaginary
- imgproxy
- lanraragi
- lemmy-ui
- librechat
- mastodon
- musicfree-desktop
- netlify-cli
- nip2
- opencloud
- papra
- photoprism
- pleroma
- previewqt
- psitransfer
- python313Packages.fast-simplification
- python313Packages.gstools
- python313Packages.pykrige
- python313Packages.pyvips
- python313Packages.pyvista
- python313Packages.scooby
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.pykrige
- python314Packages.pyvips
- python314Packages.pyvista
- python314Packages.scooby
- repath-studio
- rocketchat-desktop
- rubyPackages.ruby-vips (rubyPackages_3_4.ruby-vips)
- rubyPackages_3_3.ruby-vips
- rubyPackages_4_0.ruby-vips
- sharkey
- snapweb
- ueberzugpp
- vips
- vipsdisp
- waveterm
- ytfzf
- zipline

---

documenso
<pre>npm error gyp ERR! cwd /build/source/node_modules/canvas
npm error gyp ERR! node -v v24.16.0
npm error gyp ERR! node-gyp -v v12.3.0
npm error gyp ERR! $npm_package_name canvas
npm error gyp ERR! $npm_package_version 2.11.2
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/scl9b1j2vsl07pp54ahy455232ka7bz5-nodejs-slim-24.16.0/bin/node /nix/store/d92cn3k9m5jbbyaysn723bk7vmaxnb47-nodejs-slim-24.16.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/build/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/build/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/build/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:509:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1124:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:306:5)
npm error node-pre-gyp ERR! System Linux 7.1.2
npm error node-pre-gyp ERR! command &quot;/nix/store/scl9b1j2vsl07pp54ahy455232ka7bz5-nodejs-slim-24.16.0/bin/node&quot; &quot;/build/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /build/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.16.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
