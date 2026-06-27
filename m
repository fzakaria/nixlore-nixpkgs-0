From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant-desktop: 0.4.0 -> 0.4.2
Date: Sat, 27 Jun 2026 13:57:23 +0000
Message-ID: <536044.c4818153725@nixpkgs.nixlore.dev>
In-Reply-To: <536044@nixpkgs.nixlore.dev>
References: <536044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536044#issuecomment-4818153725
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536044`
Commit: `aee003a252c6e601564d75106597043166dcd3bb`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- music-assistant-desktop

---
### `aarch64-linux`

  :x: 1 package failed to build:

- music-assistant-desktop

---

music-assistant-desktop
<pre>[4/4] Rebuilding all packages...
warning Ignored scripts due to flag.
Done in 22.68s.
patching script interpreter paths in node_modules
node_modules/pidtree/bin/pidtree.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/60vys190zxlx4k1jz0kyvk4vydzr7qml-nodejs-24.16.0/bin/node&quot;
node_modules/husky/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/60vys190zxlx4k1jz0kyvk4vydzr7qml-nodejs-24.16.0/bin/node&quot;
node_modules/yaml/bin.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/60vys190zxlx4k1jz0kyvk4vydzr7qml-nodejs-24.16.0/bin/node&quot;
node_modules/lint-staged/bin/lint-staged.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/60vys190zxlx4k1jz0kyvk4vydzr7qml-nodejs-24.16.0/bin/node&quot;
node_modules/@tauri-apps/cli/tauri.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/60vys190zxlx4k1jz0kyvk4vydzr7qml-nodejs-24.16.0/bin/node&quot;
node_modules/prettier/bin/prettier.cjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/60vys190zxlx4k1jz0kyvk4vydzr7qml-nodejs-24.16.0/bin/node&quot;
finished yarnConfigHook
configurePhase completed in 36 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 12 --target aarch64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target aarch64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error failed to build app: Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.</pre>
