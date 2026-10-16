From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebase-memory-mcp: 0.11.0 -> 0.12.0
Date: Fri, 16 Oct 2026 13:01:30 +0000
Message-ID: <574836.c6216065216@nixpkgs.nixlore.dev>
In-Reply-To: <574836@nixpkgs.nixlore.dev>
References: <574836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574836#issuecomment-6216065216
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574836`
Commit: `14f05bce5f52d54ab6def1f581b9cb105dd1b0a5`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- codebase-memory-mcp

---

codebase-memory-mcp
<pre>npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm error code 1
npm error path /build/source/graph-ui/node_modules/onnxruntime-node
npm error command failed
npm error command sh -c node ./script/install
npm error node:internal/process/promises:394
npm error     triggerUncaughtException(err, true /* fromPromise */);
npm error     ^
npm error
npm error Error: getaddrinfo EAI_AGAIN api.nuget.org
npm error     at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:123:26) {
npm error   errno: -3001,
npm error   code: &#x27;EAI_AGAIN&#x27;,
npm error   syscall: &#x27;getaddrinfo&#x27;,
npm error   hostname: &#x27;api.nuget.org&#x27;
npm error }
npm error
npm error Node.js v24.21.0
npm error Log files were not written due to an error writing to the directory: /nix/store/kdcaynz6qly9wy0waivv9xb2yrgynik3-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
