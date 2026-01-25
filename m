From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: gstreamer plugin for asset protocol
Date: Sun, 25 Jan 2026 14:33:56 +0000
Message-ID: <483356.c3796746996@nixpkgs.nixlore.dev>
In-Reply-To: <483356@nixpkgs.nixlore.dev>
References: <483356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483356#issuecomment-3796746996
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483356`
Commit: `8c38b9355c16e48e358a3300f7fceded0e4b0677`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- dorion
- quantframe
- sftool-gui
- venator

  :white_check_mark: 36 packages built:

- alcom
- aonsoku
- atuin-desktop
- catppuccinifier-gui
- clash-verge-rev
- deadlock-mod-manager
- devpod-desktop
- fedistar
- firezone-gui-client
- flying-carpet
- gale
- gg-jj
- gitbutler
- headphones-toolbox
- kanri
- kide
- lrcget
- modrinth-app
- modrinth-app-unwrapped
- neohtop
- noriskclient-launcher
- noriskclient-launcher-unwrapped
- overlayed
- radicle-desktop
- rapidraw
- rclone-ui
- readest
- restic-browser
- rquickshare
- samira
- slimevr
- surrealist
- treedome
- trgui-ng
- wealthfolio
- yaak

---

Error logs: `x86_64-linux`

dorion
<pre>/build/source/src-tauri/extension_webkit
Installing dependencies
(node:1425) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `node --trace-deprecation ...` to show where the warning was created)
? The modules directory at &quot;/build/source/node_modules&quot; will be removed and reinstalled from scratch. Proceed? (Y/n) ‣ truePatching scripts
patching script interpreter paths in
No arguments supplied to patchShebangs
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16
[1/2] Building CXX object CMakeFiles/extension.dir/main.cpp.o
[2/2] Linking CXX shared library libextension.so
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.8.5) : @tauri-apps/api (v2.0.0)</pre>

quantframe
<pre>node_modules/.pnpm/react-dom@18.3.1_react@18.3.1/node_modules/react-dom/node_modules/.bin/loose-envify: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/prosemirror-markdown@1.13.0/node_modules/prosemirror-markdown/node_modules/.bin/markdown-it: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@eslint+eslintrc@2.1.4/node_modules/@eslint/eslintrc/node_modules/.bin/js-yaml: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/rollup@4.14.2/node_modules/rollup/dist/bin/rollup: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/9cyx2v23dip6p9q98384k9v06c96qskb-nodejs-24.13.0/bin/node&quot;
node_modules/.pnpm/which@2.0.2/node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/9cyx2v23dip6p9q98384k9v06c96qskb-nodejs-24.13.0/bin/node&quot;
node_modules/.pnpm/acorn-jsx@5.3.2_acorn@8.14.0/node_modules/acorn-jsx/node_modules/.bin/acorn: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/scheduler@0.23.2/node_modules/scheduler/node_modules/.bin/loose-envify: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@tauri-apps+cli@2.2.5/node_modules/@tauri-apps/cli/tauri.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/9cyx2v23dip6p9q98384k9v06c96qskb-nodejs-24.13.0/bin/node&quot;
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.6.2) : @tauri-apps/api (v2.0.0)
tauri-plugin-http (v2.4.4) : @tauri-apps/plugin-http (v2.2.0)
tauri-plugin-fs (v2.3.0) : @tauri-apps/plugin-fs (v2.2.0)</pre>

sftool-gui
<pre>node_modules/.pnpm/@babel+parser@7.27.1/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/9cyx2v23dip6p9q98384k9v06c96qskb-nodejs-24.13.0/bin/node&quot;
node_modules/.pnpm/glob@10.4.5/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/9cyx2v23dip6p9q98384k9v06c96qskb-nodejs-24.13.0/bin/node&quot;
node_modules/.pnpm/cssesc@3.0.0/node_modules/cssesc/bin/cssesc: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/9cyx2v23dip6p9q98384k9v06c96qskb-nodejs-24.13.0/bin/node&quot;
node_modules/.pnpm/vue@3.5.13_typescript@5.6.3/node_modules/vue/node_modules/.bin/tsserver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/vue@3.5.13_typescript@5.6.3/node_modules/vue/node_modules/.bin/tsc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@vitejs+plugin-vue@5.2.3_vite@6.3.4_jiti@2.4.2_lightningcss@1.29.2_yaml@2.7.1__vue@3.5.13_typescript@5.6.3_/node_modules/@vitejs/plugin-vue/node_modules/.bin/vite: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/postcss-import@15.1.0_postcss@8.5.3/node_modules/postcss-import/node_modules/.bin/resolve: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/which@2.0.2/node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/9cyx2v23dip6p9q98384k9v06c96qskb-nodejs-24.13.0/bin/node&quot;
node_modules/.pnpm/@vue+compiler-core@3.5.13/node_modules/@vue/compiler-core/node_modules/.bin/parser: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/rollup@4.40.1/node_modules/rollup/dist/bin/rollup: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/9cyx2v23dip6p9q98384k9v06c96qskb-nodejs-24.13.0/bin/node&quot;
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.6.2) : @tauri-apps/api (v2.5.0)</pre>

venator
The vendor staging phase failed and the derivation itself didn't produce logs.
<pre>nix log /nix/store/ingdl5rkmwkh88w9dan7zw2xliczmr9i-venator-1.0.4-vendor-staging.drv

Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9mk843n5013fk97247hw2rw1qqyiki8c-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Traceback (most recent call last):
  File &quot;/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util&quot;, line 349, in <module>
    main()
    &tilde;&tilde;&tilde;&tilde;^^
  File &quot;/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util&quot;, line 345, in main
    subcommand_func()
    &tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;^^
  File &quot;/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util&quot;, line 336, in <lambda>
    &quot;create-vendor-staging&quot;: lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
                                     &tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;&tilde;^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util&quot;, line 127, in create_vendor_staging
    cargo_lock_toml = load_toml(lockfile_path)
  File &quot;/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util&quot;, line 23, in load_toml
    with open(path, &quot;rb&quot;) as f:
         &tilde;&tilde;&tilde;&tilde;^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: 'Cargo.lock'</pre>
