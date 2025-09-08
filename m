From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nodejs_20: 20.19.4 -> 20.19.5
Date: Mon, 08 Sep 2025 13:37:00 +0000
Message-ID: <441167.c3266368463@nixpkgs.nixlore.dev>
In-Reply-To: <441167@nixpkgs.nixlore.dev>
References: <441167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441167#issuecomment-3266368463
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441167`
Commit: `b9c56653a445975de76855f374f7e1b746e350e2`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- bitwarden-cli

  :white_check_mark: 35 packages built:

- balena-cli
- base16-builder
- bitwarden-desktop
- claude-code
- clever-tools
- corepack_20
- dashy-ui
- devcontainer
- ethercalc
- github-runner
- httptoolkit
- httptoolkit-server
- isso
- isso.dist
- isso.doc
- jellyfin
- jellyfin-media-player
- jellyfin-web
- lemmy-ui
- math-preview
- mealie
- mealie.dist
- meshcentral
- netlify-cli
- nodejs-slim_20
- nodejs-slim_20.dev
- nodejs-slim_20.libv8
- nodejs_20
- nodejs_20.dev
- nodejs_20.libv8
- rqbit
- send
- snyk
- tandoor-recipes
- whitebophir

---

Error logs: `aarch64-darwin`

bitwarden-cli
<pre>npm error    23 | struct _LIBCPP_TEMPLATE_VIS char_traits;
npm error       |                             ^
npm error 9 errors generated.
npm error make: *** [argon2.target.mk:138: Release/obj.target/argon2/argon2.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/private/tmp/nix-build-bitwarden-cli-2025.4.0.drv-0/source/node_modules/node-gyp/lib/build.js:216:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/w2q0xhh86pl755ba2gqksmcfgw9brbl3-nodejs-20.19.5/bin/node&quot; &quot;/private/tmp/nix-build-bitwarden-cli-2025.4.0.drv-0/source/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /private/tmp/nix-build-bitwarden-cli-2025.4.0.drv-0/source/node_modules/argon2
npm error gyp ERR! node -v v20.19.5
npm error gyp ERR! node-gyp -v v10.3.1
npm error gyp ERR! not ok
npm verbose cwd /private/tmp/nix-build-bitwarden-cli-2025.4.0.drv-0/source
npm verbose os Darwin 24.6.0
npm verbose node v20.19.5
npm verbose npm  v10.8.2
npm verbose exit 1
npm verbose code 1
npm error A complete log of this run can be found in: /private/tmp/nix-build-bitwarden-cli-2025.4.0.drv-0/cache/_logs/2025-09-08T12_34_40_159Z-debug-0.log</pre>
