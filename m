From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: gst-plugin has a new home
Date: Thu, 08 Oct 2026 11:10:24 +0000
Message-ID: <570953.c6058570544@nixpkgs.nixlore.dev>
In-Reply-To: <570953@nixpkgs.nixlore.dev>
References: <570953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570953#issuecomment-6058570544
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570953`
Commit: `f5c0cc50d8d97c85db2366e1dd69a5b3cee0e324`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- radicle-desktop

  ❌ 2 packages failed to build:

- dorion
- project-graph

  ✅ 68 packages built:

- alcom
- arnis
- cyberia
- deadlock-mod-manager
- annot
- clash-verge-rev
- devpod-desktop
- emerald-legacy-launcher-unwrapped
- en-croissant
- balatro-mod-manager
- fedistar
- flightcore
- fluux-messenger
- flying-carpet
- gg-jj
- gale
- atuin-desktop
- headphones-toolbox
- iloader
- inkycap
- insulator2
- kanri
- cc-switch
- kftray
- lookout
- kide
- lrcget
- catppuccinifier-gui
- mediaharbor
- modrinth-app
- modrinth-app-unwrapped
- firezone-gui-client
- neohtop
- music-assistant-desktop
- noriskclient-launcher-unwrapped
- noriskclient-launcher
- overlayed
- motrix-next
- owmods-gui
- pawn-appetit
- portmaster
- quantframe
- proton-authenticator
- ratspeak
- rclone-ui
- restic-browser
- readest
- samira
- rquickshare
- sftool-gui
- sone
- surrealist
- tabularis
- tikz-editor
- treedome
- trgui-ng
- venator
- chiri
- wealthfolio
- zmk-studio
- yaak
- cinny-desktop
- handy
- gitbutler
- murmure
- rapidraw
- stirling-pdf-desktop
- emerald-legacy-launcher

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- radicle-desktop

  ❌ 6 packages failed to build:

- chiri
- fluux-messenger
- dorion
- kanri
- project-graph
- gitbutler

  ✅ 58 packages built:

- alcom
- balatro-mod-manager
- arnis
- cyberia
- annot
- atuin-desktop
- cc-switch
- deadlock-mod-manager
- emerald-legacy-launcher-unwrapped
- fedistar
- flightcore
- en-croissant
- gg-jj
- gale
- devpod-desktop
- clash-verge-rev
- flying-carpet
- iloader
- cinny-desktop
- inkycap
- lookout
- lrcget
- kftray
- headphones-toolbox
- kide
- neohtop
- music-assistant-desktop
- noriskclient-launcher-unwrapped
- overlayed
- owmods-gui
- insulator2
- pawn-appetit
- portmaster
- proton-authenticator
- catppuccinifier-gui
- quantframe
- motrix-next
- ratspeak
- rclone-ui
- noriskclient-launcher
- restic-browser
- readest
- sftool-gui
- sone
- rquickshare
- surrealist
- tikz-editor
- trgui-ng
- venator
- wealthfolio
- yaak
- tabularis
- zmk-studio
- firezone-gui-client
- murmure
- handy
- rapidraw
- stirling-pdf-desktop

---

project-graph
<pre>Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing tauriInstallHook
Finished tauriInstallHook
Running phase: tauriFixupHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;tauriFixupHook&quot; }
Executing tauriFixupHook
Running phase: gappsWrapperArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;gappsWrapperArgsHook&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Wrapping program &#x27;/nix/store/bq6gq1i2pj1v549dg4kikmry3sn359w3-project-graph-3.0.8/bin/project-graph&#x27;
&lt;stdin&gt;: In function &#x27;main&#x27;:
&lt;stdin&gt;:72:6: error: #error --prefix XDG_DATA_DIRS would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as &quot;search the current directory&quot; by shells, execvp() and the dynamic linker, see https:</pre>

---

Error logs: `aarch64-linux`

chiri
<pre>dist/assets/rolldown-runtime-CbXtAM7H.js    0.58 kB │ gzip:   0.36 kB
dist/assets/tauri-plugins.js                7.23 kB │ gzip:   2.67 kB
dist/assets/date-fns.js                    23.27 kB │ gzip:   6.72 kB
dist/assets/frimousse.js                   23.50 kB │ gzip:   8.32 kB
dist/assets/tauri-core.js                  30.24 kB │ gzip:   6.62 kB
dist/assets/sonner.js                      33.55 kB │ gzip:   9.35 kB
dist/assets/tanstack-query.js              36.03 kB │ gzip:  10.57 kB
dist/assets/lucide.js                      43.63 kB │ gzip:  14.39 kB
dist/assets/dnd-kit.js                     57.65 kB │ gzip:  18.97 kB
dist/assets/rrule-temporal.js             139.41 kB │ gzip:  40.06 kB
dist/assets/react.js                      178.25 kB │ gzip:  56.29 kB
dist/assets/index-B62DX40x.js             981.76 kB │ gzip: 238.96 kB

✓ built in 28.24s
[plugin builtin:vite-reporter]
(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rolldownOptions.output.codeSplitting to improve chunking: https://rolldown.rs/reference/OutputOptions.codeSplitting
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
       Error failed to build app: Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.</pre>

fluux-messenger
<pre>npm error gyp ERR! find Python https://github.com/nodejs/node-gyp#installation
npm error gyp ERR! find Python **********************************************************
npm error gyp ERR! find Python
npm error gyp ERR! configure error
npm error gyp ERR! stack Error: Could not find any Python installation to use
npm error gyp ERR! stack at PythonFinder.fail (/nix/store/cjkjn17wr5gqa8w6dhyq5m6msf6mcslv-nodejs-slim-24.21.0-npm/lib/node_modules/npm/node_modules/node-gyp/lib/find-python.js:300:11)
npm error gyp ERR! stack at PythonFinder.findPython (/nix/store/cjkjn17wr5gqa8w6dhyq5m6msf6mcslv-nodejs-slim-24.21.0-npm/lib/node_modules/npm/node_modules/node-gyp/lib/find-python.js:160:17)
npm error gyp ERR! stack at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
npm error gyp ERR! stack at async configure (/nix/store/cjkjn17wr5gqa8w6dhyq5m6msf6mcslv-nodejs-slim-24.21.0-npm/lib/node_modules/npm/node_modules/node-gyp/lib/configure.js:27:18)
npm error gyp ERR! stack at async run (/nix/store/cjkjn17wr5gqa8w6dhyq5m6msf6mcslv-nodejs-slim-24.21.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js:81:18)
npm error gyp ERR! System Linux 6.18.54
npm error gyp ERR! command &quot;/nix/store/phkl7194mcixrzbkmiy6pq9mynm5c6bc-nodejs-slim-24.21.0/bin/node&quot; &quot;/nix/store/cjkjn17wr5gqa8w6dhyq5m6msf6mcslv-nodejs-slim-24.21.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /build/fluux-messenger-0.17.4-source/node_modules/msgpackr-extract
npm error gyp ERR! node -v v24.21.0
npm error gyp ERR! node-gyp -v v12.4.0
npm error gyp ERR! $npm_package_name msgpackr-extract
npm error gyp ERR! $npm_package_version 3.0.4
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/mn4gl93vib8l17lz85g6jzr9cn774bzs-fluux-messenger-0.17.4-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

kanri
<pre>[nitro]   ├─ /licenses (2724ms)
[nitro]   ├─ /licenses/dev_js (2731ms)
[nitro]   ├─ / (2647ms)
[nitro]   ├─ /200.html (2735ms)
[nitro]   ├─ /404.html (2738ms)
[nitro]   ├─ /index.html (2757ms)
[nitro]   ├─ /licenses/rust (2701ms)
[nitro] ℹ Prerendered 9 routes in 36.261 seconds
[nitro] ✔ Generated public .output/public
[nitro] ✔ You can preview this build using npx serve .output/public

[nuxi]  WARN  HTML content not prerendered because ssr: false was set. You can read more in https://nuxt.com/docs/getting-started/deployment#static-hosting.

[nuxi] ✔ You can now deploy .output/public to any static hosting!
Done in 531.29s.
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 16 --target aarch64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target aarch64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error failed to build app: Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.</pre>

project-graph
<pre>

 NX   Running targets build, tauri:build for 5 projects

   ✔  5/6 succeeded [0 read from cache]
   ✖  1/6 failed

 NX   Ran targets build, tauri:build for 5 projects (1h)

   ✔  5/6 succeeded [0 read from cache]

   ✖  1/6 targets failed, including the following:

      - nx run @graphif/project-graph:tauri:build

 ELIFECYCLE  Command failed with exit code 1.</pre>

gitbutler
<pre>   Compiling but-oxidize v0.0.0 (/build/source/crates/but-oxidize)
   Compiling but-utils v0.0.0 (/build/source/crates/but-utils)
   Compiling but-settings v0.0.0 (/build/source/crates/but-settings)
   Compiling but-core v0.0.0 (/build/source/crates/but-core)
   Compiling but-graph v0.0.0 (/build/source/crates/but-graph)
   Compiling gitbutler-reference v0.0.0 (/build/source/crates/gitbutler-reference)
   Compiling but-askpass v0.0.0 (/build/source/crates/but-askpass)
   Compiling rusqlite v0.39.0
   Compiling but-meta v0.0.0 (/build/source/crates/but-meta)
   Compiling but-ctx v0.0.0 (/build/source/crates/but-ctx)
   Compiling gitbutler-git v0.0.0 (/build/source/crates/gitbutler-git)
    Finished `release` profile [optimized] target(s) in 29m 45s
+ &#x27;[&#x27; &#x27;&#x27; == windows &#x27;]&#x27;
+ &#x27;[&#x27; &#x27;&#x27; == linux &#x27;]&#x27;
+ bash ./crates/gitbutler-tauri/inject-git-binaries.sh
[./crates/gitbutler-tauri/inject-git-binaries.sh] injecting gitbutler-git binaries into crates/gitbutler-tauri (TRIPLE=aarch64-unknown-linux-gnu)

&#x27;./crates/gitbutler-tauri/../../target/aarch64-unknown-linux-gnu/release/gitbutler-git-askpass&#x27; -&gt; &#x27;./crates/gitbutler-tauri/../../crates/gitbutler-tauri/gitbutler-git-askpass-aarch64-unknown-linux-gnu&#x27;
&#x27;./crates/gitbutler-tauri/../../target/aarch64-unknown-linux-gnu/release/gitbutler-git-setsid&#x27; -&gt; &#x27;./crates/gitbutler-tauri/../../crates/gitbutler-tauri/gitbutler-git-setsid-aarch64-unknown-linux-gnu&#x27;
       Error failed to build app: Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.</pre>
