From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 15.2.2 -> 16.2.1
Date: Mon, 03 Nov 2025 23:20:00 +0000
Message-ID: <453079.c3482991232@nixpkgs.nixlore.dev>
In-Reply-To: <453079@nixpkgs.nixlore.dev>
References: <453079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453079#issuecomment-3482991232
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453079`
Commit: [`17d9aaa212c53307df1eb1280b152d7ae7e3c4ae`](https://github.com/NixOS/nixpkgs/commit/17d9aaa212c53307df1eb1280b152d7ae7e3c4ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17d9aaa212c53307df1eb1280b152d7ae7e3c4ae..pull/453079/head))
Merge: [`e033d46010c7c50aeaebcbdfe870c4d5f80556c4`](https://github.com/NixOS/nixpkgs/commit/e033d46010c7c50aeaebcbdfe870c4d5f80556c4)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/19050116344

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- super-productivity

---

Error logs: `x86_64-darwin`

super-productivity
<pre> 5: 0x10475c682 node::AsyncWrap::MakeCallback(v8::Local&lt;v8::Function&gt;, int, v8::Local&lt;v8::Value&gt;*) [/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node]
 6: 0x104861b01 node::fs::FSReqCallback::Resolve(v8::Local&lt;v8::Value&gt;) [/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node]
 7: 0x104862d5c node::fs::AfterInteger(uv_fs_s*) [/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node]
 8: 0x1048523e8 node::MakeLibuvRequestCallback&lt;uv_fs_s, void (*)(uv_fs_s*)&gt;::Wrapper(uv_fs_s*) [/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node]
 9: 0x114524506 uv__work_done [/nix/store/llpyybazy911k1y59s3v4lq3m3x5ql12-libuv-1.51.0/lib/libuv.1.dylib]
10: 0x1145291ae uv__async_io [/nix/store/llpyybazy911k1y59s3v4lq3m3x5ql12-libuv-1.51.0/lib/libuv.1.dylib]
11: 0x11453f4d1 uv__io_poll [/nix/store/llpyybazy911k1y59s3v4lq3m3x5ql12-libuv-1.51.0/lib/libuv.1.dylib]
12: 0x114529850 uv_run [/nix/store/llpyybazy911k1y59s3v4lq3m3x5ql12-libuv-1.51.0/lib/libuv.1.dylib]
13: 0x104747ec3 node::SpinEventLoopInternal(node::Environment*) [/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node]
14: 0x1048b5453 node::NodeMainInstance::Run() [/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node]
15: 0x10480cc52 node::Start(int, char**) [/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node]
16: 0x208471530

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- super-productivity

---

Error logs: `aarch64-darwin`

super-productivity
<pre>
&gt; superProductivity@16.2.1 electron:build
&gt; tsc -p electron/tsconfig.electron.json

  • electron-builder  version=26.1.0 os=24.6.0
  • artifacts will be published if draft release exists  reason=CI detected
  • loaded configuration  file=/nix/build/nix-2639-1430486646/source/electron-builder.yaml
  • writing effective config  file=.tmp/app-builds/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=38.4.0 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=38.4.0 appOutDir=.tmp/app-builds/mac-arm64
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/build/nix-2639-1430486646/source/electron-dist/Electron.app destination=/nix/build/nix-2639-1430486646/source/.tmp/app-builds/mac-arm64/Electron.app
  • falling back to ad-hoc signature for macOS application code signing
  • signing         file=.tmp/app-builds/mac-arm64/Super Productivity.app platform=darwin type=distribution identityName=- identityHash=none provisioningProfile=embedded.provisionprofile
  ⨯ spawn security ENOENT  failedTask=build stackTrace=Error: spawn security ENOENT
    at Process.ChildProcess._handle.onexit (node:internal/child_process:285:19)
    at onErrorNT (node:internal/child_process:483:16)
    at processTicksAndRejections (node:internal/process/task_queues:90:21)</pre>
