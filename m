From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli-bin: 0.22.5 -> 0.24.4 and use `ripgrep` from nixpkgs
Date: Wed, 14 Jan 2026 16:06:34 +0000
Message-ID: <479314.c3750302403@nixpkgs.nixlore.dev>
In-Reply-To: <479314@nixpkgs.nixlore.dev>
References: <479314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479314#issuecomment-3750302403
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479314`
Commit: [`ecee2193fdc0f1b75a2ad6cffdd2b2a6d010a128`](https://github.com/NixOS/nixpkgs/commit/ecee2193fdc0f1b75a2ad6cffdd2b2a6d010a128) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ecee2193fdc0f1b75a2ad6cffdd2b2a6d010a128..pull/479314/head))
Merge: [`113b1d01f9ee3584d8d33aed6a3a5753983519b2`](https://github.com/NixOS/nixpkgs/commit/113b1d01f9ee3584d8d33aed6a3a5753983519b2)

Logs: https://github.com/ljxfstorm/nixpkgs-review-gha/actions/runs/21000450946

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gemini-cli-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gemini-cli-bin

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gemini-cli-bin

---

Error logs: `x86_64-darwin`

gemini-cli-bin
<pre>    at spawnSync (node:child_process:911:24)
    at Object.execFileSync (node:child_process:954:15)
    at systemArchitectureSync (file:///nix/store/6761j36hycp6rpycbzcy69zijqi1hw1s-gemini-cli-bin-0.24.0/bin/gemini:422702:34)
    at is64bitSync (file:///nix/store/6761j36hycp6rpycbzcy69zijqi1hw1s-gemini-cli-bin-0.24.0/bin/gemini:422728:32)
    at file:///nix/store/6761j36hycp6rpycbzcy69zijqi1hw1s-gemini-cli-bin-0.24.0/bin/gemini:422733:20 {
  errno: -2,
  code: &#x27;ENOENT&#x27;,
  syscall: &#x27;spawnSync sysctl&#x27;,
  path: &#x27;sysctl&#x27;,
  spawnargs: [ &#x27;-inq&#x27;, &#x27;sysctl.proc_translated&#x27; ],
  error: [Circular *1],
  status: null,
  signal: null,
  output: null,
  pid: 0,
  stdout: undefined,
  stderr: undefined
}

Node.js v24.12.0</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gemini-cli-bin
