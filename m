From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Sun, 11 Jan 2026 23:22:14 +0000
Message-ID: <479132.c3736303662@nixpkgs.nixlore.dev>
In-Reply-To: <479132@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#issuecomment-3736303662
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479132`
Commit: [`05514e6cd9c08bc12d03d58276ea325e0539d82c`](https://github.com/NixOS/nixpkgs/commit/05514e6cd9c08bc12d03d58276ea325e0539d82c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05514e6cd9c08bc12d03d58276ea325e0539d82c..pull/479132/head))
Merge: [`97a2e1878307805c5e88161bc34ccd4220acf0f3`](https://github.com/NixOS/nixpkgs/commit/97a2e1878307805c5e88161bc34ccd4220acf0f3)

Logs: https://github.com/ap-1/nixpkgs-review-gha/actions/runs/20902984266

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
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- opencode
- opencode-desktop

---

Error logs: `x86_64-darwin`

opencode
<pre>    signal: null,
    status: undefined,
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
      at systemArchitectureSync ({{storeDir}}/lib/opencode/dist/src/index.js:191086:46)
      at is64bitSync ({{storeDir}}/lib/opencode/dist/src/index.js:191112:54)
      at {{storeDir}}/lib/opencode/dist/src/index.js:191117:31
note: missing sourcemaps for {{storeDir}}/lib/opencode/dist/src/index.js
note: consider bundling with &#x27;--sourcemap&#x27; to get unminified traces

Bun v1.3.5 (macOS x64)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- opencode
- opencode-desktop
