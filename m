From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.17.2 -> 8.17.3
Date: Sat, 01 Nov 2025 05:22:43 +0000
Message-ID: <457045.c3475798776@nixpkgs.nixlore.dev>
In-Reply-To: <457045@nixpkgs.nixlore.dev>
References: <457045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457045#issuecomment-3475798776
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457045`
Commit: `120671ec7683678e96a918385a44dc94b19d590e`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- nodePackages_latest.joplin
- pingvin-share.backend
- previewqt

  :white_check_mark: 68 packages built:

- bluesky-pds
- btc-rpc-explorer
- chatd
- documenso
- docuseal
- ente-desktop
- factoriolab
- faircamp
- gancio
- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- imaginary
- imgproxy
- immich
- joplin (nodePackages.joplin)
- lemmy-ui
- librechat
- mastodon
- netlify-cli
- nip2
- opencloud
- photoprism
- pingvin-share.frontend
- pleroma
- psitransfer
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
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
- qq
- rubyPackages.ruby-vips (rubyPackages_3_3.ruby-vips)
- rubyPackages_3_4.ruby-vips
- rubyPackages_3_5.ruby-vips
- sharkey
- snapweb
- ueberzugpp
- vips
- vips.bin
- vips.dev
- vips.devdoc
- vips.man
- vipsdisp
- walker
- waveterm
- ytfzf
- zipline

---

Error logs: `x86_64-linux`

nodePackages_latest.joplin
<pre>npm error gyp ERR! System Linux 6.12.35
npm error gyp ERR! command &quot;/nix/store/yln56wciplw21gnsljp5gkzyzc2n52ni-nodejs-24.11.0/bin/node&quot; &quot;/nix/store/yln56wciplw21gnsljp5gkzyzc2n52ni-nodejs-24.11.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;build&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot; &quot;--module=/nix/store/pwd5nsw4fnk7fv2irh1q9ljw8bs97icf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release/canvas.node&quot; &quot;--module_name=canvas&quot; &quot;--module_path=/nix/store/pwd5nsw4fnk7fv2irh1q9ljw8bs97icf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release&quot; &quot;--napi_version=10&quot; &quot;--node_abi_napi=napi&quot; &quot;--napi_build_version=0&quot; &quot;--node_napi_label=node-v137&quot;
npm error gyp ERR! cwd /nix/store/pwd5nsw4fnk7fv2irh1q9ljw8bs97icf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas
npm error gyp ERR! node -v v24.11.0
npm error gyp ERR! node-gyp -v v11.4.2
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/yln56wciplw21gnsljp5gkzyzc2n52ni-nodejs-24.11.0/bin/node /nix/store/yln56wciplw21gnsljp5gkzyzc2n52ni-nodejs-24.11.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/store/pwd5nsw4fnk7fv2irh1q9ljw8bs97icf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/store/pwd5nsw4fnk7fv2irh1q9ljw8bs97icf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/store/pwd5nsw4fnk7fv2irh1q9ljw8bs97icf-joplin-3.2.3/lib/node_modules/joplin/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:508:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:305:5)
npm error node-pre-gyp ERR! System Linux 6.12.35
npm error node-pre-gyp ERR! command &quot;/nix/store/yln56wciplw21gnsljp5gkzyzc2n52ni-nodejs-24.11.0/bin/node&quot; &quot;/nix/store/pwd5nsw4fnk7fv2irh1q9ljw8bs97icf-joplin-3.2.3/lib/node_modules/joplin/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/store/pwd5nsw4fnk7fv2irh1q9ljw8bs97icf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.11.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
\npm error A complete log of this run can be found in: /build/.npm/_logs/2025-11-01T04_56_52_961Z-debug-0.log
\</pre>

pingvin-share.backend
<pre>patching script interpreter paths in node_modules
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Environment variables loaded from prisma/.env
Prisma schema loaded from prisma/schema.prisma
Error:
Cannot find module &#x27;/build/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/cm7wxbyjw3cfsh76n9k20ha7sm0ppw90-prisma-6.18.0/lib/prisma/packages/cli/build/index.js

</pre>

previewqt
<pre>-- Found OpenGL: /nix/store/as2rg79vk4z7frb7hy27nmadc3fp1a4j-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/icyb0ffm7i4sajzphnf818firkqlx71h-vulkan-headers-1.4.328.0/include
-- Found Cups: /nix/store/d6spmgs7bvam7k32p15yx2wicr7cdf06-cups-2.4.14-lib/lib/libcups.so (found version &quot;2.4.14&quot;)
-- Found ImageMagick: /nix/store/fha5q12bpdy6n5w11f15i1pjl6qpwc09-imagemagick-7.1.2-8/lib/libMagick++-7.Q16HDRI.so
-- Found PkgConfig: /nix/store/0skggkamysbh0ksc3582lb69wzrpabcg-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;libraw&#x27;
--   Found libraw, version 0.21.4
-- Checking for module &#x27;libraw_r&#x27;
--   Found libraw_r, version 0.21.4
-- Found LibRaw: /nix/store/r4a5ns7hq5z7w660k0rr9k5synlwgj4w-libraw-0.21.4-lib/lib/libraw.so (found version &quot;0.21.4&quot;)
CMake Error at /nix/store/5bn5f4ivqf4xn19khh4kcg4ngnjs6spg-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find DevIL (missing: IL_LIBRARIES ILU_LIBRARIES IL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/5bn5f4ivqf4xn19khh4kcg4ngnjs6spg-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/5bn5f4ivqf4xn19khh4kcg4ngnjs6spg-cmake-4.1.2/share/cmake-4.1/Modules/FindDevIL.cmake:148 (find_package_handle_standard_args)
  CMakeLists.txt:278 (find_package)

-- Configuring incomplete, errors occurred!</pre>
