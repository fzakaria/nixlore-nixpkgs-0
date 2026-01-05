From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inshellisense: do not build against nodejs 24
Date: Mon, 05 Jan 2026 22:22:52 +0000
Message-ID: <476561.c3712291403@nixpkgs.nixlore.dev>
In-Reply-To: <476561@nixpkgs.nixlore.dev>
References: <476561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476561#issuecomment-3712291403
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476561`
Commit: [`df64d9297ce397d29380600b17869e9dd8242ce7`](https://github.com/NixOS/nixpkgs/commit/df64d9297ce397d29380600b17869e9dd8242ce7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df64d9297ce397d29380600b17869e9dd8242ce7..pull/476561/head))
Merge: [`c92bead2cf60d8308c7ec75858741b4540d15294`](https://github.com/NixOS/nixpkgs/commit/c92bead2cf60d8308c7ec75858741b4540d15294)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20730829666

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476561-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qlzmr621mppxgq4cb6zrhirqdlhab9ha-inshellisense-0.0.1-rc.21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476561-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xb7r3qlpzl2xq5gj6y8j06vpbjlw3jyb-inshellisense-0.0.1-rc.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inshellisense

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inshellisense

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- inshellisense

---

Error logs: `x86_64-darwin`

inshellisense
<pre>npm error   136 |     struct kevent change = {0};
npm error       |                              ^
npm error ../src/unix/pty.cc:156:31: warning: missing field &#x27;filter&#x27; initializer [-Wmissing-field-initializers]
npm error   156 |       struct kevent event = {0};
npm error       |                               ^
npm error ../src/unix/pty.cc:478:13: error: use of undeclared identifier &#x27;openpty&#x27;
npm error   478 |   int ret = openpty(&amp;master, &amp;slave, nullptr, NULL, static_cast&lt;winsize*&gt;(&amp;winp));
npm error       |             ^~~~~~~
npm error 2 warnings and 1 error generated.
npm error make: *** [pty.target.mk:127: Release/obj.target/pty/src/unix/pty.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/jipg8fyr8vwaqp145v68616f0yzg3z8x-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/jipg8fyr8vwaqp145v68616f0yzg3z8x-nodejs-22.21.1/bin/node&quot; &quot;/nix/store/jipg8fyr8vwaqp145v68616f0yzg3z8x-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-7687-2376294869/source/node_modules/@homebridge/node-pty-prebuilt-multiarch
npm error gyp ERR! node -v v22.21.1
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error A complete log of this run can be found in: /nix/build/nix-7687-2376294869/cache/_logs/2026-01-05T22_21_42_420Z-debug-0.log</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- inshellisense

---

Error logs: `aarch64-darwin`

inshellisense
<pre>npm error   136 |     struct kevent change = {0};
npm error       |                              ^
npm error ../src/unix/pty.cc:156:31: warning: missing field &#x27;filter&#x27; initializer [-Wmissing-field-initializers]
npm error   156 |       struct kevent event = {0};
npm error       |                               ^
npm error ../src/unix/pty.cc:478:13: error: use of undeclared identifier &#x27;openpty&#x27;
npm error   478 |   int ret = openpty(&amp;master, &amp;slave, nullptr, NULL, static_cast&lt;winsize*&gt;(&amp;winp));
npm error       |             ^~~~~~~
npm error 2 warnings and 1 error generated.
npm error make: *** [pty.target.mk:127: Release/obj.target/pty/src/unix/pty.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/62f9psq9vn4drfx5q74w9wccqkixxv05-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/62f9psq9vn4drfx5q74w9wccqkixxv05-nodejs-22.21.1/bin/node&quot; &quot;/nix/store/62f9psq9vn4drfx5q74w9wccqkixxv05-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-11705-795504867/source/node_modules/@homebridge/node-pty-prebuilt-multiarch
npm error gyp ERR! node -v v22.21.1
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error A complete log of this run can be found in: /nix/build/nix-11705-795504867/cache/_logs/2026-01-05T22_20_23_751Z-debug-0.log</pre>
