From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 14.1.0 -> 14.2.6
Date: Tue, 05 Aug 2025 01:05:35 +0000
Message-ID: <428707.c3152928039@nixpkgs.nixlore.dev>
In-Reply-To: <428707@nixpkgs.nixlore.dev>
References: <428707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428707#issuecomment-3152928039
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the upstream package-lock.json file is missing some entries on each system except for x86_64 Linux. This issue needs to be fixed upstream or a custom package-lock.json should be included in nixpkgs.
I will make an issue upstream when I get the time.

## `nixpkgs-review` result for [#428707](https://github.com/NixOS/nixpkgs/pull/428707)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428707`

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/16734896405

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`

  :x: 1 package failed to build:

- super-productivity

---

Error logs: `aarch64-linux`

super-productivity
<pre>npm error this. If that fails, you need to remove the "--no-optional" flag to use esbuild.
npm error
npm error [esbuild] Trying to install package "@esbuild/linux-arm64" using npm
npm error [esbuild] Failed to install package "@esbuild/linux-arm64" using npm: Command failed: npm install --loglevel=error --prefer-offline --no-audit --progress=false @esbuild/linux-arm64@0.25.4
npm error npm error code ENOTCACHED
npm error npm error request to https://registry.npmjs.org/@esbuild%2flinux-arm64 failed: cache mode is 'only-if-cached' but no cached response is available.
npm error npm error A complete log of this run can be found in: /build/cache/_logs/2025-08-04T21_49_56_055Z-debug-0.log
npm error
npm error [esbuild] Trying to download "https://registry.npmjs.org/@esbuild/linux-arm64/-/linux-arm64-0.25.4.tgz"
npm error [esbuild] Failed to download "https://registry.npmjs.org/@esbuild/linux-arm64/-/linux-arm64-0.25.4.tgz": getaddrinfo EAI_AGAIN registry.npmjs.org
npm error /build/source/node_modules/esbuild/install.js:275
npm error         throw new Error(`Failed to install package "${pkg}"`);
npm error               ^
npm error
npm error Error: Failed to install package "@esbuild/linux-arm64"
npm error     at checkAndPreparePackage (/build/source/node_modules/esbuild/install.js:275:15)
npm error     at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
npm error
npm error Node.js v22.17.0
npm error A complete log of this run can be found in: /build/cache/_logs/2025-08-04T21_49_52_664Z-debug-0.log</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- super-productivity

---

Error logs: `x86_64-darwin`

super-productivity
<pre>npm error this. If that fails, you need to remove the "--no-optional" flag to use esbuild.
npm error
npm error [esbuild] Trying to install package "@esbuild/darwin-x64" using npm
npm error [esbuild] Failed to install package "@esbuild/darwin-x64" using npm: Command failed: npm install --loglevel=error --prefer-offline --no-audit --progress=false @esbuild/darwin-x64@0.25.4
npm error npm error code ENOTCACHED
npm error npm error request to https://registry.npmjs.org/@esbuild%2fdarwin-x64 failed: cache mode is 'only-if-cached' but no cached response is available.
npm error npm error A complete log of this run can be found in: /nix/build/nix-build-super-productivity-14.2.6.drv-4215-732703139/cache/_logs/2025-08-04T21_52_20_766Z-debug-0.log
npm error
npm error [esbuild] Trying to download "https://registry.npmjs.org/@esbuild/darwin-x64/-/darwin-x64-0.25.4.tgz"
npm error [esbuild] Failed to download "https://registry.npmjs.org/@esbuild/darwin-x64/-/darwin-x64-0.25.4.tgz": getaddrinfo ENOTFOUND registry.npmjs.org
npm error /nix/build/nix-build-super-productivity-14.2.6.drv-4215-732703139/source/node_modules/esbuild/install.js:275
npm error         throw new Error(`Failed to install package "${pkg}"`);
npm error               ^
npm error
npm error Error: Failed to install package "@esbuild/darwin-x64"
npm error     at checkAndPreparePackage (/nix/build/nix-build-super-productivity-14.2.6.drv-4215-732703139/source/node_modules/esbuild/install.js:275:15)
npm error     at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
npm error
npm error Node.js v22.17.0
npm error A complete log of this run can be found in: /nix/build/nix-build-super-productivity-14.2.6.drv-4215-732703139/cache/_logs/2025-08-04T21_51_57_894Z-debug-0.log</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- super-productivity

---

Error logs: `aarch64-darwin`

super-productivity
<pre>npm error this. If that fails, you need to remove the "--no-optional" flag to use esbuild.
npm error
npm error [esbuild] Trying to install package "@esbuild/darwin-arm64" using npm
npm error [esbuild] Failed to install package "@esbuild/darwin-arm64" using npm: Command failed: npm install --loglevel=error --prefer-offline --no-audit --progress=false @esbuild/darwin-arm64@0.25.4
npm error npm error code ENOTCACHED
npm error npm error request to https://registry.npmjs.org/@esbuild%2fdarwin-arm64 failed: cache mode is 'only-if-cached' but no cached response is available.
npm error npm error A complete log of this run can be found in: /nix/build/nix-build-super-productivity-14.2.6.drv-3797-2355147594/cache/_logs/2025-08-04T21_50_17_370Z-debug-0.log
npm error
npm error [esbuild] Trying to download "https://registry.npmjs.org/@esbuild/darwin-arm64/-/darwin-arm64-0.25.4.tgz"
npm error [esbuild] Failed to download "https://registry.npmjs.org/@esbuild/darwin-arm64/-/darwin-arm64-0.25.4.tgz": getaddrinfo ENOTFOUND registry.npmjs.org
npm error /nix/build/nix-build-super-productivity-14.2.6.drv-3797-2355147594/source/node_modules/esbuild/install.js:275
npm error         throw new Error(`Failed to install package "${pkg}"`);
npm error               ^
npm error
npm error Error: Failed to install package "@esbuild/darwin-arm64"
npm error     at checkAndPreparePackage (/nix/build/nix-build-super-productivity-14.2.6.drv-3797-2355147594/source/node_modules/esbuild/install.js:275:15)
npm error     at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
npm error
npm error Node.js v22.17.0
npm error A complete log of this run can be found in: /nix/build/nix-build-super-productivity-14.2.6.drv-3797-2355147594/cache/_logs/2025-08-04T21_50_14_150Z-debug-0.log</pre>
