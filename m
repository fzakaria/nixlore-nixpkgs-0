From: "xNefas" <xNefas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantframe: 1.5.9 -> 1.5.10
Date: Fri, 12 Dec 2025 19:36:33 +0000
Message-ID: <470219.c3647883263@nixpkgs.nixlore.dev>
In-Reply-To: <470219@nixpkgs.nixlore.dev>
References: <470219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470219#issuecomment-3647883263
X-GitHub-Login: xNefas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470219`
Commit: `89348e6c129082ad8b40dbea9dfe1405fc1877b6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- quantframe

---

Error logs: `x86_64-linux`

quantframe
<pre>node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/update-browserslist-db: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/rimraf: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/acorn: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/browserslist: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/esbuild: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 24 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.6.2) : @tauri-apps/api (v2.0.0)
tauri-plugin-http (v2.4.4) : @tauri-apps/plugin-http (v2.2.0)
tauri-plugin-fs (v2.3.0) : @tauri-apps/plugin-fs (v2.2.0)</pre>
