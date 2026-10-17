From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] models-dev: 0.0.5-unstable-2026-10-02 -> 0.0.5-unstable-2026-10-17
Date: Sat, 17 Oct 2026 05:22:07 +0000
Message-ID: <575051.c6230124396@nixpkgs.nixlore.dev>
In-Reply-To: <575051@nixpkgs.nixlore.dev>
References: <575051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575051#issuecomment-6230124396
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575051`
Commit: `5be09c69f64166ce262802fddeff89b3be8b713f`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- opencode
- opencode-desktop

  :white_check_mark: 1 package built:

- models-dev

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- models-dev
- opencode
- opencode-desktop

---

opencode
<pre> 8: 0xaaaaab6a4ea4  [/nix/store/6vlx51wp6rjcsb1gcx54hfb7ndf3k2h8-nodejs-24.21.0/bin/node]
 9: 0xaaaaac2ce160  [/nix/store/6vlx51wp6rjcsb1gcx54hfb7ndf3k2h8-nodejs-24.21.0/bin/node]
error: script &quot;build&quot; was terminated by signal SIGABRT (Abort)
25 |
26 | const createEmbeddedWebUIBundle = async () =&gt; {
27 |   console.log(`Building Web UI to embed in the binary`)
28 |   const appDir = path.join(import.meta.dirname, &quot;../../app&quot;)
29 |   const dist = path.join(appDir, &quot;dist&quot;)
30 |   await $`OPENCODE_CHANNEL=${Script.channel} bun run --cwd ${appDir} build`
                    ^
ShellError: Failed with exit code 134
 exitCode: 134,
   stdout: &quot;vite v7.1.4 building for production...\ntransforming...\n✓ 2559 modules transformed.\nrendering chunks...\n&quot;,
   stderr: &quot;$ vite build\n[plugin vite:reporter] \n(!) /build/source/packages/ui/src/theme/themes/oc-2.json is dynamically imported by /build/source/packages/ui/src/theme/context.tsx but also statically imported by /build/source/packages/ui/src/theme/context.tsx, /build/source/packages/ui/src/theme/default-themes.ts, dynamic import will not move module into another chunk.\n\n[plugin vite:reporter] \n(!) /build/source/packages/app/src/components/dialog-select-model.tsx is dynamically imported by /build/source/packages/app/src/pages/session/use-composer-commands.tsx but also statically imported by /build/source/packages/app/src/components/prompt-input-v2.tsx, /build/source/packages/app/src/components/prompt-input.tsx, dynamic import will not move module into another chunk.\n\n[plugin vite:reporter] \n(!) /build/source/packages/app/src/components/dialog-select-server.tsx is dynamically imported by /build/source/packages/app/src/components/status-popover-body.tsx, /build/source/packages/app/src/components/status-popover-body.tsx, /build/source/packages/app/src/pages/layout.tsx but also statically imported by /build/source/packages/app/src/components/settings-servers.tsx, /build/source/packages/app/src/components/settings-v2/dialog-server-v2.tsx, /build/source/packages/app/src/components/settings-v2/servers.tsx, /build/source/packages/app/src/pages/home/home-projects-controller.tsx, /build/source/packages/app/src/pages/home/legacy-home.tsx, dynamic import will not move module into another chunk.\n\n\n&lt;--- Last few GCs ---&gt;\n\n[1472:0xaaaaae5e0000]    28180 ms: Mark-Compact (reduce) 1454.1 (1475.9) -&gt; 1453.9 (1470.1) MB, pooled: 0 MB, 673.89 / 0.00 ms  (+ 1.7 ms in 9 steps since start of marking, biggest step 1.4 ms, walltime since start of marking 680 ms) (average mu = 0.267, [1472:0xaaaaae5e0000]    29160 ms: Mark-Compact 1459.3 (1474.4) -&gt; 1459.0 (1478.1) MB, pooled: 0 MB, 977.12 / 0.00 ms  (average mu = 0.131, current mu = 0.003) allocation failure; scavenge might not succeed\n\nFATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory\n----- Native stack trace -----\n\n 1: 0xaaaaab01d6e0  [/nix/store/6vlx51wp6rjcsb1gcx54hfb7ndf3k2h8-nodejs-24.21.0/bin/node]\n 2: 0xaaaaaae070a8 node::OOMErrorHandler(char const*, v8::OOMDetails const&amp;) [/nix/store/6vlx51wp6rjcsb1gcx54hfb7ndf3k2h8-nodejs-24.21.0/bin/node]\n 3: 0xaaaaab36bea0  [/nix/store/6vlx51wp6rjcsb1gcx54hfb7ndf3k2h8-nodejs-24.21.0/bin/node]\n 4: 0xaaaaab6892bc  [/nix/store/6vlx51wp6rjcsb1gcx54hfb7ndf3k2h8-nodejs-24.21.0/bin/node]\n 5: 0xaaaaab6893e8  [/nix/store/6vlx51wp6rjcsb1gcx54hfb7ndf3k2h8-nodejs-24.21.0/bin/node]\n 6: 0xaaaaab68953c  [/nix/store/6vlx51wp6rjcsb1gcx54hfb7ndf3k2h8-nodejs-24.21.0/bin/node]\n 7: 0xaaaaab6a0890  [/nix/store/6vlx51wp6rjcsb1gcx54hfb7ndf3k2h8-nodejs-24.21.0/bin/node]\n 8: 0xaaaaab6a4ea4  [/nix/store/6vlx51wp6rjcsb1gcx54hfb7ndf3k2h8-nodejs-24.21.0/bin/node]\n 9: 0xaaaaac2ce160  [/nix/store/6vlx51wp6rjcsb1gcx54hfb7ndf3k2h8-nodejs-24.21.0/bin/node]\nerror: script \&quot;build\&quot; was terminated by signal SIGABRT (Abort)\n&quot;,

      at ShellPromise (unknown:75:16)
      at BunShell2 (unknown:191:36)
      at /build/source/packages/opencode/script/build.ts:30:9

Bun v1.4.2 (Linux arm64)</pre>
