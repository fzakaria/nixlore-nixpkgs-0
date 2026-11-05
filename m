From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyrate-limiter: 4.5.0 -> 4.5.1
Date: Thu, 05 Nov 2026 03:18:16 +0000
Message-ID: <579485.c6648736953@nixpkgs.nixlore.dev>
In-Reply-To: <579485@nixpkgs.nixlore.dev>
References: <579485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579485#issuecomment-6648736953
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579485`
Commit: `fad75a5f634ca753a06f62fc280f93832af66f0b`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- aurral
- conkeyscan
- lutris
- lutris-free

  ✅ 36 packages built:

- beets
- beets-minimal
- cgt-calc
- faraday-agent-dispatcher
- lutris-unwrapped
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python313Packages.home-assistant-datasets
- python313Packages.moddb
- python313Packages.psnawp
- python313Packages.pyrate-limiter
- python313Packages.python-roborock
- python313Packages.requests-ratelimiter
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.home-assistant-datasets
- python314Packages.moddb
- python314Packages.psnawp
- python314Packages.pyrate-limiter
- python314Packages.python-roborock
- python314Packages.requests-ratelimiter
- redlist
- sbomnix
- supergee
- tests.home-assistant-components.playstation_network
- tests.home-assistant-components.roborock

---

aurral
<pre> ❯ .tests/honker/metadata-process-isolation.test.ts:22:1
     20| afterAll(() =&gt; cleanupIsolatedState(paths));
     21|
     22| test(
       | ^
     23|   &quot;an isolated metadata request does not delay unrelated system tasks&quot;,
     24|   { timeout: 10000 },
 ❯ VitestModuleRunner.directRequest node_modules/.pnpm/@voidzero-dev+vite-plus-core@1.3.0_@types+node@26.6.5_terser@5.48.0_typescript@7.0.2_yaml@2.9.1/node_modules/@voidzero-dev/vite-plus-core/dist/vite/node/module-runner.js:1277:59
 ❯ VitestModuleRunner.cachedRequest node_modules/.pnpm/@voidzero-dev+vite-plus-core@1.3.0_@types+node@26.6.5_terser@5.48.0_typescript@7.0.2_yaml@2.9.1/node_modules/@voidzero-dev/vite-plus-core/dist/vite/node/module-runner.js:1184:73
 ❯ VitestModuleRunner.import node_modules/.pnpm/@voidzero-dev+vite-plus-core@1.3.0_@types+node@26.6.5_terser@5.48.0_typescript@7.0.2_yaml@2.9.1/node_modules/@voidzero-dev/vite-plus-core/dist/vite/node/module-runner.js:1139:10

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[2/2]⎯

 Test Files  2 failed | 362 passed (364)
      Tests  2 failed | 2590 passed (2592)
   Start at  02:46:16
   Duration  486.76s (tests 41%, import 37%, transform 18%, setup 2%, worker 1%)

[ELIFECYCLE] Test failed. See above for more details.</pre>
