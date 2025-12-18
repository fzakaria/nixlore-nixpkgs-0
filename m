From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grunt-cli: init at 1.5.0, nodePackages.grunt-cli: drop
Date: Thu, 18 Dec 2025 16:45:32 +0000
Message-ID: <472069.c3671174047@nixpkgs.nixlore.dev>
In-Reply-To: <472069@nixpkgs.nixlore.dev>
References: <472069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472069#issuecomment-3671174047
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472069`
Commit: `3a4e67d3b8c38ea1ef984747c4d7f3b690fd156d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nodePackages.vercel
- nodePackages_latest.vercel

  :white_check_mark: 43 packages built:

- grunt-cli
- haskellPackages.tailwind
- haskellPackages.tailwind.doc
- idmail
- mpvScripts.mpv-cheatsheet
- node2nix (nodePackages.node2nix)
- nodePackages.alex
- nodePackages.aws-cdk
- nodePackages.browser-sync
- nodePackages.browserify
- nodePackages.coc-tsserver
- nodePackages.dotenv-vault
- nodePackages.elasticdump
- nodePackages.esy
- nodePackages.gulp-cli
- nodePackages.js-yaml
- nodePackages.postcss
- nodePackages.rush
- nodePackages.sass
- nodePackages.semver
- nodePackages.vega-cli
- nodePackages.wavedrom-cli
- nodePackages_latest.alex
- nodePackages_latest.aws-cdk
- nodePackages_latest.browser-sync
- nodePackages_latest.browserify
- nodePackages_latest.coc-tsserver
- nodePackages_latest.dotenv-vault
- nodePackages_latest.elasticdump
- nodePackages_latest.esy
- nodePackages_latest.gulp-cli
- nodePackages_latest.js-yaml
- nodePackages_latest.node2nix
- nodePackages_latest.postcss
- nodePackages_latest.rush
- nodePackages_latest.sass
- nodePackages_latest.semver
- nodePackages_latest.vega-cli
- nodePackages_latest.wavedrom-cli
- tests.writers.bin.js
- tests.writers.simple.js
- vimPlugins.coc-tsserver
- x2t

---

Error logs: `x86_64-linux`

nodePackages.vercel
<pre>npm error
npm error [esbuild] Trying to install package &quot;@esbuild/linux-x64&quot; using npm
npm error [esbuild] Failed to install package &quot;@esbuild/linux-x64&quot; using npm: Command failed: npm install --loglevel=error --prefer-offline --no-audit --progress=false @esbuild/linux-x64@0.27.0
npm error npm error code ENOTCACHED
npm error npm error request to https://registry.npmjs.org/@esbuild%2flinux-x64 failed: cache mode is &#x27;only-if-cached&#x27; but no cached response is available.
npm error npm error A complete log of this run can be found in: /build/.npm/_logs/2025-12-18T16_42_23_278Z-debug-0.log
npm error
npm error [esbuild] Trying to download &quot;https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-0.27.0.tgz&quot;
npm error [esbuild] Failed to download &quot;https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-0.27.0.tgz&quot;: getaddrinfo EAI_AGAIN registry.npmjs.org
npm error /nix/store/vzm5x7wv3szmlvgp91mcqchqczj1fbm2-vercel-50.1.2/lib/node_modules/vercel/node_modules/esbuild/install.js:277
npm error         throw new Error(`Failed to install package &quot;${pkg}&quot;`);
npm error               ^
npm error
npm error Error: Failed to install package &quot;@esbuild/linux-x64&quot;
npm error     at checkAndPreparePackage (/nix/store/vzm5x7wv3szmlvgp91mcqchqczj1fbm2-vercel-50.1.2/lib/node_modules/vercel/node_modules/esbuild/install.js:277:15)
npm error     at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
npm error
npm error Node.js v22.21.1
\npm error A complete log of this run can be found in: /build/.npm/_logs/2025-12-18T16_42_22_749Z-debug-0.log
\</pre>

nodePackages_latest.vercel
<pre>npm error
npm error [esbuild] Trying to install package &quot;@esbuild/linux-x64&quot; using npm
npm error [esbuild] Failed to install package &quot;@esbuild/linux-x64&quot; using npm: Command failed: npm install --loglevel=error --prefer-offline --no-audit --progress=false @esbuild/linux-x64@0.23.1
npm error npm error code ENOTCACHED
npm error npm error request to https://registry.npmjs.org/@esbuild%2flinux-x64 failed: cache mode is &#x27;only-if-cached&#x27; but no cached response is available.
npm error npm error A complete log of this run can be found in: /build/.npm/_logs/2025-12-18T16_42_52_030Z-debug-0.log
npm error
npm error [esbuild] Trying to download &quot;https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-0.23.1.tgz&quot;
npm error [esbuild] Failed to download &quot;https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-0.23.1.tgz&quot;: getaddrinfo EAI_AGAIN registry.npmjs.org
npm error /nix/store/iybznp6lzdp7b2mf2jmq6ywqmjx4wnvc-vercel-50.1.2/lib/node_modules/vercel/node_modules/tsx/node_modules/esbuild/install.js:274
npm error         throw new Error(`Failed to install package &quot;${pkg}&quot;`);
npm error               ^
npm error
npm error Error: Failed to install package &quot;@esbuild/linux-x64&quot;
npm error     at checkAndPreparePackage (/nix/store/iybznp6lzdp7b2mf2jmq6ywqmjx4wnvc-vercel-50.1.2/lib/node_modules/vercel/node_modules/tsx/node_modules/esbuild/install.js:274:15)
npm error     at process.processTicksAndRejections (node:internal/process/task_queues:103:5)
npm error
npm error Node.js v25.2.1
-npm error A complete log of this run can be found in: /build/.npm/_logs/2025-12-18T16_42_50_567Z-debug-0.log
-</pre>
