From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.23.4 -> 0.25.0
Date: Thu, 24 Sep 2026 11:31:27 +0000
Message-ID: <566371.c5813217399@nixpkgs.nixlore.dev>
In-Reply-To: <566371@nixpkgs.nixlore.dev>
References: <566371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566371#issuecomment-5813217399
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566371 --package qwen-code`
Commit: `637d5affdd58d437d7a4f4be71e974870ae063da`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- qwen-code

---

qwen-code
<pre>              ^

Error: Command failed: pnpm -r --filter &quot;{./packages/cli}...&quot; --filter @qwen-code/node-repl-mcp --filter @qwen-code/channel-plugin-example run build
    at genericNodeError (node:internal/errors:986:15)
    at wrappedFn (node:internal/errors:540:14)
    at checkExecSyncError (node:child_process:942:11)
    at execSync (node:child_process:1014:15)
    at file:///build/source/scripts/build.js:45:1
    at ModuleJob.run (node:internal/modules/esm/module_job:561:25)
    at async node:internal/modules/esm/loader:647:26
    at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:101:5) {
  status: 1,
  signal: null,
  output: [ null, null, null ],
  pid: 1676,
  stdout: null,
  stderr: null
}

Node.js v24.20.0</pre>
