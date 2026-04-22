From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.11 backport] nodejs_24: 24.14.1 -> 24.15.0
Date: Wed, 22 Apr 2026 21:44:14 +0000
Message-ID: <512472.c4300155675@nixpkgs.nixlore.dev>
In-Reply-To: <512472@nixpkgs.nixlore.dev>
References: <512472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512472#issuecomment-4300155675
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512472`
Commit: `57a8152bce6a37eaf62657bbd7af0dd84e50d2b4`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- nodePackages_latest.prebuild-install

  :x: 2 packages failed to build:

- nodePackages_latest.esy
- nodePackages_latest.vega-cli

  :white_check_mark: 51 packages built:

- balena-cli
- claude-code-router
- corepack_24 (corepack_latest)
- filebrowser
- github-runner
- mealie
- mealie.dist
- nodePackages_latest.alex
- nodePackages_latest.awesome-lint
- nodePackages_latest.aws-cdk
- nodePackages_latest.browser-sync
- nodePackages_latest.browserify
- nodePackages_latest.clipboard-cli
- nodePackages_latest.coc-go
- nodePackages_latest.coc-tsserver
- nodePackages_latest.cpy-cli
- nodePackages_latest.dotenv-vault
- nodePackages_latest.elasticdump
- nodePackages_latest.emoj
- nodePackages_latest.fauna-shell
- nodePackages_latest.fkill-cli
- nodePackages_latest.grunt-cli
- nodePackages_latest.gulp-cli
- nodePackages_latest.js-yaml
- nodePackages_latest.jsdoc
- nodePackages_latest.lcov-result-merger
- nodePackages_latest.mathjax
- nodePackages_latest.node-gyp-build
- nodePackages_latest.node2nix
- nodejs_24 (nodePackages_latest.nodejs, nodejs_latest)
- nodejs_24.dev (nodePackages_latest.nodejs.dev, nodejs_latest.dev)
- nodejs_24.libv8 (nodePackages_latest.nodejs.libv8, nodejs_latest.libv8)
- nodePackages_latest.np
- nodePackages_latest.postcss
- nodePackages_latest.pscid
- nodePackages_latest.pulp
- nodePackages_latest.purescript-language-server
- nodePackages_latest.purescript-psa
- nodePackages_latest.purs-tidy
- nodePackages_latest.rush
- nodePackages_latest.sass
- nodePackages_latest.semver
- nodePackages_latest.sloc
- nodePackages_latest.vercel
- nodePackages_latest.wavedrom-cli
- nodejs-slim_24 (nodejs-slim_latest)
- nodejs-slim_24.dev (nodejs-slim_latest.dev)
- nodejs-slim_24.libv8 (nodejs-slim_latest.libv8)
- podman-desktop
- signal-desktop
- starkiller

---

Error logs: `aarch64-darwin`

nodePackages_latest.esy
<pre>\|/npm error code 1
/npm error path /nix/store/mgynjhigjx8b2hr5jj809hnn27rvgk81-esy-0.8.0/lib/node_modules/esy
/npm error command failed
/npm error command sh -c node -e &quot;process.env[&#x27;OCAML_VERSION&#x27;] = process.platform == &#x27;linux&#x27; ? &#x27;4.12.0-musl.static.flambda&#x27;: &#x27;4.12.0&#x27;; process.env[&#x27;OCAML_PKG_NAME&#x27;] = &#x27;ocaml&#x27;; require(&#x27;./postinstall.js&#x27;)&quot;
/npm error importing: esy_zlib-69728f06
npm error importing: esy-bca994a1
npm error Done!
npm error Detected macOS arm64. Signing binaries...
/npm error error: Error: Command failed: codesign --sign - --force --preserve-metadata=entitlements,requirements,flags,runtime /nix/store/mgynjhigjx8b2hr5jj809hnn27rvgk81-esy-0.8.0/lib/node_modules/esy/3/i/esy-bca994a1/bin/esy
npm error     at genericNodeError (node:internal/errors:985:15)
npm error     at wrappedFn (node:internal/errors:539:14)
npm error     at checkExecSyncError (node:child_process:925:11)
npm error     at Object.execSync (node:child_process:997:15)
npm error     at codesign (/nix/store/mgynjhigjx8b2hr5jj809hnn27rvgk81-esy-0.8.0/lib/node_modules/esy/esyInstallRelease.js:186:6)
npm error     at sign (/nix/store/mgynjhigjx8b2hr5jj809hnn27rvgk81-esy-0.8.0/lib/node_modules/esy/esyInstallRelease.js:192:3)
npm error     at /nix/store/mgynjhigjx8b2hr5jj809hnn27rvgk81-esy-0.8.0/lib/node_modules/esy/esyInstallRelease.js:527:7
npm error     at Array.forEach (&lt;anonymous&gt;)
npm error     at /nix/store/mgynjhigjx8b2hr5jj809hnn27rvgk81-esy-0.8.0/lib/node_modules/esy/esyInstallRelease.js:526:19
/npm error A complete log of this run can be found in: /nix/var/nix/builds/nix-65829-4043615476/.npm/_logs/2026-04-22T21_42_40_135Z-debug-0.log
/</pre>

nodePackages_latest.vega-cli
<pre>npm error gyp ERR! cwd /nix/store/zrfq9k2dr0fkkgdkcr9y10f6njgprd0p-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/canvas
npm error gyp ERR! node -v v24.15.0
npm error gyp ERR! node-gyp -v v12.2.0
npm error gyp ERR! $npm_package_name canvas
npm error gyp ERR! $npm_package_version 2.11.2
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/b06wg8qk5bcvq5xcqrgq9nah23h71kj2-nodejs-24.15.0/bin/node /nix/store/b06wg8qk5bcvq5xcqrgq9nah23h71kj2-nodejs-24.15.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/store/zrfq9k2dr0fkkgdkcr9y10f6njgprd0p-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/store/zrfq9k2dr0fkkgdkcr9y10f6njgprd0p-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/store/zrfq9k2dr0fkkgdkcr9y10f6njgprd0p-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:509:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1124:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:306:5)
npm error node-pre-gyp ERR! System Darwin 25.4.0
npm error node-pre-gyp ERR! command &quot;/nix/store/b06wg8qk5bcvq5xcqrgq9nah23h71kj2-nodejs-24.15.0/bin/node&quot; &quot;/nix/store/zrfq9k2dr0fkkgdkcr9y10f6njgprd0p-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/store/zrfq9k2dr0fkkgdkcr9y10f6njgprd0p-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.15.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
|npm error A complete log of this run can be found in: /nix/var/nix/builds/nix-65829-4043615477/.npm/_logs/2026-04-22T21_42_54_476Z-debug-0.log
|</pre>
