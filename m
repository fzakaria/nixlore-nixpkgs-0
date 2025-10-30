From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librechat: 0.7.8 -> 0.7.9
Date: Thu, 30 Oct 2025 14:49:22 +0000
Message-ID: <456966.c3468412640@nixpkgs.nixlore.dev>
In-Reply-To: <456966@nixpkgs.nixlore.dev>
References: <456966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456966#issuecomment-3468412640
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456966`
Commit: `84b6f949fbd175aa248de1b6f74606c05ed787b4`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- librechat

---

Error logs: `aarch64-darwin`

librechat
<pre>npm error Downloading MongoDB &quot;7.0.14&quot;: 39.9% (26.1mb / 65.4mb)
npm error Downloading MongoDB &quot;7.0.14&quot;: 60.3% (39.5mb / 65.4mb)
npm error Downloading MongoDB &quot;7.0.14&quot;: 99.6% (65.1mb / 65.4mb)
npm error Downloading MongoDB &quot;7.0.14&quot;: 100% (65.4mb / 65.4mb)
npm error node:internal/fs/promises:786
npm error   return await PromisePrototypeThen(
npm error          ^
npm error
npm error Error: ENOENT: no such file or directory, rename &#x27;/nix/var/nix/builds/nix-44831-2615041524/source/node_modules/.cache/mongodb-memory-server/mongodb-macos-arm64-7.0.14.tgz.downloading&#x27; -&gt; &#x27;/nix/var/nix/builds/nix-44831-2615041524/source/node_modules/.cache/mongodb-memory-server/mongodb-macos-arm64-7.0.14.tgz&#x27;
npm error     at async Object.rename (node:internal/fs/promises:786:10)
npm error     at async WriteStream.&lt;anonymous&gt; (/nix/var/nix/builds/nix-44831-2615041524/source/node_modules/mongodb-memory-server-core/lib/util/MongoBinaryDownload.js:314:21) {
npm error   errno: -2,
npm error   code: &#x27;ENOENT&#x27;,
npm error   syscall: &#x27;rename&#x27;,
npm error   path: &#x27;/nix/var/nix/builds/nix-44831-2615041524/source/node_modules/.cache/mongodb-memory-server/mongodb-macos-arm64-7.0.14.tgz.downloading&#x27;,
npm error   dest: &#x27;/nix/var/nix/builds/nix-44831-2615041524/source/node_modules/.cache/mongodb-memory-server/mongodb-macos-arm64-7.0.14.tgz&#x27;
npm error }
npm error
npm error Node.js v22.20.0
npm error A complete log of this run can be found in: /nix/var/nix/builds/nix-44831-2615041524/cache/_logs/2025-10-30T14_48_38_637Z-debug-0.log</pre>
