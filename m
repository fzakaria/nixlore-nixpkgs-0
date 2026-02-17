From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonar/radarr: fix darwin sandbox build
Date: Tue, 17 Feb 2026 00:52:35 +0000
Message-ID: <491217.c3911242562@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-3911242562
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491217`
Commit: [`441f5a38b591bff64b4473a35bd042a67b2c3273`](https://github.com/NixOS/nixpkgs/commit/441f5a38b591bff64b4473a35bd042a67b2c3273) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/441f5a38b591bff64b4473a35bd042a67b2c3273..pull/491217/head))
Merge: [`773d3854c4c1ef5bb7a9c483ef8a98226b074385`](https://github.com/NixOS/nixpkgs/commit/773d3854c4c1ef5bb7a9c483ef8a98226b074385)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/22081625725

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- radarr

  :white_check_mark: 1 package built:

- sonarr

---

Error logs: `x86_64-darwin`

radarr
<pre>13: 0x10259f483 node::SpinEventLoopInternal(node::Environment*) [/nix/store/xhp1pnnq7hski7hwg36vw7kpxmg56khh-nodejs-24.13.0/bin/node]
14: 0x1026f6ba3 node::NodeMainInstance::Run() [/nix/store/xhp1pnnq7hski7hwg36vw7kpxmg56khh-nodejs-24.13.0/bin/node]
15: 0x10264c3de node::Start(int, char**) [/nix/store/xhp1pnnq7hski7hwg36vw7kpxmg56khh-nodejs-24.13.0/bin/node]
16: 0x206662530
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
Error: write EPIPE
    at target._send (node:internal/child_process:877:20)
    at target.send (node:internal/child_process:751:19)
    at /nix/build/nix-5215-1477225731/source-patched/node_modules/fork-ts-checker-webpack-plugin/lib/rpc/expose-rpc.js:27:31
    at new Promise (&lt;anonymous&gt;)
    at sendMessage (/nix/build/nix-5215-1477225731/source-patched/node_modules/fork-ts-checker-webpack-plugin/lib/rpc/expose-rpc.js:19:38)
    at /nix/build/nix-5215-1477225731/source-patched/node_modules/fork-ts-checker-webpack-plugin/lib/rpc/expose-rpc.js:60:27
    at Generator.next (&lt;anonymous&gt;)
    at fulfilled (/nix/build/nix-5215-1477225731/source-patched/node_modules/fork-ts-checker-webpack-plugin/lib/rpc/expose-rpc.js:5:58)
    at process.processTicksAndRejections (node:internal/process/task_queues:103:5) {
  errno: -32,
  code: &#x27;EPIPE&#x27;,
  syscall: &#x27;write&#x27;
}</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radarr
- sonarr
