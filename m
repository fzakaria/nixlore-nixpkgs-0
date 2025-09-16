From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.15.1 -> 10.17.0
Date: Tue, 16 Sep 2025 15:51:57 +0000
Message-ID: <442505.c3299385221@nixpkgs.nixlore.dev>
In-Reply-To: <442505@nixpkgs.nixlore.dev>
References: <442505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442505#issuecomment-3299385221
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442505 --skip-package shadcn --skip-package n8n --skip-package zipline --skip-package documenso --skip-package gitbutler`
Commit: `23ddd714fbb00f13e610de5043971d603a5e7cbb`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- en-croissant
- pot
- rquickshare-legacy

  :x: 8 packages failed to build:

- equibop
- folo
- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- readest
- sharkey
- vesktop
- voicevox

  :white_check_mark: 151 packages built:

- aonsoku
- apache-answer
- artalk
- astro-language-server
- authelia
- autobrr
- autoprefixer
- backrest
- bash-language-server
- bluesky-pds
- bumpp
- cdxgen
- clash-verge-rev
- concurrently
- daed
- deltachat-desktop
- dep-scan
- dep-scan.dist
- discourse
- discourseAllPlugins
- dokieli
- dorion
- emmet-language-server
- equicord
- etherpad-lite
- fedistar
- filebrowser
- firezone-gui-client
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- flood
- froide-govplan
- froide-govplan.dist
- gale
- ghostfolio
- gitify
- goofcord
- heroic
- heroic-unwrapped
- home-assistant-custom-lovelace-modules.custom-sidebar
- homebox
- homepage-dashboard
- homer
- immich
- immich-cli
- it-tools
- jellyseerr
- karakeep
- legcord
- lemmy-ui
- memos
- metacubexd
- misskey
- modrinth-app
- modrinth-app-unwrapped
- moonfire-nvr
- moonlight
- ni
- ocis
- openlist
- overlayed
- paperless-ngx
- paperless-ngx.dist
- parca
- pgrok
- pgrok.server
- pingvin-share.backend
- piped
- pnpm (pnpm_10)
- pocket-id
- podman-desktop
- porn-vault
- prisma
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- quantframe
- rembg
- rembg.dist
- renovate
- rmfakecloud
- rquickshare
- rsshub
- satisfactorymodmanager
- serve
- sftool-gui
- signal-desktop
- siyuan
- sketchybar-app-font
- slimevr
- splayer
- stylelint-lsp
- surrealist
- synchrony
- syncyomi
- tabby-agent
- tailwindcss-language-server
- taler-challenger
- taler-mdb
- taler-merchant
- taler-sync
- taler-wallet-core
- taze
- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_16
- teleport_16.client
- teleport_18
- teleport_18.client
- textlint
- tsx
- typespec
- umami
- vencord
- vencord-web-extension
- vikunja
- vtsls
- vue-language-server
- wealthfolio
- webcord-vencord
- wox
- wrangler
- youtube-music
- zammad
- zashboard
- zenn-cli
- zigbee2mqtt

---

Error logs: `x86_64-linux`

equibop
<pre>  • loaded configuration  file=package.json ("build" field)
  • executing @electron/rebuild  electronVersion=37.4.0 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=linux arch=x64 electron=37.4.0 appOutDir=dist/linux-unpacked
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=/nix/store/mb6bpapdxnryb4hhz35d492c1zkxcbmr-electron-unwrapped-37.4.0/libexec/electron expectedFile=electron-v37.4.0-linux-x64.zip
  • copying Electron  source=/nix/store/mb6bpapdxnryb4hhz35d492c1zkxcbmr-electron-unwrapped-37.4.0/libexec/electron destination=/build/source/dist/linux-unpacked
  ⨯ Cannot detect repository by .git/config. Please specify "repository" in the package.json (https://docs.npmjs.com/files/package.json#repository).
Please see https://electron.build/publish  failedTask=build stackTrace=Error: Cannot detect repository by .git/config. Please specify "repository" in the package.json (https://docs.npmjs.com/files/package.json#repository).
Please see https://electron.build/publish
    at getInfo (/build/source/node_modules/app-builder-lib/src/publish/PublishManager.ts:564:13)
    at getResolvedPublishConfig (/build/source/node_modules/app-builder-lib/src/publish/PublishManager.ts:573:18)
    at async Promise.all (index 0)
    at resolvePublishConfigurations (/build/source/node_modules/app-builder-lib/src/publish/PublishManager.ts:465:11)
    at getPublishConfigs (/build/source/node_modules/app-builder-lib/src/publish/PublishManager.ts:430:10)
    at getAppUpdatePublishConfiguration (/build/source/node_modules/app-builder-lib/src/publish/PublishManager.ts:255:73)
    at /build/source/node_modules/app-builder-lib/src/publish/PublishManager.ts:125:29
    at emitInternal (/build/source/node_modules/app-builder-lib/src/util/asyncEventEmitter.ts:61:9)
    at AsyncEventEmitter.emit (/build/source/node_modules/app-builder-lib/src/util/asyncEventEmitter.ts:66:28)
    at Packager.emitAfterPack (/build/source/node_modules/app-builder-lib/src/packager.ts:332:5)</pre>

folo
<pre>[2702:0x41f6000]   381100 ms: Scavenge (interleaved) 2023.6 (2084.7) -> 2023.3 (2085.5) MB, pooled: 0 MB, 26.64 / 0.00 ms  (average mu = 0.315, current mu = 0.190) allocation failure;
[2702:0x41f6000]   385284 ms: Mark-Compact (reduce) 2025.1 (2086.7) -> 2013.2 (2085.0) MB, pooled: 0 MB, 3950.64 / 0.00 ms  (+ 26.0 ms in 0 steps since start of marking, biggest step 0.0 ms, walltime since start of marking 4001 ms) (average mu = 0.207, cu

<--- JS stacktrace --->

FATAL ERROR: Reached heap limit Allocation failed - JavaScript heap out of memory
----- Native stack trace -----

 1: 0xd1fad7 node::OOMErrorHandler(char const*, v8::OOMDetails const&) [/nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0/bin/node]
 2: 0x1176de0 v8::Utils::ReportOOMFailure(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [/nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0/bin/node]
 3: 0x11771cb v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [/nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0/bin/node]
 4: 0x13c32b7  [/nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0/bin/node]
 5: 0x13dc14d v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags) [/nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0/bin/node]
 6: 0x13b2422 v8::internal::HeapAllocator::AllocateRawWithLightRetrySlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0/bin/node]
 7: 0x13b3065 v8::internal::HeapAllocator::AllocateRawWithRetryOrFailSlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0/bin/node]
 8: 0x138e509 v8::internal::Factory::NewFillerObject(int, v8::internal::AllocationAlignment, v8::internal::AllocationType, v8::internal::AllocationOrigin) [/nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0/bin/node]
 9: 0x182269e v8::internal::Runtime_AllocateInOldGeneration(int, unsigned long*, v8::internal::Isolate*) [/nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0/bin/node]
10: 0x7fffebeac476
 ELIFECYCLE  Command failed.
/nix/store/jrw7q6v8q74hhv43zgpq7i4jmxj9nwlj-stdenv-linux/setup: line 1762:  2691 Aborted                    (core dumped) pnpm --offline --no-inline-css build:electron-vite</pre>

froide
<pre>froide/organization/tests.py: 64 warnings
froide/proof/tests.py: 30 warnings
froide/publicbody/tests.py: 365 warnings
froide/team/tests.py: 105 warnings
  /nix/store/8zdlm5pxbkx20ppa3w7fgihhi62kcwms-python3.13-factory-boy-3.3.3/lib/python3.13/site-packages/factory/django.py:182: DeprecationWarning: UserFactory._after_postgeneration will stop saving the instance after postgeneration hooks in the next major release.
  If the save call is extraneous, set skip_postgeneration_save=True in the UserFactory.Meta.
  To keep saving the instance, move the save call to your postgeneration hooks or override _after_postgeneration.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=== 308 passed, 1 skipped, 28 deselected, 6411 warnings in 607.75s (0:10:07) ===
stopping postgresql
waiting for server to shut down....2025-09-16 07:06:33.920 UTC [4094] LOG:  received fast shutdown request
2025-09-16 07:06:34.684 UTC [4094] LOG:  aborting any active transactions
2025-09-16 07:06:34.689 UTC [4094] LOG:  background worker "logical replication launcher" (PID 4100) exited with exit code 1
........................................................... failed
pg_ctl: server does not shut down
stopping postgresql
waiting for server to shut down............................................................... failed
pg_ctl: server does not shut down</pre>

readest
<pre>
[3223:0x41f6000]   281721 ms: Mark-Compact 2034.8 (2080.9) -> 2034.7 (2080.9) MB, pooled: 2 MB, 863.57 / 0.00 ms  (average mu = 0.102, current mu = 0.004) allocation failure; GC in old space requested
[3223:0x41f6000]   282763 ms: Mark-Compact (reduce) 2034.7 (2080.9) -> 2034.5 (2077.9) MB, pooled: 0 MB, 902.50 / 0.00 ms  (average mu = 0.117, current mu = 0.134) last resort; GC in old space requested

<--- JS stacktrace --->

FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
----- Native stack trace -----

 1: 0xd1fad7 node::OOMErrorHandler(char const*, v8::OOMDetails const&) [node]
 2: 0x1176de0 v8::Utils::ReportOOMFailure(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [node]
 3: 0x11771cb v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [node]
 4: 0x13c32b7  [node]
 5: 0x13c32f8 v8::internal::Heap::ReportIneffectiveMarkCompactIfNeeded() [node]
 6: 0x13dba8e  [node]
 7: 0x13de4c8  [node]
 8: 0x1cf0353  [node]
 ELIFECYCLE  Command failed.
       Error beforeBuildCommand `pnpm build` failed with exit code 0</pre>

sharkey
<pre>packages/frontend build: ../../built/_frontend_vite_/BXv8hRMN.js                  184.51 kB
packages/frontend build: ../../built/_frontend_vite_/DQrUvfHu.js                  265.66 kB
packages/frontend build: ../../built/_frontend_vite_/C9VM6IKa.js                  274.27 kB
packages/frontend build: ../../built/_frontend_vite_/DHH9kzWJ.js                  350.08 kB
packages/frontend build: ../../built/_frontend_vite_/app-DhbzpxNh.js              778.58 kB
packages/frontend build: ✓ built in 1m 3s
packages/frontend build: Done

> sharkey@2025.4.4 build-assets /build/source
> node ./scripts/build-assets.mjs

Browserslist: browsers data (caniuse-lite) is 7 months old. Please run:
  npx update-browserslist-db@latest
  Why you should do it regularly: https://github.com/browserslist/update-db#readme
 ERR_PNPM_OUTDATED_LOCKFILE  Cannot install with "frozen-lockfile" because pnpm-lock.yaml is not up to date with <ROOT>/package.json

Note that in CI environments this setting is true by default. If you still need to run install in such cases, use "pnpm install --no-frozen-lockfile"

    Failure reason:
    specifiers in the lockfile ({"js-yaml":"4.1.0","@misskey-dev/eslint-plugin":"2.1.0","@types/node":"22.15.2","@typescript-eslint/eslint-plugin":"8.31.0","@typescript-eslint/parser":"8.31.0","cross-env":"7.0.3","cssnano":"7.0.6","esbuild":"0.25.3","eslint":"9.25.1","execa":"9.5.2","fast-glob":"3.3.3","glob":"11.0.2","globals":"16.1.0","ignore-walk":"7.0.0","ncp":"2.0.0","pnpm":"9.6.0","postcss":"8.5.3","start-server-and-test":"2.0.11","tar":"7.4.3","terser":"5.39.0","typescript":"5.8.3","cypress":"14.3.2"}) don't match specs in package.json ({"@misskey-dev/eslint-plugin":"2.1.0","@types/node":"22.15.2","@typescript-eslint/eslint-plugin":"8.31.0","@typescript-eslint/parser":"8.31.0","cross-env":"7.0.3","esbuild":"0.25.3","eslint":"9.25.1","fast-glob":"3.3.3","glob":"11.0.2","globals":"16.1.0","ncp":"2.0.0","pnpm":"9.6.0","ignore-walk":"7.0.0","start-server-and-test":"2.0.11","tar":"7.4.3","js-yaml":"4.1.0","cypress":"14.3.2"})</pre>

voicevox
<pre>  • electron-builder  version=26.0.12 os=6.15.2-zen1
  • artifacts will be published if draft release exists  reason=CI detected
  • loaded configuration  file=/build/source/electron-builder.config.cjs
  • description is missed in the package.json  appPackageFile=/build/source/package.json
  • packaging       platform=linux arch=x64 electron=37.4.0 appOutDir=dist_electron/linux-unpacked
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=electron-dist expectedFile=electron-v37.4.0-linux-x64.zip
  • copying Electron  source=/build/source/electron-dist destination=/build/source/dist_electron/linux-unpacked
  ⨯ Cannot detect repository by .git/config. Please specify "repository" in the package.json (https://docs.npmjs.com/files/package.json#repository).
Please see https://electron.build/publish  failedTask=build stackTrace=Error: Cannot detect repository by .git/config. Please specify "repository" in the package.json (https://docs.npmjs.com/files/package.json#repository).
Please see https://electron.build/publish
    at getInfo (/build/source/node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/src/publish/PublishManager.ts:564:13)
    at getResolvedPublishConfig (/build/source/node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/src/publish/PublishManager.ts:573:18)
    at async Promise.all (index 0)
    at resolvePublishConfigurations (/build/source/node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/src/publish/PublishManager.ts:465:11)
    at getPublishConfigs (/build/source/node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/src/publish/PublishManager.ts:430:10)
    at getAppUpdatePublishConfiguration (/build/source/node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/src/publish/PublishManager.ts:255:73)
    at /build/source/node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/src/publish/PublishManager.ts:125:29
    at emitInternal (/build/source/node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/src/util/asyncEventEmitter.ts:61:9)
    at AsyncEventEmitter.emit (/build/source/node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/src/util/asyncEventEmitter.ts:66:28)
    at Packager.emitAfterPack (/build/source/node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/src/packager.ts:332:5)</pre>
