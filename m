From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 1.0.224 -> 1.1.3
Date: Mon, 05 Jan 2026 19:16:48 +0000
Message-ID: <476964.c3711763697@nixpkgs.nixlore.dev>
In-Reply-To: <476964@nixpkgs.nixlore.dev>
References: <476964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476964#issuecomment-3711763697
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476964`
Commit: [`5d563c5dc39224adc17b50b352baf4b34199ab82`](https://github.com/NixOS/nixpkgs/commit/5d563c5dc39224adc17b50b352baf4b34199ab82) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d563c5dc39224adc17b50b352baf4b34199ab82..pull/476964/head))
Merge: [`1b72a6917a07579374e75c9e73a6b1bd4fc8aff4`](https://github.com/NixOS/nixpkgs/commit/1b72a6917a07579374e75c9e73a6b1bd4fc8aff4)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/20726002098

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
      at systemArchitectureSync (/nix/store/j4d51r2y6ap85az5q8m94p3km99jprpq-opencode-1.1.2/lib/opencode/dist/src/index.js:190868:46)
      at is64bitSync (/nix/store/j4d51r2y6ap85az5q8m94p3km99jprpq-opencode-1.1.2/lib/opencode/dist/src/index.js:190894:54)
      at /nix/store/j4d51r2y6ap85az5q8m94p3km99jprpq-opencode-1.1.2/lib/opencode/dist/src/index.js:190899:31
note: missing sourcemaps for /nix/store/j4d51r2y6ap85az5q8m94p3km99jprpq-opencode-1.1.2/lib/opencode/dist/src/index.js
note: consider bundling with &#x27;--sourcemap&#x27; to get unminified traces

Bun v1.3.5 (macOS x64)
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/j4d51r2y6ap85az5q8m94p3km99jprpq-opencode-1.1.2/share/bash-completion/completions/opencode.bash&#x27; does not exist or has zero size</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- opencode
