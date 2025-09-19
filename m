From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.17.1 -> 8.17.2
Date: Fri, 19 Sep 2025 19:32:39 +0000
Message-ID: <442679.c3313565021@nixpkgs.nixlore.dev>
In-Reply-To: <442679@nixpkgs.nixlore.dev>
References: <442679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442679#issuecomment-3313565021
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442679`
Commit: `be2c39e198a981dbc79fa80b740fe6e641b0f897`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- nodePackages_latest.joplin
- previewqt

  :white_check_mark: 65 packages built:

- bluesky-pds
- btc-rpc-explorer
- chatd
- ente-desktop
- factoriolab
- faircamp
- gancio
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
- pingvin-share.backend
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
- rubyPackages_3_1.ruby-vips
- rubyPackages_3_2.ruby-vips
- rubyPackages_3_4.ruby-vips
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

---

Error logs: `x86_64-linux`

haskellPackages.gi-vips
<pre>GI/Vips/Objects/GInputStream.hs:104:1: error: [GHC-87110]
    Could not find module ‘GI.Gio.Objects.InputStream’.
    Use -v to see a list of the files searched for.
    |
104 | import qualified GI.Gio.Objects.InputStream as Gio.InputStream
    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[62 of 77] Compiling GI.Vips.Objects.Foreign[boot] ( GI/Vips/Objects/Foreign.hs-boot, dist/build/GI/Vips/Objects/Foreign.o-boot, dist/build/GI/Vips/Objects/Foreign.dyn_o-boot )
[63 of 77] Compiling GI.Vips.Objects.Foreign ( GI/Vips/Objects/Foreign.hs, dist/build/GI/Vips/Objects/Foreign.o, dist/build/GI/Vips/Objects/Foreign.dyn_o )
[64 of 77] Compiling GI.Vips.Objects.ForeignSave[boot] ( GI/Vips/Objects/ForeignSave.hs-boot, dist/build/GI/Vips/Objects/ForeignSave.o-boot, dist/build/GI/Vips/Objects/ForeignSave.dyn_o-boot )
[65 of 77] Compiling GI.Vips.Objects.ForeignSave ( GI/Vips/Objects/ForeignSave.hs, dist/build/GI/Vips/Objects/ForeignSave.o, dist/build/GI/Vips/Objects/ForeignSave.dyn_o )
[66 of 77] Compiling GI.Vips.Objects.ForeignLoad[boot] ( GI/Vips/Objects/ForeignLoad.hs-boot, dist/build/GI/Vips/Objects/ForeignLoad.o-boot, dist/build/GI/Vips/Objects/ForeignLoad.dyn_o-boot )
[67 of 77] Compiling GI.Vips.Objects.ForeignLoad ( GI/Vips/Objects/ForeignLoad.hs, dist/build/GI/Vips/Objects/ForeignLoad.o, dist/build/GI/Vips/Objects/ForeignLoad.dyn_o )
[69 of 77] Compiling GI.Vips.Functions ( GI/Vips/Functions.hs, dist/build/GI/Vips/Functions.o, dist/build/GI/Vips/Functions.dyn_o )
[70 of 77] Compiling GI.Vips.Structs.RefString[boot] ( GI/Vips/Structs/RefString.hs-boot, dist/build/GI/Vips/Structs/RefString.o-boot, dist/build/GI/Vips/Structs/RefString.dyn_o-boot )
[71 of 77] Compiling GI.Vips.Structs.RefString ( GI/Vips/Structs/RefString.hs, dist/build/GI/Vips/Structs/RefString.o, dist/build/GI/Vips/Structs/RefString.dyn_o )
[72 of 77] Compiling GI.Vips.Structs.SaveString[boot] ( GI/Vips/Structs/SaveString.hs-boot, dist/build/GI/Vips/Structs/SaveString.o-boot, dist/build/GI/Vips/Structs/SaveString.dyn_o-boot )
[73 of 77] Compiling GI.Vips.Structs.SaveString ( GI/Vips/Structs/SaveString.hs, dist/build/GI/Vips/Structs/SaveString.o, dist/build/GI/Vips/Structs/SaveString.dyn_o )
[74 of 77] Compiling GI.Vips.Structs.Semaphore[boot] ( GI/Vips/Structs/Semaphore.hs-boot, dist/build/GI/Vips/Structs/Semaphore.o-boot, dist/build/GI/Vips/Structs/Semaphore.dyn_o-boot )
[75 of 77] Compiling GI.Vips.Structs.Semaphore ( GI/Vips/Structs/Semaphore.hs, dist/build/GI/Vips/Structs/Semaphore.o, dist/build/GI/Vips/Structs/Semaphore.dyn_o )
[76 of 77] Compiling GI.Vips.Structs  ( GI/Vips/Structs.hs, dist/build/GI/Vips/Structs.o, dist/build/GI/Vips/Structs.dyn_o )</pre>

nodePackages_latest.joplin
<pre>npm error gyp ERR! System Linux 6.12.47
npm error gyp ERR! command &quot;/nix/store/a83yhhb3dibglaj5s80pxsr19s05d071-nodejs-24.8.0/bin/node&quot; &quot;/nix/store/a83yhhb3dibglaj5s80pxsr19s05d071-nodejs-24.8.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;build&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot; &quot;--module=/nix/store/0ymcjw0jr0n0wh5y2jzzlylxzg738zsf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release/canvas.node&quot; &quot;--module_name=canvas&quot; &quot;--module_path=/nix/store/0ymcjw0jr0n0wh5y2jzzlylxzg738zsf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release&quot; &quot;--napi_version=10&quot; &quot;--node_abi_napi=napi&quot; &quot;--napi_build_version=0&quot; &quot;--node_napi_label=node-v137&quot;
npm error gyp ERR! cwd /nix/store/0ymcjw0jr0n0wh5y2jzzlylxzg738zsf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas
npm error gyp ERR! node -v v24.8.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/a83yhhb3dibglaj5s80pxsr19s05d071-nodejs-24.8.0/bin/node /nix/store/a83yhhb3dibglaj5s80pxsr19s05d071-nodejs-24.8.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/store/0ymcjw0jr0n0wh5y2jzzlylxzg738zsf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/store/0ymcjw0jr0n0wh5y2jzzlylxzg738zsf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/store/0ymcjw0jr0n0wh5y2jzzlylxzg738zsf-joplin-3.2.3/lib/node_modules/joplin/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:508:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:305:5)
npm error node-pre-gyp ERR! System Linux 6.12.47
npm error node-pre-gyp ERR! command &quot;/nix/store/a83yhhb3dibglaj5s80pxsr19s05d071-nodejs-24.8.0/bin/node&quot; &quot;/nix/store/0ymcjw0jr0n0wh5y2jzzlylxzg738zsf-joplin-3.2.3/lib/node_modules/joplin/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/store/0ymcjw0jr0n0wh5y2jzzlylxzg738zsf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.8.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
\npm error A complete log of this run can be found in: /build/.npm/_logs/2025-09-19T18_55_23_839Z-debug-0.log
\</pre>

previewqt
<pre>-- Found OpenGL: /nix/store/pgxicv9xgn7y4wlamnlwzh2frlcfi2f5-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/kqr3scfsa4gcizp8c5852x8dq1b2mbd6-vulkan-headers-1.4.321.0/include
-- Found Cups: /nix/store/zkpfddh7v4svk76afsc1bbbvqapzjpir-cups-2.4.12-lib/lib/libcups.so (found version &quot;2.4.12&quot;)
-- Found ImageMagick: /nix/store/xvrvpcj3rw3fdv7chhxl39abip0mm8rj-imagemagick-7.1.2-3/lib/libMagick++-7.Q16HDRI.so
-- Found PkgConfig: /nix/store/05h9vfzhqf7l6w1xczixici2ldw9y788-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;libraw&#x27;
--   Found libraw, version 0.21.4
-- Checking for module &#x27;libraw_r&#x27;
--   Found libraw_r, version 0.21.4
-- Found LibRaw: /nix/store/4j62lz5kxczfgnv13d981pfpsb2g7zps-libraw-0.21.4-lib/lib/libraw.so (found version &quot;0.21.4&quot;)
CMake Error at /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
  Could NOT find DevIL (missing: IL_LIBRARIES ILU_LIBRARIES IL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindDevIL.cmake:100 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  CMakeLists.txt:278 (find_package)

-- Configuring incomplete, errors occurred!</pre>
