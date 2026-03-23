From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode: 1.2.27 -> 1.3.0
Date: Mon, 23 Mar 2026 11:08:31 +0000
Message-ID: <502491.c4109798239@nixpkgs.nixlore.dev>
In-Reply-To: <502491@nixpkgs.nixlore.dev>
References: <502491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502491#issuecomment-4109798239
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502491`
Commit: [`c6ff76d0c43994b6fc78eaa7eef316fd741a2610`](https://github.com/NixOS/nixpkgs/commit/c6ff76d0c43994b6fc78eaa7eef316fd741a2610) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6ff76d0c43994b6fc78eaa7eef316fd741a2610..pull/502491/head))
Merge: [`b575b3d5e88ce39b63b3ab01f8ec2f7eff33ce04`](https://github.com/NixOS/nixpkgs/commit/b575b3d5e88ce39b63b3ab01f8ec2f7eff33ce04)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/23433581686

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
<pre>    &quot;rekram1-node&quot;,
    &quot;RhysSullivan&quot;,
    &quot;thdxr&quot;,
    &quot;actions-user&quot;,
    &quot;opencode&quot;,
    &quot;opencode-agent[bot]&quot;
  ]
}
Generated models-snapshot.ts
Loaded 9 migrations
building opencode-darwin-x64
Running smoke test: dist/opencode-darwin-x64/bin/opencode --version
Smoke test failed for opencode-darwin-x64: ShellError: Failed with exit code 1
 exitCode: 1,
   stdout: &quot;&quot;,
   stderr: &quot;warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:\n  https://github.com/oven-sh/bun/releases/download/bun-v1.3.10/bun-darwin-x64-baseline.zip\nERROR 2026-03-23T11:00:42 +403ms service=models.dev error=Unable to connect. Is the computer able to access the url? Failed to fetch models.dev\nxcode-select: error: unable to read data link at &#x27;/var/select/developer_dir&#x27;, expected symbolic link (Operation not permitted)\n221 |       stderr = null,\n222 |       exitCode,\n223 |       signalCode,\n224 |       exitedDueToTimeout,\n225 |       exitedDueToMaxBuffer,\n226 |     } = Bun.spawnSync({\n                                                   ^\nerror: Executable not found in $PATH: \&quot;sysctl\&quot;\n      path: \&quot;sysctl\&quot;,\n     errno: -2,\n   syscall: \&quot;spawnSync sysctl\&quot;,\n spawnargs: [ \&quot;-inq\&quot;, \&quot;sysctl.proc_translated\&quot; ],\n    signal: null,\n    status: undefined,\n    output: [ null, null,\n  null\n],\n       pid: undefined,\n    stdout: null,\n    stderr: null,\n      code: \&quot;ENOENT\&quot;\n\n      at spawnSync (node:child_process:226:22)\n      at execFileSync (node:child_process:264:54)\n      at systemArchitectureSync (/$bunfs/root/src/index.js:357232:46)\n      at is64bitSync (/$bunfs/root/src/index.js:357258:54)\n      at /$bunfs/root/src/index.js:357263:31\n\n221 |       stderr = null,\n222 |       exitCode,\n223 |       signalCode,\n224 |       exitedDueToTimeout,\n225 |       exitedDueToMaxBuffer,\n226 |     } = Bun.spawnSync({\n                                                   ^\nerror: Executable not found in $PATH: \&quot;sysctl\&quot;\n      path: \&quot;sysctl\&quot;,\n     errno: -2,\n   syscall: \&quot;spawnSync sysctl\&quot;,\n spawnargs: [ \&quot;-inq\&quot;, \&quot;sysctl.proc_translated\&quot; ],\n    signal: null,\n    status: undefined,\n    output: [\n  null, null, null\n],\n       pid: undefined,\n     error: [Circular],\n    stdout: null,\n    stderr: null,\n      code: \&quot;ENOENT\&quot;\n\n      at spawnSync (node:child_process:226:22)\n      at execFileSync (node:child_process:264:54)\n      at systemArchitectureSync (/$bunfs/root/src/index.js:357232:46)\n      at is64bitSync (/$bunfs/root/src/index.js:357258:54)\n      at /$bunfs/root/src/index.js:357263:31\n\nBun v1.3.10 (macOS x64)\n&quot;,

      at ShellPromise (unknown:75:16)
      at BunShell (unknown:191:35)
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- opencode
- opencode-desktop
