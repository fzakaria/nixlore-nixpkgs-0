From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pub2nix.generatePackageGraph: init
Date: Tue, 26 Aug 2025 07:32:28 +0000
Message-ID: <434957.c3222974835@nixpkgs.nixlore.dev>
In-Reply-To: <434957@nixpkgs.nixlore.dev>
References: <434957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434957#issuecomment-3222974835
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434957`
Commit: `b30acab643f0989601a3f5b3e404748f5823030b`

---
### `aarch64-linux`

  :x: 36 packages failed to build:

- discourse
- discourseAllPlugins
- fluffychat-web
- fluffychat-web.pubcache
- gitlab
- gitlab-ee
- jekyll
- jsonnet
- jsonnet.doc
- mealie
- mealie.dist
- redisinsight
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache
- server-box
- server-box.debug
- server-box.pubcache
- sideswap
- sideswap.debug
- sideswap.pubcache
- venera
- venera.debug
- venera.pubcache
- voicevox
- windsend
- windsend.debug
- windsend.pubcache
- wox
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

  :white_check_mark: 134 packages built:

- adw-gtk3
- ags
- alisthelper
- alisthelper.debug
- alisthelper.pubcache
- bloomeetunes
- bloomeetunes.debug
- bloomeetunes.pubcache
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- chatmcp
- chatmcp.debug
- chatmcp.pubcache
- convertall
- convertall.debug
- convertall.pubcache
- cosmic-settings-daemon
- dart-sass
- dart-sass.pubcache
- domine
- domine.pubcache
- ente-auth
- ente-auth.debug
- ente-auth.pubcache
- evolve-core
- evolve-core.debug
- evolve-core.pubcache
- firmware-updater
- firmware-updater.debug
- firmware-updater.pubcache
- flclash
- flclash.debug
- flclash.pubcache
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- fluffychat
- fluffychat.debug
- fluffychat.pubcache
- flut-renamer
- flut-renamer.debug
- flut-renamer.pubcache
- flutter (flutter335, flutterPackages-bin.stable, flutterPackages-bin.v3_35, flutterPackages.stable, flutterPackages.v3_35)
- flutter324 (flutterPackages-bin.v3_24, flutterPackages.v3_24)
- flutter327 (flutterPackages-bin.v3_27, flutterPackages.v3_27)
- flutter329 (flutterPackages-bin.v3_29, flutterPackages.v3_29)
- flutter332 (flutterPackages-bin.v3_32, flutterPackages.v3_32)
- flutterPackages-source.v3_35 (flutterPackages-source.stable)
- flutterPackages-source.v3_32
- fvm
- fvm.pubcache
- gopeed
- gopeed.debug
- gopeed.pubcache
- gpt-box
- gpt-box.debug
- gpt-box.pubcache
- harmony-music
- harmony-music.debug
- harmony-music.pubcache
- homer
- hover
- hyprpanel
- intiface-central
- intiface-central.debug
- intiface-central.pubcache
- jellyflix
- jellyflix.debug
- jellyflix.pubcache
- jhentai
- jhentai.debug
- jhentai.pubcache
- kazumi
- kazumi.debug
- kazumi.pubcache
- libretrack
- libretrack.debug
- libretrack.pubcache
- localsend
- localsend.debug
- localsend.pubcache
- mangayomi
- mangayomi.debug
- mangayomi.pubcache
- melos
- melos.pubcache
- musicpod
- musicpod.debug
- musicpod.pubcache
- oneanime
- oneanime.debug
- oneanime.pubcache
- pied
- pied.debug
- pied.pubcache
- plant-it-frontend
- plant-it-frontend.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- proxypin
- proxypin.debug
- proxypin.pubcache
- python312Packages.flet-cli
- python312Packages.flet-cli.dist
- python312Packages.flet-desktop
- python312Packages.flet-desktop.dist
- python312Packages.flet-web
- python312Packages.flet-web.dist
- python313Packages.flet-cli
- python313Packages.flet-cli.dist
- python313Packages.flet-desktop
- python313Packages.flet-desktop.dist
- python313Packages.flet-web
- python313Packages.flet-web.dist
- quarto
- quartoMinimal
- saber
- saber.debug
- saber.pubcache
- shopware-cli
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- sly
- sly.debug
- sly.pubcache
- unsure
- unsure.pubcache
- vscode-runner
- vscode-runner.pubcache

---

Error logs: `aarch64-linux`

fluffychat-web
<pre>[   +2 ms] Found plugin flutter_web_auth_2 at /nix/store/slwlz6lhgmy2y4v6fg82gsd12b1jsff9-pub-flutter_web_auth_2-3.1.2-without-v1/flutter_web_auth_2/
[   +2 ms] Found plugin path_provider_android at /nix/store/sniyqwh22l1wh6wlap5dqk2fn6k4ppj6-pub-path_provider_android-2.2.17/
[   +5 ms] Found plugin permission_handler at /nix/store/v31xsn9vvrf2zkx04k2pp3fknysgzni0-pub-permission_handler-11.4.0/
[   +1 ms] Found plugin emoji_picker_flutter at /nix/store/v5yk0mygfasp32ynd90356560hfm28jc-pub-emoji_picker_flutter-3.1.0/
[   +7 ms] Found plugin app_links at /nix/store/vid0jxcmrm3xam1gjqmhlfh1y7bb585w-pub-app_links-6.4.0/
[  +13 ms] Found plugin record_android at /nix/store/wn8df9cr8np9l60vw2hs1zk4jsr78jln-pub-record_android-1.3.3/
[   +5 ms] Found plugin audio_session at /nix/store/ww7zlbj59s9y5gxhc3skjajn0fb0mivb-pub-audio_session-0.1.25/
[  +10 ms] Found plugin path_provider_foundation at /nix/store/xa1s54lzxrjvxfz2bmcdhyms70qkslal-pub-path_provider_foundation-2.4.1/
[   +2 ms] Found plugin native_imaging at /nix/store/xahyii8dsmxgjx57hfqn4ar984xx9fkg-pub-native_imaging-0.2.0/
[   +2 ms] Found plugin video_compress at /nix/store/xgl6spasagn9npq1a416znv70kdw7vns-pub-video_compress-3.1.4/
[  +14 ms] Found plugin file_picker at /nix/store/yqdw4607iblrkj82jh8ar3msgphmjwvw-file_picker-8.3.7/
[   +6 ms] Found plugin file_selector_windows at /nix/store/z2yj3hs9xpkz9rkg6wq13spycn42cj9v-pub-file_selector_windows-0.9.3+4/
[   +8 ms] Found plugin sqflite_android at /nix/store/z4gv274ndsdldds91hcy48gnm1marbsk-pub-sqflite_android-2.4.1/
[   +2 ms] Found plugin just_audio at /nix/store/z81mbf4rw3yffgmi3xrzqssmcvn8ckwh-pub-just_audio-0.9.46/
[  +17 ms] web_entrypoint: Complete
[        ] dart2js: Starting due to {}
[  +36 ms] executing: /nix/store/nd6g2xn0isvfiv71r8c44ha7pwgvcsxs-flutter-wrapped-3.32.8-sdk-links/bin/cache/dart-sdk/bin/dart compile js --platform-binaries=/nix/store/nd6g2xn0isvfiv71r8c44ha7pwgvcsxs-flutter-wrapped-3.32.8-sdk-links/bin/cache/flutter_web_sdk/kernel --invoker=flutter_tool -Ddart.vm.product=true -DFLUTTER_VERSION=3.32.8 -DFLUTTER_CHANNEL=stable -DFLUTTER_GIT_URL=https://github.com/flutter/flutter.git -DFLUTTER_FRAMEWORK_REVISION=nixpkgs000 -DFLUTTER_ENGINE_REVISION=ef0cd00091 -DFLUTTER_DART_VERSION=3.8.1 -DFLUTTER_WEB_USE_SKIA=true -DFLUTTER_WEB_USE_SKWASM=false -DFLUTTER_WEB_CANVASKIT_URL=https://www.gstatic.com/flutter-canvaskit/ef0cd000916d64fa0c5d09cc809fa7ad244a5767/ --native-null-assertions --no-source-maps -o /build/source/.dart_tool/flutter_build/bb979760a54ea5b7b8e3f9a1e71676f4/app.dill --packages=/build/source/.dart_tool/package_config.json --cfe-only /build/source/.dart_tool/flutter_build/bb979760a54ea5b7b8e3f9a1e71676f4/main.dart
[+61824 ms] Compiled 64,549,630 input bytes (56,728,946 characters source) to 58,037,072 kernel bytes in 60.8 seconds using N/A MB of memory
                     Dart file .dart_tool/flutter_build/bb979760a54ea5b7b8e3f9a1e71676f4/main.dart compiled to dill: .dart_tool/flutter_build/bb979760a54ea5b7b8e3f9a1e71676f4/app.dill.
[  +15 ms] executing: /nix/store/nd6g2xn0isvfiv71r8c44ha7pwgvcsxs-flutter-wrapped-3.32.8-sdk-links/bin/cache/dart-sdk/bin/dart compile js --platform-binaries=/nix/store/nd6g2xn0isvfiv71r8c44ha7pwgvcsxs-flutter-wrapped-3.32.8-sdk-links/bin/cache/flutter_web_sdk/kernel --invoker=flutter_tool -Ddart.vm.product=true -DFLUTTER_VERSION=3.32.8 -DFLUTTER_CHANNEL=stable -DFLUTTER_GIT_URL=https://github.com/flutter/flutter.git -DFLUTTER_FRAMEWORK_REVISION=nixpkgs000 -DFLUTTER_ENGINE_REVISION=ef0cd00091 -DFLUTTER_DART_VERSION=3.8.1 -DFLUTTER_WEB_USE_SKIA=true -DFLUTTER_WEB_USE_SKWASM=false -DFLUTTER_WEB_CANVASKIT_URL=https://www.gstatic.com/flutter-canvaskit/ef0cd000916d64fa0c5d09cc809fa7ad244a5767/ --native-null-assertions --no-source-maps -O4 -o /build/source/.dart_tool/flutter_build/bb979760a54ea5b7b8e3f9a1e71676f4/main.dart.js /build/source/.dart_tool/flutter_build/bb979760a54ea5b7b8e3f9a1e71676f4/app.dill</pre>

redisinsight
<pre>node_modules/node-gyp/gyp/tools/pretty_sln.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/vb6dazvi0b5hmshrk3csywb5virb3cdg-python3-3.13.6-env/bin/python3"
node_modules/node-gyp/gyp/tools/pretty_vcproj.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/vb6dazvi0b5hmshrk3csywb5virb3cdg-python3-3.13.6-env/bin/python3"
node_modules/node-gyp/gyp/tools/pretty_gyp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/vb6dazvi0b5hmshrk3csywb5virb3cdg-python3-3.13.6-env/bin/python3"
node_modules/node-gyp/update-gyp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/vb6dazvi0b5hmshrk3csywb5virb3cdg-python3-3.13.6-env/bin/python3"
node_modules/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/8wz12v0345whgkijf0xspd93k3x57dai-nodejs-20.19.4/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/8wz12v0345whgkijf0xspd93k3x57dai-nodejs-20.19.4/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/8wz12v0345whgkijf0xspd93k3x57dai-nodejs-20.19.4/bin/node"
node_modules/sqlite3/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/8wz12v0345whgkijf0xspd93k3x57dai-nodejs-20.19.4/bin/node"
node_modules/sqlite3/node_modules/prebuild-install/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/8wz12v0345whgkijf0xspd93k3x57dai-nodejs-20.19.4/bin/node"
finished yarnConfigHook
Executing yarnConfigHook
Validating consistency between /build/source/redisinsight/api/yarn.lock and /nix/store/2lc482805ak3b6hwsp68paairrsz1v1f-redisinsight-2.70.0-api-offline-cache/yarn.lock
yarn config v1.22.22
success Set "yarn-offline-mirror" to "/nix/store/2lc482805ak3b6hwsp68paairrsz1v1f-redisinsight-2.70.0-api-offline-cache".
Done in 0.09s.
yarn install v1.22.22
[1/4] Resolving packages...
[2/4] Fetching packages...
error Error: EACCES: permission denied, unlink '/nix/store/2lc482805ak3b6hwsp68paairrsz1v1f-redisinsight-2.70.0-api-offline-cache/_tsconfig_node10___node10_1.0.11.tgz'
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.</pre>

rstudio
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
~/source/src/gwt/lib/quarto ~/source
Executing yarnConfigHook
Validating consistency between /build/source/src/gwt/lib/quarto/yarn.lock and /nix/store/pfj01d7442p2q4ql43xmvdm3wx9byb28-offline/yarn.lock
yarn config v1.22.22
success Set "yarn-offline-mirror" to "/nix/store/pfj01d7442p2q4ql43xmvdm3wx9byb28-offline".
Done in 0.08s.
yarn install v1.22.22
[1/4] Resolving packages...
[2/4] Fetching packages...
error EACCES: permission denied, unlink '/nix/store/pfj01d7442p2q4ql43xmvdm3wx9byb28-offline/_swc_core_win32_arm64_msvc___core_win32_arm64_msvc_1.3.64.tgz'
error EACCES: permission denied, unlink '/nix/store/pfj01d7442p2q4ql43xmvdm3wx9byb28-offline/_swc_core_linux_x64_musl___core_linux_x64_musl_1.3.64.tgz'
error EACCES: permission denied, unlink '/nix/store/pfj01d7442p2q4ql43xmvdm3wx9byb28-offline/_swc_core_linux_arm64_gnu___core_linux_arm64_gnu_1.3.64.tgz'
error EACCES: permission denied, unlink '/nix/store/pfj01d7442p2q4ql43xmvdm3wx9byb28-offline/_swc_core_darwin_x64___core_darwin_x64_1.3.64.tgz'
error Error: EACCES: permission denied, unlink '/nix/store/pfj01d7442p2q4ql43xmvdm3wx9byb28-offline/underscore___underscore_1.13.6.tgz'
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
error ENOSPC: no space left on device, write</pre>

rstudio-server
<pre>warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > quarto-vscode-editor > @fluentui/react-components > @fluentui/react-virtualizer@9.0.0-alpha.22" has unmet peer dependency "@types/react@>=16.8.0 <19.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > quarto-vscode-editor > @fluentui/react-components > @fluentui/react-virtualizer@9.0.0-alpha.22" has unmet peer dependency "@types/react-dom@>=16.8.0 <19.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > editor > prosemirror-dev-tools > react-dock@0.2.4" has unmet peer dependency "babel-runtime@^6.3.13".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > editor > prosemirror-dev-tools > react-json-tree@0.11.2" has incorrect peer dependency "react@^15.0.0 || ^16.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > editor > prosemirror-dev-tools > react-json-tree@0.11.2" has incorrect peer dependency "react-dom@^15.0.0 || ^16.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > editor > prosemirror-dev-tools > unstated@2.1.1" has incorrect peer dependency "react@^15.0.0 || ^16.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > quarto-ojs-runtime > @rollup/plugin-commonjs > @rollup/pluginutils@3.1.0" has incorrect peer dependency "rollup@^1.20.0||^2.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > quarto-vscode-editor > @fluentui/react-components > @fluentui/react-accordion > @fluentui/react-aria@9.3.22" has unmet peer dependency "@types/react@>=16.8.0 <19.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > quarto-vscode-editor > @fluentui/react-components > @fluentui/react-accordion > @fluentui/react-aria@9.3.22" has unmet peer dependency "@types/react-dom@>=16.8.0 <19.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > quarto-vscode-editor > @fluentui/react-components > @fluentui/react-accordion > @fluentui/react-context-selector@9.1.22" has unmet peer dependency "@types/react@>=16.8.0 <19.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > quarto-vscode-editor > @fluentui/react-components > @fluentui/react-accordion > @fluentui/react-context-selector@9.1.22" has unmet peer dependency "@types/react-dom@>=16.8.0 <19.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > quarto-vscode-editor > @fluentui/react-components > @fluentui/react-accordion > @fluentui/react-context-selector@9.1.22" has unmet peer dependency "scheduler@^0.19.0 || ^0.20.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > quarto-vscode-editor > @fluentui/react-components > @fluentui/react-accordion > @fluentui/react-jsx-runtime@9.0.0-alpha.6" has unmet peer dependency "@types/react@>=16.8.0 <19.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > quarto-vscode-editor > @fluentui/react-components > @fluentui/react-portal > use-disposable@1.0.1" has unmet peer dependency "@types/react@>=16.8.0 <19.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > quarto-vscode-editor > @fluentui/react-components > @fluentui/react-portal > use-disposable@1.0.1" has unmet peer dependency "@types/react-dom@>=16.8.0 <19.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > editor > prosemirror-dev-tools > @emotion/css > @emotion/babel-plugin@11.10.5" has unmet peer dependency "@babel/core@^7.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > editor > prosemirror-dev-tools > unstated > create-react-context@0.1.6" has incorrect peer dependency "react@^14.0.0 || ^15.0.0 || ^16.0.0".
warning "workspace-aggregator-e9fe7423-1047-4350-b30f-7c1b7697c207 > editor > prosemirror-dev-tools > @emotion/css > @emotion/babel-plugin > @babel/plugin-syntax-jsx@7.18.6" has unmet peer dependency "@babel/core@^7.0.0-0".
error Error: ENOSPC: no space left on device, mkdir '/build/source/src/gwt/lib/quarto/node_modules/@typescript-eslint/eslint-plugin/dist/rules/naming-convention-utils'
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.</pre>

rustdesk-flutter
<pre>   Compiling lazy_static v1.5.0
   Compiling cexpr v0.6.0
   Compiling num-traits v0.2.19
   Compiling peeking_take_while v0.1.2
   Compiling unicode-segmentation v1.11.0
   Compiling rustc-hash v1.1.0
   Compiling lazycell v1.3.0
   Compiling heck v0.3.3
   Compiling scopeguard v1.2.0
   Compiling anyhow v1.0.98
   Compiling strum_macros v0.18.0
   Compiling bytes v1.10.1
   Compiling strum v0.18.0
   Compiling version-compare v0.0.10
rustc-LLVM ERROR: IO failure on output stream: No space left on device
error: could not compile `bytes` (lib)

Caused by:
  process didn't exit successfully: `rustc --crate-name bytes --edition=2018 /build/rustdesk-1.4.1-vendor/bytes-1.10.1/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C panic=abort -C codegen-units=1 --warn=unexpected_cfgs --check-cfg 'cfg(loom)' --cfg 'feature="default"' --cfg 'feature="serde"' --cfg 'feature="std"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("default", "extra-platforms", "serde", "std"))' -C metadata=60bc212b75385303 -C extra-filename=-ad0ee05e7ed8dc59 -C rpath --out-dir /build/source/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/sf05r8srgh21m1804jvagbidggh05n08-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern serde=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde-2ea01fdfb9d550df.rmeta --cap-lints allow -Cforce-frame-pointers=yes` (exit status: 101)
warning: build failed, waiting for other jobs to finish...</pre>

voicevox
<pre>node_modules/.pnpm/electron-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/electron-builder/node_modules/.bin/is-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/builder-util@26.0.11/node_modules/builder-util/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/builder-util@26.0.11/node_modules/builder-util/node_modules/.bin/is-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/@vue+eslint-config-typescript@14.5.0_eslint-plugin-vue@10.1.0_eslint@9.27.0_jiti@2.4.2__vue-e_cll4wjkcfc7jjptrhtfthubphq/node_modules/@vue/eslint-config-typescript/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/@vue+eslint-config-typescript@14.5.0_eslint-plugin-vue@10.1.0_eslint@9.27.0_jiti@2.4.2__vue-e_cll4wjkcfc7jjptrhtfthubphq/node_modules/@vue/eslint-config-typescript/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/@vue+eslint-config-typescript@14.5.0_eslint-plugin-vue@10.1.0_eslint@9.27.0_jiti@2.4.2__vue-e_cll4wjkcfc7jjptrhtfthubphq/node_modules/@vue/eslint-config-typescript/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/sass-embedded-linux-musl-arm64@1.89.0/node_modules/sass-embedded-linux-musl-arm64/dart-sass/sass: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/acorn-walk@8.3.4/node_modules/acorn-walk/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/cross-spawn@7.0.6/node_modules/cross-spawn/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/rimraf@3.0.2/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sswndb8p93xa94x53769zh3lhci99g8f-nodejs-22.18.0/bin/node"
node_modules/.pnpm/app-builder-lib@25.1.8_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@25.1.8_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@25.1.8_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@25.1.8_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/node_modules/.bin/electron-rebuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@25.1.8_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/node_modules/.bin/ejs: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@25.1.8_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/node_modules/.bin/is-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@25.1.8_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/node_modules/.bin/electron-osx-sign: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@25.1.8_dmg-builder@26.0.12_electron-builder-squirrel-windows@25.1.8/node_modules/app-builder-lib/node_modules/.bin/electron-osx-flat: interpreter directive changed from "#!/bin/sh" to "/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh"
node_modules/.pnpm/cross-env@7.0.3/node_modules/cross-env/src/bin/cross-env.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sswndb8p93xa94x53769zh3lhci99g8f-nodejs-22.18.0/bin/node"
node_modules/.pnpm/cross-env@7.0.3/node_modules/cross-env/src/bin/cross-env-shell.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/sswndb8p93xa94x53769zh3lhci99g8f-nodejs-22.18.0/bin/node"</pre>

wox
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7wxh2xdsvff0l42fycgqlwd7chxpy1kg-source
source root is source/wox.core
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .</pre>
