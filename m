From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 1.0.224 -> 1.1.3
Date: Sun, 04 Jan 2026 22:00:04 +0000
Message-ID: <476964.c3708462984@nixpkgs.nixlore.dev>
In-Reply-To: <476964@nixpkgs.nixlore.dev>
References: <476964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476964#issuecomment-3708462984
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476964`
Commit: [`9c704b2b0c14b29ac8c7be743cd343f58619ecd5`](https://github.com/NixOS/nixpkgs/commit/9c704b2b0c14b29ac8c7be743cd343f58619ecd5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c704b2b0c14b29ac8c7be743cd343f58619ecd5..pull/476964/head))
Merge: [`853d17ef38363399538fba4775b89bb8ec507355`](https://github.com/NixOS/nixpkgs/commit/853d17ef38363399538fba4775b89bb8ec507355)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/20699570421

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opencode

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opencode

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- opencode

---

Error logs: `x86_64-darwin`

opencode
<pre>    status: undefined,
    output: [
  null, null, null
],
       pid: undefined,
     error: [Circular],
    stdout: null,
    stderr: null,
      code: &quot;ENOENT&quot;

      at spawnSync (node:child_process:226:22)
      at execFileSync (node:child_process:264:54)
      at systemArchitectureSync (/nix/store/ja7sq4jk8cimi8cfh12sxaxdf0rz49bn-opencode-1.1.1/lib/opencode/dist/src/index.js:190818:46)
      at is64bitSync (/nix/store/ja7sq4jk8cimi8cfh12sxaxdf0rz49bn-opencode-1.1.1/lib/opencode/dist/src/index.js:190844:54)
      at /nix/store/ja7sq4jk8cimi8cfh12sxaxdf0rz49bn-opencode-1.1.1/lib/opencode/dist/src/index.js:190849:31
note: missing sourcemaps for /nix/store/ja7sq4jk8cimi8cfh12sxaxdf0rz49bn-opencode-1.1.1/lib/opencode/dist/src/index.js
note: consider bundling with &#x27;--sourcemap&#x27; to get unminified traces

Bun v1.3.5 (macOS x64)
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/ja7sq4jk8cimi8cfh12sxaxdf0rz49bn-opencode-1.1.1/share/bash-completion/completions/opencode.bash&#x27; does not exist or has zero size</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- opencode
