From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli-bin: 0.34.0 -> 0.36.0
Date: Fri, 03 Apr 2026 16:47:19 +0000
Message-ID: <506338.c4184230150@nixpkgs.nixlore.dev>
In-Reply-To: <506338@nixpkgs.nixlore.dev>
References: <506338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506338#issuecomment-4184230150
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506338`
Commit: [`b38a42b1217683cab0052dc8ad9dfc46aeb06142`](https://github.com/NixOS/nixpkgs/commit/b38a42b1217683cab0052dc8ad9dfc46aeb06142) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b38a42b1217683cab0052dc8ad9dfc46aeb06142..pull/506338/head))
Merge: [`562fb34e2614d7f5edb2ff80fbef2063b28f57bc`](https://github.com/NixOS/nixpkgs/commit/562fb34e2614d7f5edb2ff80fbef2063b28f57bc)

Logs: https://github.com/ljxfstorm/nixpkgs-review-gha/actions/runs/23953920817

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
    at systemArchitectureSync (file://{{storeDir}}/lib/gemini/chunk-UNM3DGTG.js:79826:34)
    at is64bitSync (file://{{storeDir}}/lib/gemini/chunk-UNM3DGTG.js:79852:32)
    at file://{{storeDir}}/lib/gemini/chunk-UNM3DGTG.js:79893:20 {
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

Node.js v24.14.0</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gemini-cli-bin

---

Error logs: `aarch64-darwin`

gemini-cli-bin
<pre>    at resolveToRealPath (file://{{storeDir}}/lib/gemini/chunk-S2IQOR7T.js:41506:10)
    at _Storage.isWorkspaceHomeDir (file://{{storeDir}}/lib/gemini/chunk-S2IQOR7T.js:41895:79)
    at _doLoadSettings (file://{{storeDir}}/lib/gemini/chunk-UNM3DGTG.js:62642:16)
    at file://{{storeDir}}/lib/gemini/chunk-UNM3DGTG.js:62585:11
    at CacheService.getOrCreate (file://{{storeDir}}/lib/gemini/chunk-QVTX2M5J.js:276103:15)
    at loadSettings (file://{{storeDir}}/lib/gemini/chunk-UNM3DGTG.js:62583:24)
    at main (file://{{storeDir}}/lib/gemini/gemini.js:14002:20)
    at file://{{storeDir}}/lib/gemini/gemini.js:14429:1
Did not find version 0.36.0 in the output of the command /nix/store/1gvcsa3gvlfd27p91rax7zfak64978wq-gemini-cli-bin-0.36.0/bin/gemini --help
An unexpected critical error occurred:Error: EPERM: operation not permitted, lstat &#x27;/private/var/empty&#x27;
    at Module.realpathSync (node:fs:2775:29)
    at robustRealpath (file://{{storeDir}}/lib/gemini/chunk-S2IQOR7T.js:41515:16)
    at resolveToRealPath (file://{{storeDir}}/lib/gemini/chunk-S2IQOR7T.js:41506:10)
    at _Storage.isWorkspaceHomeDir (file://{{storeDir}}/lib/gemini/chunk-S2IQOR7T.js:41895:79)
    at _doLoadSettings (file://{{storeDir}}/lib/gemini/chunk-UNM3DGTG.js:62642:16)
    at file://{{storeDir}}/lib/gemini/chunk-UNM3DGTG.js:62585:11
    at CacheService.getOrCreate (file://{{storeDir}}/lib/gemini/chunk-QVTX2M5J.js:276103:15)
    at loadSettings (file://{{storeDir}}/lib/gemini/chunk-UNM3DGTG.js:62583:24)
    at main (file://{{storeDir}}/lib/gemini/gemini.js:14002:20)
    at file://{{storeDir}}/lib/gemini/gemini.js:14429:1</pre>
