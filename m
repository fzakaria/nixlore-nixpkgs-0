From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.17.2 -> 8.17.3
Date: Sat, 01 Nov 2025 09:16:49 +0000
Message-ID: <457045.c3476046496@nixpkgs.nixlore.dev>
In-Reply-To: <457045@nixpkgs.nixlore.dev>
References: <457045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457045#issuecomment-3476046496
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457045`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/18992368285

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- nodePackages_latest.joplin
- opencloud
- pingvin-share.backend
- previewqt

  :white_check_mark: 67 packages built:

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
<pre>npm error gyp ERR! System Linux 6.11.0-1018-azure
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
npm error node-pre-gyp ERR! System Linux 6.11.0-1018-azure
npm error node-pre-gyp ERR! command &quot;/nix/store/yln56wciplw21gnsljp5gkzyzc2n52ni-nodejs-24.11.0/bin/node&quot; &quot;/nix/store/pwd5nsw4fnk7fv2irh1q9ljw8bs97icf-joplin-3.2.3/lib/node_modules/joplin/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/store/pwd5nsw4fnk7fv2irh1q9ljw8bs97icf-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.11.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
-npm error A complete log of this run can be found in: /build/.npm/_logs/2025-11-01T06_40_17_321Z-debug-0.log
-</pre>

opencloud
<pre>•2025-11-01T07:12:33Z ERR error while acknowledging event error=&quot;cannot ack event without message&quot; line=/build/source/services/search/pkg/service/event/debouncer.go:83 service=opencloud
•2025-11-01T07:12:33Z ERR error while acknowledging event error=&quot;cannot ack event without message&quot; line=/build/source/services/search/pkg/service/event/debouncer.go:83 service=opencloud
•2025-11-01T07:12:33Z ERR error while acknowledging event error=&quot;cannot ack event without message&quot; line=/build/source/services/search/pkg/service/event/debouncer.go:83 service=opencloud
•2025-11-01T07:12:33Z ERR error while acknowledging event error=&quot;cannot ack event without message&quot; line=/build/source/services/search/pkg/service/event/debouncer.go:83 service=opencloud
•2025-11-01T07:12:33Z ERR error while acknowledging event error=&quot;cannot ack event without message&quot; line=/build/source/services/search/pkg/service/event/debouncer.go:83 service=opencloud
•2025-11-01T07:12:33Z ERR error while acknowledging event error=&quot;cannot ack event without message&quot; line=/build/source/services/search/pkg/service/event/debouncer.go:83 service=opencloud
•2025-11-01T07:12:33Z ERR error while acknowledging event error=&quot;cannot ack event without message&quot; line=/build/source/services/search/pkg/service/event/debouncer.go:83 service=opencloud
•2025-11-01T07:12:33Z ERR error while acknowledging event error=&quot;cannot ack event without message&quot; line=/build/source/services/search/pkg/service/event/debouncer.go:83 service=opencloud
•

Summarizing 1 Failure:
  [FAIL] SpaceDebouncer [It] fires at the timeout even when continuously debounced
  /build/source/services/search/pkg/service/event/debouncer_test.go:116

Ran 17 of 17 Specs in 2.005 seconds
FAIL! -- 16 Passed | 1 Failed | 0 Pending | 0 Skipped
--- FAIL: TestEvent (2.01s)
FAIL
FAIL	github.com/opencloud-eu/opencloud/services/search/pkg/service/event	2.041s
FAIL</pre>

pingvin-share.backend
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Environment variables loaded from prisma/.env
Prisma schema loaded from prisma/schema.prisma
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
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

---
### `aarch64-linux`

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

Error logs: `aarch64-linux`

nodePackages_latest.joplin
<pre>npm error gyp ERR! System Linux 6.11.0-1018-azure
npm error gyp ERR! command &quot;/nix/store/12qw780l6ipajc7g1rm2d25yaa068f71-nodejs-24.11.0/bin/node&quot; &quot;/nix/store/12qw780l6ipajc7g1rm2d25yaa068f71-nodejs-24.11.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;build&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot; &quot;--module=/nix/store/kdhsznj0b95bgav8b01x65hagcc52pk9-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release/canvas.node&quot; &quot;--module_name=canvas&quot; &quot;--module_path=/nix/store/kdhsznj0b95bgav8b01x65hagcc52pk9-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release&quot; &quot;--napi_version=10&quot; &quot;--node_abi_napi=napi&quot; &quot;--napi_build_version=0&quot; &quot;--node_napi_label=node-v137&quot;
npm error gyp ERR! cwd /nix/store/kdhsznj0b95bgav8b01x65hagcc52pk9-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas
npm error gyp ERR! node -v v24.11.0
npm error gyp ERR! node-gyp -v v11.4.2
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/12qw780l6ipajc7g1rm2d25yaa068f71-nodejs-24.11.0/bin/node /nix/store/12qw780l6ipajc7g1rm2d25yaa068f71-nodejs-24.11.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/store/kdhsznj0b95bgav8b01x65hagcc52pk9-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/store/kdhsznj0b95bgav8b01x65hagcc52pk9-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/store/kdhsznj0b95bgav8b01x65hagcc52pk9-joplin-3.2.3/lib/node_modules/joplin/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:508:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:305:5)
npm error node-pre-gyp ERR! System Linux 6.11.0-1018-azure
npm error node-pre-gyp ERR! command &quot;/nix/store/12qw780l6ipajc7g1rm2d25yaa068f71-nodejs-24.11.0/bin/node&quot; &quot;/nix/store/kdhsznj0b95bgav8b01x65hagcc52pk9-joplin-3.2.3/lib/node_modules/joplin/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/store/kdhsznj0b95bgav8b01x65hagcc52pk9-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.11.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
-npm error A complete log of this run can be found in: /build/.npm/_logs/2025-11-01T06_19_26_828Z-debug-0.log
-</pre>

pingvin-share.backend
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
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
- /nix/store/qb0v9dxph6lkpdp8g2mp4hwqv438jiir-prisma-6.18.0/lib/prisma/packages/cli/build/index.js

</pre>

previewqt
<pre>-- Found OpenGL: /nix/store/v0dmz23d6lnzwcrps1sky0q4f0vy6yph-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/rmla5m8m05qxj178awsj1y11wls7zl27-vulkan-headers-1.4.328.0/include
-- Found Cups: /nix/store/dmz1rw9wyxmd98vw7r5247lqs983472n-cups-2.4.14-lib/lib/libcups.so (found version &quot;2.4.14&quot;)
-- Found ImageMagick: /nix/store/a1pfis620yzi6lpwh3nw6c09jp5pcd42-imagemagick-7.1.2-8/lib/libMagick++-7.Q16HDRI.so
-- Found PkgConfig: /nix/store/5a64chsiyriwrhdp88xag0spyryzaqv3-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;libraw&#x27;
--   Found libraw, version 0.21.4
-- Checking for module &#x27;libraw_r&#x27;
--   Found libraw_r, version 0.21.4
-- Found LibRaw: /nix/store/z5xpk6zg67qcwsqfi5a3zwrq4brp0i03-libraw-0.21.4-lib/lib/libraw.so (found version &quot;0.21.4&quot;)
CMake Error at /nix/store/wwxllnq886443diryrcxkca6b6cmn7f7-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find DevIL (missing: IL_LIBRARIES ILU_LIBRARIES IL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/wwxllnq886443diryrcxkca6b6cmn7f7-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/wwxllnq886443diryrcxkca6b6cmn7f7-cmake-4.1.2/share/cmake-4.1/Modules/FindDevIL.cmake:148 (find_package_handle_standard_args)
  CMakeLists.txt:278 (find_package)

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- ente-desktop

  :x: 6 packages failed to build:

- bluesky-pds
- documenso
- opencloud
- pingvin-share.backend
- previewqt
- sharkey

  :white_check_mark: 52 packages built:

- btc-rpc-explorer
- chatd
- factoriolab
- faircamp
- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- imaginary
- imgproxy
- lemmy-ui
- librechat
- netlify-cli
- nip2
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
- rubyPackages.ruby-vips (rubyPackages_3_3.ruby-vips)
- rubyPackages_3_4.ruby-vips
- rubyPackages_3_5.ruby-vips
- snapweb
- ueberzugpp
- vips
- vips.bin
- vips.dev
- vips.man
- vipsdisp
- ytfzf

---

Error logs: `x86_64-darwin`

bluesky-pds
<pre>                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ddvx7n1y63g4i9bg0bim3r4ick1cc8x9-python3-3.13.8/lib/python3.13/subprocess.py&quot;, line 1972, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: &#x27;libtool&#x27;
make: *** [deps/sqlite3.target.mk:242: Release/sqlite3.a] Error 1
rm ba23eeee118cd63e16015df367567cb043fed872.intermediate
make: Leaving directory &#x27;/nix/build/nix-24747-2886751873/source/service/node_modules/.pnpm/better-sqlite3@10.1.0/node_modules/better-sqlite3/build&#x27;
gyp ERR! build error
gyp ERR! stack Error: `make` failed with exit code: 2
gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
gyp ERR! System Darwin 24.6.0
gyp ERR! command &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot; &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot; &quot;--release&quot;
gyp ERR! cwd /nix/build/nix-24747-2886751873/source/service/node_modules/.pnpm/better-sqlite3@10.1.0/node_modules/better-sqlite3
gyp ERR! node -v v22.20.0
gyp ERR! node-gyp -v v11.2.0
gyp ERR! not ok
\</pre>

documenso
<pre>npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot; &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;build&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot; &quot;--module=/nix/build/nix-24747-2886751886/source/node_modules/canvas/build/Release/canvas.node&quot; &quot;--module_name=canvas&quot; &quot;--module_path=/nix/build/nix-24747-2886751886/source/node_modules/canvas/build/Release&quot; &quot;--napi_version=10&quot; &quot;--node_abi_napi=napi&quot; &quot;--napi_build_version=0&quot; &quot;--node_napi_label=node-v127&quot;
npm error gyp ERR! cwd /nix/build/nix-24747-2886751886/source/node_modules/canvas
npm error gyp ERR! node -v v22.20.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node /nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/build/nix-24747-2886751886/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/build/nix-24747-2886751886/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v127&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-24747-2886751886/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:519:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:304:5)
npm error node-pre-gyp ERR! System Darwin 24.6.0
npm error node-pre-gyp ERR! command &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot; &quot;/nix/build/nix-24747-2886751886/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/build/nix-24747-2886751886/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v22.20.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

opencloud
<pre>------------------------------

Summarizing 5 Failures:
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity simple should match the expected activities
  /nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity two activities on same resource should match the expected activities
  /nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity debounces activities
  /nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity adheres to the MaxActivities setting
  /nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer Activities combines multiple batches
  /nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/runtime/panic.go:262

Ran 5 of 5 Specs in 1.022 seconds
FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
--- FAIL: TestService (1.04s)
FAIL
FAIL	github.com/opencloud-eu/opencloud/services/activitylog/pkg/service	3.112s
FAIL</pre>

pingvin-share.backend
<pre>patching script interpreter paths in node_modules
Finished npmConfigHook
patchPhase completed in 2 minutes 23 seconds
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

Environment variables loaded from prisma/.env
Prisma schema loaded from prisma/schema.prisma
Error:
Cannot find module &#x27;/nix/build/nix-24747-2886751887/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/bi8zs808kmp5l109qnc8ygfhcjai36kb-prisma-6.18.0/lib/prisma/packages/cli/build/index.js

</pre>

sharkey
<pre>  CXX(target) Release/obj.target/canvas/src/Canvas.o
  CXX(target) Release/obj.target/canvas/src/CanvasGradient.o
  CXX(target) Release/obj.target/canvas/src/CanvasPattern.o
In file included from ../src/CanvasPattern.cc:6:
../src/Image.h:17:10: fatal error: &#x27;gif_lib.h&#x27; file not found
   17 | #include &lt;gif_lib.h&gt;
      |          ^~~~~~~~~~~
1 error generated.
make: *** [canvas.target.mk:166: Release/obj.target/canvas/src/CanvasPattern.o] Error 1
make: Leaving directory &#x27;/nix/build/nix-24747-2886751895/source/node_modules/.pnpm/canvas@3.1.0/node_modules/canvas/build&#x27;
gyp ERR! build error
gyp ERR! stack Error: `make` failed with exit code: 2
gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/zv6qjybkjawgnbi42c9ppbimrn8a8lr8-pnpm-9.15.9/libexec/pnpm/dist/node_modules/node-gyp/lib/build.js:216:23)
gyp ERR! System Darwin 24.6.0
gyp ERR! command &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot; &quot;/nix/store/zv6qjybkjawgnbi42c9ppbimrn8a8lr8-pnpm-9.15.9/libexec/pnpm/dist/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
gyp ERR! cwd /nix/build/nix-24747-2886751895/source/node_modules/.pnpm/canvas@3.1.0/node_modules/canvas
gyp ERR! node -v v22.20.0
gyp ERR! node-gyp -v v10.3.1
gyp ERR! not ok
 ELIFECYCLE  Command failed with exit code 1.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- ente-desktop

  :x: 7 packages failed to build:

- bluesky-pds
- documenso
- factoriolab
- opencloud
- pingvin-share.backend
- previewqt
- sharkey

  :white_check_mark: 51 packages built:

- btc-rpc-explorer
- chatd
- faircamp
- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- imaginary
- imgproxy
- lemmy-ui
- librechat
- netlify-cli
- nip2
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
- rubyPackages.ruby-vips (rubyPackages_3_3.ruby-vips)
- rubyPackages_3_4.ruby-vips
- rubyPackages_3_5.ruby-vips
- snapweb
- ueberzugpp
- vips
- vips.bin
- vips.dev
- vips.man
- vipsdisp
- ytfzf

---

Error logs: `aarch64-darwin`

bluesky-pds
<pre>                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/s7ik6dazn4nd2jdg9l36qf5q0z18sjyk-python3-3.13.8/lib/python3.13/subprocess.py&quot;, line 1972, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: &#x27;libtool&#x27;
make: *** [deps/sqlite3.target.mk:242: Release/sqlite3.a] Error 1
rm ba23eeee118cd63e16015df367567cb043fed872.intermediate
make: Leaving directory &#x27;/nix/build/nix-10473-661673321/source/service/node_modules/.pnpm/better-sqlite3@10.1.0/node_modules/better-sqlite3/build&#x27;
gyp ERR! build error
gyp ERR! stack Error: `make` failed with exit code: 2
gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
gyp ERR! System Darwin 24.6.0
gyp ERR! command &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot; &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot; &quot;--release&quot;
gyp ERR! cwd /nix/build/nix-10473-661673321/source/service/node_modules/.pnpm/better-sqlite3@10.1.0/node_modules/better-sqlite3
gyp ERR! node -v v22.20.0
gyp ERR! node-gyp -v v11.2.0
gyp ERR! not ok
\</pre>

documenso
<pre>npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot; &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;build&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot; &quot;--module=/nix/build/nix-10473-661673339/source/node_modules/canvas/build/Release/canvas.node&quot; &quot;--module_name=canvas&quot; &quot;--module_path=/nix/build/nix-10473-661673339/source/node_modules/canvas/build/Release&quot; &quot;--napi_version=10&quot; &quot;--node_abi_napi=napi&quot; &quot;--napi_build_version=0&quot; &quot;--node_napi_label=node-v127&quot;
npm error gyp ERR! cwd /nix/build/nix-10473-661673339/source/node_modules/canvas
npm error gyp ERR! node -v v22.20.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node /nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/build/nix-10473-661673339/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/build/nix-10473-661673339/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v127&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-10473-661673339/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:519:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:304:5)
npm error node-pre-gyp ERR! System Darwin 24.6.0
npm error node-pre-gyp ERR! command &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot; &quot;/nix/build/nix-10473-661673339/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/build/nix-10473-661673339/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v22.20.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

factoriolab
<pre>npm error In file included from ../binding.cc:1:
npm error /nix/build/nix-10473-661673311/source/node_modules/nice-napi/node_modules/node-addon-api/napi.h:911:39: error: in-class initializer for static data member is not a constant expression
npm error   911 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                       ^                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/build/nix-10473-661673311/source/node_modules/nice-napi/node_modules/node-addon-api/napi.h:911:60: note: integer value -1 is outside the valid range of values [0, 15] for the enumeration type &#x27;napi_typedarray_type&#x27;
npm error   911 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                                            ^
npm error 1 error generated.
npm error make: *** [nice_napi.target.mk:125: Release/obj.target/nice_napi/binding.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-10473-661673311/source/node_modules/node-gyp/lib/build.js:216:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot; &quot;/nix/build/nix-10473-661673311/source/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-10473-661673311/source/node_modules/nice-napi
npm error gyp ERR! node -v v22.20.0
npm error gyp ERR! node-gyp -v v10.2.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/8z2bxml0gyxifzxsv9ink2k1mjrm0i5f-factoriolab-3.17.5-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

opencloud
<pre>------------------------------

Summarizing 5 Failures:
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity simple should match the expected activities
  /nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity two activities on same resource should match the expected activities
  /nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity debounces activities
  /nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity adheres to the MaxActivities setting
  /nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer Activities combines multiple batches
  /nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/runtime/panic.go:262

Ran 5 of 5 Specs in 1.006 seconds
FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
--- FAIL: TestService (1.01s)
FAIL
FAIL	github.com/opencloud-eu/opencloud/services/activitylog/pkg/service	1.032s
FAIL</pre>

pingvin-share.backend
<pre>Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

Environment variables loaded from prisma/.env
Prisma schema loaded from prisma/schema.prisma
Error:
Cannot find module &#x27;/nix/build/nix-10473-661673340/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/ln8mk16hcw54k10chp8c7vrx6d887by8-prisma-6.18.0/lib/prisma/packages/cli/build/index.js

</pre>

previewqt
<pre>-- Found OpenGL: /nix/store/ybygcq3s191f07bwgxbqpgqv0ak4h17k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/7nm3m6bfxij8zyy4rp9jf2ixxxdr76nh-vulkan-headers-1.4.328.0/include
-- Found Cups: /nix/store/sql25h6l2vvh4vyin4k38ncnmfil202a-cups-2.4.14-lib/lib/libcups.dylib (found version &quot;2.4.14&quot;)
-- Found ImageMagick: /nix/store/qzba5k943034hbdqqqzjsd0g2bd3zflj-imagemagick-7.1.2-8/lib/libMagick++-7.Q16HDRI.dylib
-- Found PkgConfig: /nix/store/niz4jpjf9x38ja6i74mzx14vdnscf9va-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;libraw&#x27;
--   Found libraw, version 0.21.4
-- Checking for module &#x27;libraw_r&#x27;
--   Found libraw_r, version 0.21.4
-- Found LibRaw: /nix/store/hvyf2lldrwck5k48ny56hlkmhdzfxj6z-libraw-0.21.4-lib/lib/libraw.dylib (found version &quot;0.21.4&quot;)
CMake Error at /nix/store/g1ck4iddb7q6f5qm8pa3qqss6dp3gjlm-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find DevIL (missing: IL_LIBRARIES ILU_LIBRARIES IL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/g1ck4iddb7q6f5qm8pa3qqss6dp3gjlm-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/g1ck4iddb7q6f5qm8pa3qqss6dp3gjlm-cmake-4.1.2/share/cmake-4.1/Modules/FindDevIL.cmake:148 (find_package_handle_standard_args)
  CMakeLists.txt:278 (find_package)

-- Configuring incomplete, errors occurred!</pre>

sharkey
<pre>  CXX(target) Release/obj.target/canvas/src/Canvas.o
  CXX(target) Release/obj.target/canvas/src/CanvasGradient.o
  CXX(target) Release/obj.target/canvas/src/CanvasPattern.o
In file included from ../src/CanvasPattern.cc:6:
../src/Image.h:17:10: fatal error: &#x27;gif_lib.h&#x27; file not found
   17 | #include &lt;gif_lib.h&gt;
      |          ^~~~~~~~~~~
1 error generated.
make: *** [canvas.target.mk:166: Release/obj.target/canvas/src/CanvasPattern.o] Error 1
make: Leaving directory &#x27;/nix/build/nix-10473-661673344/source/node_modules/.pnpm/canvas@3.1.0/node_modules/canvas/build&#x27;
gyp ERR! build error
gyp ERR! stack Error: `make` failed with exit code: 2
gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/ga1fi2slihvrkkm00jh4dib7xmxl4y8h-pnpm-9.15.9/libexec/pnpm/dist/node_modules/node-gyp/lib/build.js:216:23)
gyp ERR! System Darwin 24.6.0
gyp ERR! command &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot; &quot;/nix/store/ga1fi2slihvrkkm00jh4dib7xmxl4y8h-pnpm-9.15.9/libexec/pnpm/dist/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
gyp ERR! cwd /nix/build/nix-10473-661673344/source/node_modules/.pnpm/canvas@3.1.0/node_modules/canvas
gyp ERR! node -v v22.20.0
gyp ERR! node-gyp -v v10.3.1
gyp ERR! not ok
 ELIFECYCLE  Command failed with exit code 1.</pre>
