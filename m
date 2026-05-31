From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: 1.11.0 -> 1.13.0
Date: Sun, 31 May 2026 13:46:26 +0000
Message-ID: <524393.c4586882562@nixpkgs.nixlore.dev>
In-Reply-To: <524393@nixpkgs.nixlore.dev>
References: <524393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524393#issuecomment-4586882562
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524393`
Commit: [`446311367671074970e58622dabff2134647c870`](https://github.com/NixOS/nixpkgs/commit/446311367671074970e58622dabff2134647c870) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/446311367671074970e58622dabff2134647c870..pull/524393/head))
Merge: [`f1da95565edb92bb41adb05cc0b7cb19aa52eac6`](https://github.com/NixOS/nixpkgs/commit/f1da95565edb92bb41adb05cc0b7cb19aa52eac6)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/26714065618

---
### `x86_64-linux`

  :x: 1 package failed to build:

- feishin

---

feishin
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ydbfabkwnghpv7kxdj563vpayqmh4lxi-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation feishin-1.12.1: ERROR: pattern process.resourcesPath doesn&#x27;t match anything in file &#x27;src/main/index.ts&#x27;</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- feishin

---

feishin
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ydbfabkwnghpv7kxdj563vpayqmh4lxi-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation feishin-1.12.1: ERROR: pattern process.resourcesPath doesn&#x27;t match anything in file &#x27;src/main/index.ts&#x27;</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- feishin

---

feishin
<pre>** OpenCL Error Notification: OpenCL Warning : clBuildProgram failed: could not build program for 0xffffffff (Apple M1 (Virtual)) (err:-1) **
Native OpenCL program build failed:
** OpenCL Error Notification: [CL_DEVICE_NOT_AVAILABLE] : OpenCL Error : Error: build program driver returned (-1) **
** OpenCL Error Notification: OpenCL Warning : clBuildProgram failed: could not build program for 0xffffffff (Apple M1 (Virtual)) (err:-1) **
Native OpenCL program build failed:
** OpenCL Error Notification: [CL_DEVICE_NOT_AVAILABLE] : OpenCL Error : Error: build program driver returned (-1) **
** OpenCL Error Notification: OpenCL Warning : clBuildProgram failed: could not build program for 0xffffffff (Apple M1 (Virtual)) (err:-1) **
Native OpenCL program build failed:
** OpenCL Error Notification: [CL_DEVICE_NOT_AVAILABLE] : OpenCL Error : Error: build program driver returned (-1) **
** OpenCL Error Notification: OpenCL Warning : clBuildProgram failed: could not build program for 0xffffffff (Apple M1 (Virtual)) (err:-1) **
Native OpenCL program build failed:
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 thread &#x27;main&#x27; (95960) panicked at src/car.rs:1417:61:
range end index 66048 out of range for slice of length 65536
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-16863-1810692405/source/node_modules/.pnpm/builder-util@26.8.1/node_modules/builder-util/src/util.ts:272:14)
    at Object.onceWrapper (node:events:631:26)
    at ChildProcess.emit (node:events:509:28)
    at maybeClose (node:internal/child_process:1124:16)
    at Process.ChildProcess._handle.onexit (node:internal/child_process:306:5)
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

thread &#x27;main&#x27; (92511) panicked at src/car.rs:1417:61:
range end index 66048 out of range for slice of length 65536
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  failedTask=build stackTrace=Error: actool process failed ERR_ELECTRON_BUILDER_CANNOT_EXECUTE
Exit code:
101
Error output:
                                                                                                                                                                                                                                                                                                 thread &#x27;main&#x27; (92511) panicked at src/car.rs:1417:61:
range end index 66048 out of range for slice of length 65536
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
                                                                                                                                                                                                                                                                                                     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-20895-2128181928/source/node_modules/.pnpm/builder-util@26.8.1/node_modules/builder-util/src/util.ts:272:14)
    at Object.onceWrapper (node:events:631:26)
    at ChildProcess.emit (node:events:509:28)
    at maybeClose (node:internal/child_process:1124:16)
    at Process.ChildProcess._handle.onexit (node:internal/child_process:306:5)
\</pre>
