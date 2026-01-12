From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli-bin: 0.22.5 -> 0.24.4 and use `ripgrep` from nixpkgs
Date: Mon, 12 Jan 2026 11:48:56 +0000
Message-ID: <479314.c3738177573@nixpkgs.nixlore.dev>
In-Reply-To: <479314@nixpkgs.nixlore.dev>
References: <479314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479314#issuecomment-3738177573
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479314`
Commit: [`782d28697cdbbd1f556f0c9e966a5c7a9eb724ab`](https://github.com/NixOS/nixpkgs/commit/782d28697cdbbd1f556f0c9e966a5c7a9eb724ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/782d28697cdbbd1f556f0c9e966a5c7a9eb724ab..pull/479314/head))
Merge: [`8b15d20667b1ada25ffc9540094063159ac0c66e`](https://github.com/NixOS/nixpkgs/commit/8b15d20667b1ada25ffc9540094063159ac0c66e)

Logs: https://github.com/ljxfstorm/nixpkgs-review-gha/actions/runs/20917800895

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
    at systemArchitectureSync (file:///nix/store/v20axrsk4qhjzpgsikl6f6gk5cxs4yml-gemini-cli-bin-0.23.0/bin/gemini:417859:34)
    at is64bitSync (file:///nix/store/v20axrsk4qhjzpgsikl6f6gk5cxs4yml-gemini-cli-bin-0.23.0/bin/gemini:417885:32)
    at file:///nix/store/v20axrsk4qhjzpgsikl6f6gk5cxs4yml-gemini-cli-bin-0.23.0/bin/gemini:417890:20 {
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
