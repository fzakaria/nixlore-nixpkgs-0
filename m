From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbo-unwrapped: 2.8.15 -> 2.9.6
Date: Fri, 10 Apr 2026 19:47:07 +0000
Message-ID: <504238.c4226347192@nixpkgs.nixlore.dev>
In-Reply-To: <504238@nixpkgs.nixlore.dev>
References: <504238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504238#issuecomment-4226347192
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504238`
Commit: [`13470c0d1c7180c65b02975761868f65cb568eab`](https://github.com/NixOS/nixpkgs/commit/13470c0d1c7180c65b02975761868f65cb568eab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13470c0d1c7180c65b02975761868f65cb568eab..pull/504238/head))
Merge: [`a82a8b6de2f8761108b97f2bed531fc02e6d9c9a`](https://github.com/NixOS/nixpkgs/commit/a82a8b6de2f8761108b97f2bed531fc02e6d9c9a)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24256741389

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- perses
- perses.cue
- turbo
- turbo-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- gitbutler
- perses
- perses.cue
- turbo
- turbo-unwrapped

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- perses
- perses.cue

  :white_check_mark: 3 packages built:

- gitbutler
- turbo
- turbo-unwrapped

---

Error logs: `x86_64-darwin`

perses
<pre> 7: 0x1043de13e node::fs::FSReqAfterScope::Reject(uv_fs_s*) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
 8: 0x1043de37e node::fs::AfterNoArgs(uv_fs_s*) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
 9: 0x1043cd9f8 node::MakeLibuvRequestCallback&lt;uv_fs_s, void (*)(uv_fs_s*)&gt;::Wrapper(uv_fs_s*) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
10: 0x114880be6 uv__work_done [/nix/store/1nz8nk09p0wbc81b94clcn34l73g1l07-libuv-1.52.0/lib/libuv.1.dylib]
11: 0x11488554e uv__async_io [/nix/store/1nz8nk09p0wbc81b94clcn34l73g1l07-libuv-1.52.0/lib/libuv.1.dylib]
12: 0x11489bea4 uv__io_poll [/nix/store/1nz8nk09p0wbc81b94clcn34l73g1l07-libuv-1.52.0/lib/libuv.1.dylib]
13: 0x114885f80 uv_run [/nix/store/1nz8nk09p0wbc81b94clcn34l73g1l07-libuv-1.52.0/lib/libuv.1.dylib]
14: 0x1042bef35 node::SpinEventLoopInternal(node::Environment*) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
15: 0x10443a33e node::NodeMainInstance::Run() [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
16: 0x1043873ce node::Start(int, char**) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
17: 0x208162530

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- gitbutler
- perses
- perses.cue
- turbo
- turbo-unwrapped
