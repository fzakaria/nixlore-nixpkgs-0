From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: facilitate using mainProgram on darwin
Date: Tue, 17 Feb 2026 19:50:30 +0000
Message-ID: <491451.c3916765732@nixpkgs.nixlore.dev>
In-Reply-To: <491451@nixpkgs.nixlore.dev>
References: <491451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491451#issuecomment-3916765732
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491451`
Commit: [`841d66f01507343f1eeb963032419053491206ca`](https://github.com/NixOS/nixpkgs/commit/841d66f01507343f1eeb963032419053491206ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/841d66f01507343f1eeb963032419053491206ca..pull/491451/head))
Merge: [`98d5208eb3b31d1afd40d75d09ac207fb4deddd3`](https://github.com/NixOS/nixpkgs/commit/98d5208eb3b31d1afd40d75d09ac207fb4deddd3)

Logs: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/22112967672

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zotero

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zotero

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zotero

---

Error logs: `x86_64-darwin`

zotero
<pre> 5: 0x1024b7a12 node::AsyncWrap::MakeCallback(v8::Local&lt;v8::Function&gt;, int, v8::Local&lt;v8::Value&gt;*) [/nix/store/2jw64xbn385nrg0dkinyxy1dk57zib21-nodejs-22.22.0/bin/node]
 6: 0x10259ffb1 node::fs::FSReqCallback::Resolve(v8::Local&lt;v8::Value&gt;) [/nix/store/2jw64xbn385nrg0dkinyxy1dk57zib21-nodejs-22.22.0/bin/node]
 7: 0x1025a0bf5 node::fs::AfterNoArgs(uv_fs_s*) [/nix/store/2jw64xbn385nrg0dkinyxy1dk57zib21-nodejs-22.22.0/bin/node]
 8: 0x102590828 node::MakeLibuvRequestCallback&lt;uv_fs_s, void (*)(uv_fs_s*)&gt;::Wrapper(uv_fs_s*) [/nix/store/2jw64xbn385nrg0dkinyxy1dk57zib21-nodejs-22.22.0/bin/node]
 9: 0x111eb1e06 uv__work_done [/nix/store/skqsq6j0p1018b2lna4aam6xlvpi1bxl-libuv-1.51.0/lib/libuv.1.dylib]
10: 0x111eb6aae uv__async_io [/nix/store/skqsq6j0p1018b2lna4aam6xlvpi1bxl-libuv-1.51.0/lib/libuv.1.dylib]
11: 0x111eccdd1 uv__io_poll [/nix/store/skqsq6j0p1018b2lna4aam6xlvpi1bxl-libuv-1.51.0/lib/libuv.1.dylib]
12: 0x111eb7150 uv_run [/nix/store/skqsq6j0p1018b2lna4aam6xlvpi1bxl-libuv-1.51.0/lib/libuv.1.dylib]
13: 0x1024a4043 node::SpinEventLoopInternal(node::Environment*) [/nix/store/2jw64xbn385nrg0dkinyxy1dk57zib21-nodejs-22.22.0/bin/node]
14: 0x1025eec53 node::NodeMainInstance::Run() [/nix/store/2jw64xbn385nrg0dkinyxy1dk57zib21-nodejs-22.22.0/bin/node]
15: 0x10254eeae node::Start(int, char**) [/nix/store/2jw64xbn385nrg0dkinyxy1dk57zib21-nodejs-22.22.0/bin/node]
16: 0x205dc5530

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zotero
