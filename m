From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode{,-desktop}: 1.3.2 -> 1.3.7
Date: Mon, 30 Mar 2026 13:28:37 +0000
Message-ID: <504988.c4155053115@nixpkgs.nixlore.dev>
In-Reply-To: <504988@nixpkgs.nixlore.dev>
References: <504988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504988#issuecomment-4155053115
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504988`
Commit: [`9688a1d46b9a9b6c6bf54ffd9c0a57787473bd3e`](https://github.com/NixOS/nixpkgs/commit/9688a1d46b9a9b6c6bf54ffd9c0a57787473bd3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9688a1d46b9a9b6c6bf54ffd9c0a57787473bd3e..pull/504988/head))
Merge: [`34c37e78ba7f5bb56ba42faca29806e655f5fea9`](https://github.com/NixOS/nixpkgs/commit/34c37e78ba7f5bb56ba42faca29806e655f5fea9)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/23746328192

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- opencode
- opencode-desktop

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- opencode
- opencode-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- opencode
- opencode-desktop

---

Error logs: `x86_64-darwin`

opencode
<pre>dist/assets/cpp-CofmeUqb.js                                 626.08 kB │ gzip:  44.90 kB
dist/assets/ghostty-web-YIFDaais.js                         651.43 kB │ gzip: 188.25 kB
dist/assets/emacs-lisp-C9XAeP06.js                          779.85 kB │ gzip: 196.53 kB
dist/assets/index-B2mQqNwS.js                             1,759.17 kB │ gzip: 503.95 kB

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 19.71s
building opencode-darwin-x64
Running smoke test: dist/opencode-darwin-x64/bin/opencode --version
Smoke test failed for opencode-darwin-x64: ShellError: Failed with exit code 1
 exitCode: 1,
   stdout: &quot;&quot;,
   stderr: &quot;warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:\n  https://github.com/oven-sh/bun/releases/download/bun-v1.3.11/bun-darwin-x64-baseline.zip\nERROR 2026-03-30T13:19:48 +636ms service=models.dev error=Unable to connect. Is the computer able to access the url? Failed to fetch models.dev\nxcode-select: error: unable to read data link at &#x27;/var/select/developer_dir&#x27;, expected symbolic link (Operation not permitted)\n221 |       stderr = null,\n222 |       exitCode,\n223 |       signalCode,\n224 |       exitedDueToTimeout,\n225 |       exitedDueToMaxBuffer,\n226 |     } = Bun.spawnSync({\n                                                   ^\nerror: Executable not found in $PATH: \&quot;sysctl\&quot;\n      path: \&quot;sysctl\&quot;,\n     errno: -2,\n   syscall: \&quot;spawnSync sysctl\&quot;,\n spawnargs: [ \&quot;-inq\&quot;, \&quot;sysctl.proc_translated\&quot; ],\n    signal: null,\n    status: undefined,\n    output: [ null, null,\n  null\n],\n       pid: undefined,\n    stdout: null,\n    stderr: null,\n      code: \&quot;ENOENT\&quot;\n\n      at spawnSync (node:child_process:226:22)\n      at execFileSync (node:child_process:264:54)\n      at systemArchitectureSync (/$bunfs/root/src/index.js:476592:46)\n      at is64bitSync (/$bunfs/root/src/index.js:476618:54)\n      at /$bunfs/root/src/index.js:476623:31\n\nBun v1.3.11 (macOS x64)\n&quot;,

      at ShellPromise (unknown:75:16)
      at BunShell (unknown:191:35)
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- opencode
- opencode-desktop
