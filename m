From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] models-dev: 0-unstable-2026-01-24 -> 0-unstable-2026-01-30
Date: Fri, 30 Jan 2026 15:41:01 +0000
Message-ID: <485371.c3824372161@nixpkgs.nixlore.dev>
In-Reply-To: <485371@nixpkgs.nixlore.dev>
References: <485371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485371#issuecomment-3824372161
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485371`
Commit: [`a5925192ae7318330e7b5ee242b50af5d8894f75`](https://github.com/NixOS/nixpkgs/commit/a5925192ae7318330e7b5ee242b50af5d8894f75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5925192ae7318330e7b5ee242b50af5d8894f75..pull/485371/head))
Merge: [`cfe9c94f87bdc7e37b59e28d30f6d82a437c6aa0`](https://github.com/NixOS/nixpkgs/commit/cfe9c94f87bdc7e37b59e28d30f6d82a437c6aa0)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/21521163139

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- models-dev
- opencode

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- models-dev
- opencode

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- opencode

  :white_check_mark: 1 package built:

- models-dev

---

Error logs: `x86_64-darwin`

opencode
<pre>   syscall: &quot;spawnSync sysctl&quot;,
 spawnargs: [ &quot;-inq&quot;, &quot;sysctl.proc_translated&quot; ],
    signal: null,
    status: undefined,
    output: [
  null, null, null
],
       pid: undefined,
     error: [Circular],
    stdout: null,
    stderr: null,
      code: &quot;ENOENT&quot;

      at spawnSync (node:child_process:226:22)
      at execFileSync (node:child_process:264:54)
      at systemArchitectureSync (../../node_modules/.bun/system-architecture@0.1.0/node_modules/system-architecture/index.js:39:31)
      at is64bitSync (../../node_modules/.bun/is64bit@2.0.0/node_modules/is64bit/index.js:15:31)
      at ../../node_modules/.bun/clipboardy@4.0.0/node_modules/clipboardy/lib/windows.js:8:22

Bun v1.3.8 (macOS x64)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- models-dev
- opencode
