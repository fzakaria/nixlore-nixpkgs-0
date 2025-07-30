From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: update pnpm.fetchDeps hash
Date: Wed, 30 Jul 2025 16:29:53 +0000
Message-ID: <426407.c3137048472@nixpkgs.nixlore.dev>
In-Reply-To: <426407@nixpkgs.nixlore.dev>
References: <426407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426407#issuecomment-3137048472
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426407`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16628097129

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- renovate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- renovate

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- renovate

---

Error logs: `x86_64-darwin`

renovate
<pre>
Error: listen EPERM: operation not permitted /nix/build/nix-build-renovate-41.21.3.drv-3770-2242955635/tsx-351/13671.pipe
    at Server.setupListenHandle [as _listen2] (node:net:1918:21)
    at listenInCluster (node:net:1997:12)
    at Server.listen (node:net:2119:5)
    at file:///nix/build/nix-build-renovate-41.21.3.drv-3770-2242955635/source/node_modules/.pnpm/tsx@4.20.3/node_modules/tsx/dist/cli.mjs:53:31537
    at new Promise (<anonymous>)
    at createIpcServer (file:///nix/build/nix-build-renovate-41.21.3.drv-3770-2242955635/source/node_modules/.pnpm/tsx@4.20.3/node_modules/tsx/dist/cli.mjs:53:31515)
    at async file:///nix/build/nix-build-renovate-41.21.3.drv-3770-2242955635/source/node_modules/.pnpm/tsx@4.20.3/node_modules/tsx/dist/cli.mjs:55:459 {
  code: 'EPERM',
  errno: -1,
  syscall: 'listen',
  address: '/nix/build/nix-build-renovate-41.21.3.drv-3770-2242955635/tsx-351/13671.pipe',
  port: -1
}

Node.js v22.17.0
 ELIFECYCLE  Command failed with exit code 1.
ERROR: "create-json-schema" exited with 1.
 ELIFECYCLE  Command failed with exit code 1.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- renovate

---

Error logs: `aarch64-darwin`

renovate
<pre>
Error: listen EPERM: operation not permitted /nix/build/nix-build-renovate-41.21.3.drv-3368-389925053/tsx-351/12898.pipe
    at Server.setupListenHandle [as _listen2] (node:net:1918:21)
    at listenInCluster (node:net:1997:12)
    at Server.listen (node:net:2119:5)
    at file:///nix/build/nix-build-renovate-41.21.3.drv-3368-389925053/source/node_modules/.pnpm/tsx@4.20.3/node_modules/tsx/dist/cli.mjs:53:31537
    at new Promise (<anonymous>)
    at createIpcServer (file:///nix/build/nix-build-renovate-41.21.3.drv-3368-389925053/source/node_modules/.pnpm/tsx@4.20.3/node_modules/tsx/dist/cli.mjs:53:31515)
    at async file:///nix/build/nix-build-renovate-41.21.3.drv-3368-389925053/source/node_modules/.pnpm/tsx@4.20.3/node_modules/tsx/dist/cli.mjs:55:459 {
  code: 'EPERM',
  errno: -1,
  syscall: 'listen',
  address: '/nix/build/nix-build-renovate-41.21.3.drv-3368-389925053/tsx-351/12898.pipe',
  port: -1
}

Node.js v22.17.0
 ELIFECYCLE  Command failed with exit code 1.
ERROR: "create-json-schema" exited with 1.
 ELIFECYCLE  Command failed with exit code 1.</pre>
