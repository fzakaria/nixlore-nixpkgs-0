From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli-bin: 0.16.0 -> 0.17.1
Date: Sun, 23 Nov 2025 12:22:30 +0000
Message-ID: <464246.c3567899733@nixpkgs.nixlore.dev>
In-Reply-To: <464246@nixpkgs.nixlore.dev>
References: <464246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464246#issuecomment-3567899733
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464246`
Commit: [`5d7b157f6283e068334f23d8255a2405b9590280`](https://github.com/NixOS/nixpkgs/commit/5d7b157f6283e068334f23d8255a2405b9590280) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d7b157f6283e068334f23d8255a2405b9590280..pull/464246/head))
Merge: [`872651a69344939020821bd87f511571f6cc3b4c`](https://github.com/NixOS/nixpkgs/commit/872651a69344939020821bd87f511571f6cc3b4c)

Logs: https://github.com/ljxfstorm/nixpkgs-review-gha/actions/runs/19610982398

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
    at systemArchitectureSync (file:///nix/store/nsfnb1l6yjq8bkjjk6pq6p7q3lipzmpk-gemini-cli-bin-0.17.1/bin/gemini:386610:34)
    at is64bitSync (file:///nix/store/nsfnb1l6yjq8bkjjk6pq6p7q3lipzmpk-gemini-cli-bin-0.17.1/bin/gemini:386636:32)
    at file:///nix/store/nsfnb1l6yjq8bkjjk6pq6p7q3lipzmpk-gemini-cli-bin-0.17.1/bin/gemini:386641:20 {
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
