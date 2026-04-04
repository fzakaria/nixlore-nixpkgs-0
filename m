From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri: fix NVIDIA issue by disabling explicit sync
Date: Sat, 04 Apr 2026 19:48:46 +0000
Message-ID: <506657.c4187647980@nixpkgs.nixlore.dev>
In-Reply-To: <506657@nixpkgs.nixlore.dev>
References: <506657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506657#issuecomment-4187647980
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506657`
Commit: `90f8af0c4f9e4db25f67bcf779e980b3344b9ed5`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- rclone-ui
- sftool-gui
- venator

  :white_check_mark: 45 packages built:

- alcom
- atuin-desktop
- balatro-mod-manager
- catppuccinifier-gui
- cinny-desktop
- clash-verge-rev
- deadlock-mod-manager
- devpod-desktop
- dorion
- en-croissant
- fedistar
- firezone-gui-client
- flying-carpet
- gale
- gg-jj
- gitbutler
- headphones-toolbox
- insulator2
- kanri
- kide
- lrcget
- modrinth-app
- modrinth-app-unwrapped
- neohtop
- noriskclient-launcher
- noriskclient-launcher-unwrapped
- opencode-desktop
- overlayed
- pawn-appetit
- quantframe
- radicle-desktop
- rapidraw
- readest
- restic-browser
- rquickshare
- samira
- slimevr
- stirling-pdf-desktop
- surrealist
- tabularis
- treedome
- trgui-ng
- wealthfolio
- yaak
- zmk-studio

---

Error logs: `x86_64-linux`

rclone-ui
<pre>  npx update-browserslist-db@latest
  Why you should do it regularly: https://github.com/browserslist/update-db#readme
lib/query.ts (1:0): Module level directives cause errors when bundled, &quot;use no memo&quot; in &quot;lib/query.ts&quot; was ignored.
✓ 4516 modules transformed.
dist/index.html                               0.95 kB │ gzip:   0.52 kB
dist/assets/index-CH3DnkfS.css              265.60 kB │ gzip:  29.08 kB
dist/assets/index-Cz_lBy9T.js                 0.07 kB │ gzip:   0.09 kB
dist/assets/setupDragRegions-CnSObQir.js      1.41 kB │ gzip:   0.71 kB
dist/assets/index-Dw-w_h9V.js             2,578.99 kB │ gzip: 745.22 kB
✓ built in 5.32s
error: no matching package found
searched package name: `tao-macros`
perhaps you meant:      gtk3-macros, tauri-macros, time-macros, ...
location searched: directory source `/build/rclone-ui-3.5.0-vendor/source-registry-0` (which is replacing registry `crates-io`)
required by package `wry v0.53.5`
    ... which satisfies dependency `wry = &quot;^0.53.4&quot;` (locked to 0.53.5) of package `tauri-runtime-wry v2.9.3`
    ... which satisfies dependency `tauri-runtime-wry = &quot;^2.9.3&quot;` (locked to 2.9.3) of package `tauri v2.9.5`
    ... which satisfies dependency `tauri = &quot;^2.9.2&quot;` (locked to 2.9.5) of package `rclone-ui v3.5.0 (/build/source/src-tauri)`
As a reminder, you&#x27;re using offline mode (--offline) which can sometimes cause surprising resolution failures, if this error is too confusing you may wish to retry without `--offline`.
       Error failed to build app: failed to build app</pre>

sftool-gui
<pre>node_modules/.pnpm/node_modules/.bin/he: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/vue-demi-fix: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/browserslist: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/update-browserslist-db: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/parser: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/esbuild: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/glob: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh&quot;
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 6 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.6.2) : @tauri-apps/api (v2.5.0)</pre>
