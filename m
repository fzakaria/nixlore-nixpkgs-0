From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.11 -> 1.3.13
Date: Sun, 03 May 2026 13:38:20 +0000
Message-ID: <508770.c4366299347@nixpkgs.nixlore.dev>
In-Reply-To: <508770@nixpkgs.nixlore.dev>
References: <508770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508770#issuecomment-4366299347
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508770`
Commit: `9dd5558b06dbdacbf635a3dd36dce1b1a7ee3a89`

---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

- atuin-desktop
- balatro-mod-manager
- bun
- convertx
- duplicati
- equibop
- filen-cli
- gitlab-duo
- gleam
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- opencode-desktop
- surrealist
- swagger-typescript-api
- windmill

---
### `aarch64-linux`

  :x: 1 package failed to build:

- balatro-mod-manager

  :white_check_mark: 15 packages built:

- atuin-desktop
- bun
- convertx
- duplicati
- equibop
- filen-cli
- gitlab-duo
- gleam
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- opencode-desktop
- surrealist
- windmill

---
### `x86_64-darwin`

  :white_check_mark: 7 packages built:

- atuin-desktop
- duplicati
- filen-cli
- gleam
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev

---
### `aarch64-darwin`

  :white_check_mark: 10 packages built:

- atuin-desktop
- bun
- duplicati
- filen-cli
- gleam
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- opencode-desktop

---

Error logs: `aarch64-linux`

balatro-mod-manager
<pre>  Require stack:
  - /build/source/node_modules/rollup/dist/native.js
      at Module._resolveFilename (node:internal/modules/cjs/loader:1456:15)
      at defaultResolveImpl (node:internal/modules/cjs/loader:1066:19)
      at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1071:22)
      at Module._load (node:internal/modules/cjs/loader:1242:25)
      at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
      at Module.require (node:internal/modules/cjs/loader:1556:12)
      at require (node:internal/modules/helpers:152:16)
      at requireWithFriendlyError (/build/source/node_modules/rollup/dist/native.js:46:10)
      at Object.&lt;anonymous&gt; (/build/source/node_modules/rollup/dist/native.js:73:76)
      at Module._compile (node:internal/modules/cjs/loader:1812:14) {
    code: &#x27;MODULE_NOT_FOUND&#x27;,
    requireStack: [ &#x27;/build/source/node_modules/rollup/dist/native.js&#x27; ]
  }
}

Node.js v24.14.1
error: script &quot;build&quot; exited with code 1
       Error beforeBuildCommand `bun run build` failed with exit code 1</pre>
