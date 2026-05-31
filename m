From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: 1.11.0 -> 1.13.0
Date: Sun, 31 May 2026 14:19:43 +0000
Message-ID: <524393.c4586986461@nixpkgs.nixlore.dev>
In-Reply-To: <524393@nixpkgs.nixlore.dev>
References: <524393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524393#issuecomment-4586986461
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524393`
Commit: [`df62cc2ef12b01e0bf23b4ed310ce27f49677714`](https://github.com/NixOS/nixpkgs/commit/df62cc2ef12b01e0bf23b4ed310ce27f49677714) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df62cc2ef12b01e0bf23b4ed310ce27f49677714..pull/524393/head))
Merge: [`fd2f48a4b1d476631a8b8bf8d4782b5f443af1a7`](https://github.com/NixOS/nixpkgs/commit/fd2f48a4b1d476631a8b8bf8d4782b5f443af1a7)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/26714836679

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- feishin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- feishin

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- feishin

---

feishin
<pre>** OpenCL Error Notification: [CL_DEVICE_NOT_AVAILABLE] : OpenCL Error : Error: build program driver returned (-1) **
** OpenCL Error Notification: OpenCL Warning : clBuildProgram failed: could not build program for 0xffffffff (Apple M1 (Virtual)) (err:-1) **
Native OpenCL program build failed:
** OpenCL Error Notification: [CL_DEVICE_NOT_AVAILABLE] : OpenCL Error : Error: build program driver returned (-1) **
** OpenCL Error Notification: OpenCL Warning : clBuildProgram failed: could not build program for 0xffffffff (Apple M1 (Virtual)) (err:-1) **
Native OpenCL program build failed:
** OpenCL Error Notification: [CL_DEVICE_NOT_AVAILABLE] : OpenCL Error : Error: build program driver returned (-1) **
** OpenCL Error Notification: OpenCL Warning : clBuildProgram failed: could not build program for 0xffffffff (Apple M1 (Virtual)) (err:-1) **
Native OpenCL program build failed:
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 thread &#x27;main&#x27; (62265) panicked at src/car.rs:1417:61:
range end index 66048 out of range for slice of length 65536
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-6012-2407906013/source/node_modules/.pnpm/builder-util@26.8.1/node_modules/builder-util/src/util.ts:272:14)
    at Object.onceWrapper (node:events:631:26)
    at ChildProcess.emit (node:events:509:28)
    at maybeClose (node:internal/child_process:1124:16)
    at Socket.&lt;anonymous&gt; (node:internal/child_process:481:11)
    at Socket.emit (node:events:509:28)
    at Pipe.&lt;anonymous&gt; (node:net:350:12)
\</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- feishin

---

feishin
<pre>Exit code:
101
Error output:

thread &#x27;main&#x27; (55377) panicked at src/car.rs:1417:61:
range end index 66048 out of range for slice of length 65536
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  failedTask=build stackTrace=Error: actool process failed ERR_ELECTRON_BUILDER_CANNOT_EXECUTE
Exit code:
101
Error output:
                                                                                                                                                                                                                                                                                                 thread &#x27;main&#x27; (55377) panicked at src/car.rs:1417:61:
range end index 66048 out of range for slice of length 65536
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
                                                                                                                                                                                                                                                                                                     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-7342-2935072003/source/node_modules/.pnpm/builder-util@26.8.1/node_modules/builder-util/src/util.ts:272:14)
    at Object.onceWrapper (node:events:631:26)
    at ChildProcess.emit (node:events:509:28)
    at maybeClose (node:internal/child_process:1124:16)
    at Process.ChildProcess._handle.onexit (node:internal/child_process:306:5)
\</pre>
