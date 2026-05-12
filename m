From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-agent-acp: 0.32.0 -> 0.33.1
Date: Tue, 12 May 2026 21:58:06 +0000
Message-ID: <519535.c4435154483@nixpkgs.nixlore.dev>
In-Reply-To: <519535@nixpkgs.nixlore.dev>
References: <519535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519535#issuecomment-4435154483
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519535`
Commit: [`1a3c982b49783fd58cacff40fe206f39e6a16197`](https://github.com/NixOS/nixpkgs/commit/1a3c982b49783fd58cacff40fe206f39e6a16197) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a3c982b49783fd58cacff40fe206f39e6a16197..pull/519535/head))
Merge: [`ae007757f7706cfcceb63414aa08a873752dfa63`](https://github.com/NixOS/nixpkgs/commit/ae007757f7706cfcceb63414aa08a873752dfa63)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/25761361376

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- claude-agent-acp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- claude-agent-acp

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- claude-agent-acp

---

Error logs: `x86_64-darwin`

claude-agent-acp
<pre> 6: 0x1030e374a node::fs::FSReqCallback::Resolve(v8::Local&lt;v8::Value&gt;) [/nix/store/55x8mcn0lk46f0hmgyf4gqg0wv0w1jdz-nodejs-slim-24.14.1/bin/node]
 7: 0x1030e4395 node::fs::AfterNoArgs(uv_fs_s*) [/nix/store/55x8mcn0lk46f0hmgyf4gqg0wv0w1jdz-nodejs-slim-24.14.1/bin/node]
 8: 0x1030d3a38 node::MakeLibuvRequestCallback&lt;uv_fs_s, void (*)(uv_fs_s*)&gt;::Wrapper(uv_fs_s*) [/nix/store/55x8mcn0lk46f0hmgyf4gqg0wv0w1jdz-nodejs-slim-24.14.1/bin/node]
 9: 0x11358aba6 uv__work_done [/nix/store/x8b2p95ccrkj7k4xz5i5y7q79z7bjj32-libuv-1.52.1/lib/libuv.1.dylib]
10: 0x11358f50e uv__async_io [/nix/store/x8b2p95ccrkj7k4xz5i5y7q79z7bjj32-libuv-1.52.1/lib/libuv.1.dylib]
11: 0x1135a5e94 uv__io_poll [/nix/store/x8b2p95ccrkj7k4xz5i5y7q79z7bjj32-libuv-1.52.1/lib/libuv.1.dylib]
12: 0x11358ff40 uv_run [/nix/store/x8b2p95ccrkj7k4xz5i5y7q79z7bjj32-libuv-1.52.1/lib/libuv.1.dylib]
13: 0x102fc4f75 node::SpinEventLoopInternal(node::Environment*) [/nix/store/55x8mcn0lk46f0hmgyf4gqg0wv0w1jdz-nodejs-slim-24.14.1/bin/node]
14: 0x10314046e node::NodeMainInstance::Run() [/nix/store/55x8mcn0lk46f0hmgyf4gqg0wv0w1jdz-nodejs-slim-24.14.1/bin/node]
15: 0x10308d40e node::Start(int, char**) [/nix/store/55x8mcn0lk46f0hmgyf4gqg0wv0w1jdz-nodejs-slim-24.14.1/bin/node]
16: 0x2071b1530

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- claude-agent-acp
