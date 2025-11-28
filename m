From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli-bin: 0.17.1 -> 0.18.4
Date: Fri, 28 Nov 2025 06:41:14 +0000
Message-ID: <465851.c3588097083@nixpkgs.nixlore.dev>
In-Reply-To: <465851@nixpkgs.nixlore.dev>
References: <465851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465851#issuecomment-3588097083
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465851`
Commit: [`03649864992466e60fdd5c3b7296efdebb7f3fca`](https://github.com/NixOS/nixpkgs/commit/03649864992466e60fdd5c3b7296efdebb7f3fca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03649864992466e60fdd5c3b7296efdebb7f3fca..pull/465851/head))
Merge: [`45ebd073c7568e8cef7f08a55a4297e3311573d2`](https://github.com/NixOS/nixpkgs/commit/45ebd073c7568e8cef7f08a55a4297e3311573d2)

Logs: https://github.com/ljxfstorm/nixpkgs-review-gha/actions/runs/19756032339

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
    at systemArchitectureSync (file:///nix/store/rwmh7hpxj1wfyy2pmggxspgi49744phy-gemini-cli-bin-0.18.4/bin/gemini:403725:34)
    at is64bitSync (file:///nix/store/rwmh7hpxj1wfyy2pmggxspgi49744phy-gemini-cli-bin-0.18.4/bin/gemini:403751:32)
    at file:///nix/store/rwmh7hpxj1wfyy2pmggxspgi49744phy-gemini-cli-bin-0.18.4/bin/gemini:403756:20 {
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
