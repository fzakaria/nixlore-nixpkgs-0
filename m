From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] vesktop: 1.5.7 -> 1.5.8
Date: Wed, 16 Jul 2025 23:45:22 +0000
Message-ID: <425940.c3081812926@nixpkgs.nixlore.dev>
In-Reply-To: <425940@nixpkgs.nixlore.dev>
References: <425940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425940#issuecomment-3081812926
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with sandboxing only. From https://github.com/NixOS/nixpkgs/pull/425067#issuecomment-3070385237 I believe this is pre-existing.

## `nixpkgs-review` result for [#425940](https://github.com/NixOS/nixpkgs/pull/425940)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425940 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16331447917

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vesktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vesktop

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vesktop

---

Error logs: `x86_64-darwin`

vesktop
<pre>      const error = new UVExceptionWithHostPort(rval, 'listen', address, port);
                    ^

Error: listen EPERM: operation not permitted /nix/build/nix-build-vesktop-1.5.8.drv-0/tsx-351/6908.pipe
    at Server.setupListenHandle [as _listen2] (node:net:1917:21)
    at listenInCluster (node:net:1996:12)
    at Server.listen (node:net:2118:5)
    at file:///nix/build/nix-build-vesktop-1.5.8.drv-0/source/node_modules/tsx/dist/cli.mjs:53:31537
    at new Promise (<anonymous>)
    at createIpcServer (file:///nix/build/nix-build-vesktop-1.5.8.drv-0/source/node_modules/tsx/dist/cli.mjs:53:31515)
    at async file:///nix/build/nix-build-vesktop-1.5.8.drv-0/source/node_modules/tsx/dist/cli.mjs:55:459 {
  code: 'EPERM',
  errno: -1,
  syscall: 'listen',
  address: '/nix/build/nix-build-vesktop-1.5.8.drv-0/tsx-351/6908.pipe',
  port: -1
}

Node.js v22.16.0
 ELIFECYCLE  Command failed with exit code 1.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vesktop

---

Error logs: `aarch64-darwin`

vesktop
<pre>      const error = new UVExceptionWithHostPort(rval, 'listen', address, port);
                    ^

Error: listen EPERM: operation not permitted /nix/build/nix-build-vesktop-1.5.8.drv-0/tsx-351/6234.pipe
    at Server.setupListenHandle [as _listen2] (node:net:1917:21)
    at listenInCluster (node:net:1996:12)
    at Server.listen (node:net:2118:5)
    at file:///nix/build/nix-build-vesktop-1.5.8.drv-0/source/node_modules/tsx/dist/cli.mjs:53:31537
    at new Promise (<anonymous>)
    at createIpcServer (file:///nix/build/nix-build-vesktop-1.5.8.drv-0/source/node_modules/tsx/dist/cli.mjs:53:31515)
    at async file:///nix/build/nix-build-vesktop-1.5.8.drv-0/source/node_modules/tsx/dist/cli.mjs:55:459 {
  code: 'EPERM',
  errno: -1,
  syscall: 'listen',
  address: '/nix/build/nix-build-vesktop-1.5.8.drv-0/tsx-351/6234.pipe',
  port: -1
}

Node.js v22.16.0
 ELIFECYCLE  Command failed with exit code 1.</pre>

## `nixpkgs-review` result for [#425940](https://github.com/NixOS/nixpkgs/pull/425940)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425940 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16331744872

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vesktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vesktop

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- vesktop

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- vesktop
