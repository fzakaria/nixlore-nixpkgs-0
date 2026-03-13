From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ghostfolio: 2.246.0 -> 2.249.0
Date: Fri, 13 Mar 2026 13:58:05 +0000
Message-ID: <499228.c4055257308@nixpkgs.nixlore.dev>
In-Reply-To: <499228@nixpkgs.nixlore.dev>
References: <499228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499228#issuecomment-4055257308
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499228`
Commit: [`2a3f8581f5d26f5a5f72922318e0d88e1d24a9cb`](https://github.com/NixOS/nixpkgs/commit/2a3f8581f5d26f5a5f72922318e0d88e1d24a9cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a3f8581f5d26f5a5f72922318e0d88e1d24a9cb..pull/499228/head))
Merge: [`15520b0f446a2ab3835b36abb08d1ef4ef56ab67`](https://github.com/NixOS/nixpkgs/commit/15520b0f446a2ab3835b36abb08d1ef4ef56ab67)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/23053669459

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghostfolio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghostfolio

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ghostfolio

---

Error logs: `x86_64-darwin`

ghostfolio
<pre> 5: 0x104f50302 node::AsyncWrap::MakeCallback(v8::Local&lt;v8::Function&gt;, int, v8::Local&lt;v8::Value&gt;*) [/nix/store/rlhm95aybpg8c97vlghbis38xcqg2wq0-nodejs-22.22.0/bin/node]
 6: 0x1050556a1 node::fs::FSReqCallback::Resolve(v8::Local&lt;v8::Value&gt;) [/nix/store/rlhm95aybpg8c97vlghbis38xcqg2wq0-nodejs-22.22.0/bin/node]
 7: 0x1050568fc node::fs::AfterInteger(uv_fs_s*) [/nix/store/rlhm95aybpg8c97vlghbis38xcqg2wq0-nodejs-22.22.0/bin/node]
 8: 0x105046358 node::MakeLibuvRequestCallback&lt;uv_fs_s, void (*)(uv_fs_s*)&gt;::Wrapper(uv_fs_s*) [/nix/store/rlhm95aybpg8c97vlghbis38xcqg2wq0-nodejs-22.22.0/bin/node]
 9: 0x114d6fe06 uv__work_done [/nix/store/nbs9bqcghaad907k4sslnqk5yg6nii0m-libuv-1.51.0/lib/libuv.1.dylib]
10: 0x114d74aae uv__async_io [/nix/store/nbs9bqcghaad907k4sslnqk5yg6nii0m-libuv-1.51.0/lib/libuv.1.dylib]
11: 0x114d8add1 uv__io_poll [/nix/store/nbs9bqcghaad907k4sslnqk5yg6nii0m-libuv-1.51.0/lib/libuv.1.dylib]
12: 0x114d75150 uv_run [/nix/store/nbs9bqcghaad907k4sslnqk5yg6nii0m-libuv-1.51.0/lib/libuv.1.dylib]
13: 0x104f3c783 node::SpinEventLoopInternal(node::Environment*) [/nix/store/rlhm95aybpg8c97vlghbis38xcqg2wq0-nodejs-22.22.0/bin/node]
14: 0x1050a57a3 node::NodeMainInstance::Run() [/nix/store/rlhm95aybpg8c97vlghbis38xcqg2wq0-nodejs-22.22.0/bin/node]
15: 0x10500482e node::Start(int, char**) [/nix/store/rlhm95aybpg8c97vlghbis38xcqg2wq0-nodejs-22.22.0/bin/node]
16: 0x208adc530

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ghostfolio
