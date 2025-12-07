From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli-bin: 0.18.4 -> 0.19.4
Date: Sun, 07 Dec 2025 23:09:06 +0000
Message-ID: <468725.c3623719470@nixpkgs.nixlore.dev>
In-Reply-To: <468725@nixpkgs.nixlore.dev>
References: <468725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468725#issuecomment-3623719470
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468725`
Commit: [`aa498c88bd4a1a329c0b3e6075dd07d5f557c9fb`](https://github.com/NixOS/nixpkgs/commit/aa498c88bd4a1a329c0b3e6075dd07d5f557c9fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa498c88bd4a1a329c0b3e6075dd07d5f557c9fb..pull/468725/head))
Merge: [`81cad0ddcf7dbc879dad55ff246159fb6408febb`](https://github.com/NixOS/nixpkgs/commit/81cad0ddcf7dbc879dad55ff246159fb6408febb)

Logs: https://github.com/ljxfstorm/nixpkgs-review-gha/actions/runs/20011647341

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
<pre>    at spawnSync (node:child_process:902:24)
    at Object.execFileSync (node:child_process:945:15)
    at systemArchitectureSync (file:///nix/store/lkwjrgq2ihlsrllib932gzlwna3iplha-gemini-cli-bin-0.19.4/bin/gemini:406460:34)
    at is64bitSync (file:///nix/store/lkwjrgq2ihlsrllib932gzlwna3iplha-gemini-cli-bin-0.19.4/bin/gemini:406486:32)
    at file:///nix/store/lkwjrgq2ihlsrllib932gzlwna3iplha-gemini-cli-bin-0.19.4/bin/gemini:406491:20 {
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

Node.js v22.21.1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gemini-cli-bin
