From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: 1.6.0 -> 1.6.1; fix use_system_vencord.patch
Date: Fri, 31 Oct 2025 15:54:05 +0000
Message-ID: <457209.c3473732966@nixpkgs.nixlore.dev>
In-Reply-To: <457209@nixpkgs.nixlore.dev>
References: <457209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457209#issuecomment-3473732966
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457209`
Commit: `fcc20fbb35d60546496f93f6b836bca334b8af31`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vesktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vesktop

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- vesktop

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- vesktop

---

Error logs: `x86_64-linux`

vesktop
<pre>github.com/evanw/esbuild/internal/bundler.(*scanner).maybeParseFile.gowrap1()
	github.com/evanw/esbuild/internal/bundler/bundler.go:1620 +0x2fa fp=0xc000461fe0 sp=0xc000461608 pc=0x84d31a
runtime.goexit({})
	runtime/asm_amd64.s:1700 +0x1 fp=0xc000461fe8 sp=0xc000461fe0 pc=0x475b21
created by github.com/evanw/esbuild/internal/bundler.(*scanner).maybeParseFile in goroutine 15
	github.com/evanw/esbuild/internal/bundler/bundler.go:1620 +0xdae
/build/source/node_modules/esbuild/lib/main.js:974
                  reject(new Error(error2));
                         ^

Error: The service was stopped
    at /build/source/node_modules/esbuild/lib/main.js:974:26
    at responseCallbacks.<computed> (/build/source/node_modules/esbuild/lib/main.js:603:9)
    at Socket.afterClose (/build/source/node_modules/esbuild/lib/main.js:594:28)
    at Socket.emit (node:events:531:35)
    at endReadableNT (node:internal/streams/readable:1698:12)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)

Node.js v22.20.0
 ELIFECYCLE  Command failed with exit code 1.</pre>
