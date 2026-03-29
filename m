From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dl-librescore: fix build
Date: Sun, 29 Mar 2026 04:18:44 +0000
Message-ID: <504590.c4149393806@nixpkgs.nixlore.dev>
In-Reply-To: <504590@nixpkgs.nixlore.dev>
References: <504590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504590#issuecomment-4149393806
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504590`
Commit: [`771b7f009479baad81635f456b36a1d83a008f4b`](https://github.com/NixOS/nixpkgs/commit/771b7f009479baad81635f456b36a1d83a008f4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/771b7f009479baad81635f456b36a1d83a008f4b..pull/504590/head))
Merge: [`c8cdcfbed603b83c2dddd2410c8e8d7863d1fede`](https://github.com/NixOS/nixpkgs/commit/c8cdcfbed603b83c2dddd2410c8e8d7863d1fede)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23701158777

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504590-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/45plikdn0dsmyragbln1vxcaaxjrr4cs-dl-librescore-0.35.40
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504590-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wzclqir4hphygib6940rzkkksqv6da4a-dl-librescore-0.35.40
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dl-librescore

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dl-librescore

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dl-librescore

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dl-librescore

---

Error logs: `aarch64-darwin`

dl-librescore
<pre>npm error     import gyp.xcode_ninja
npm error   File &quot;/nix/store/dbwfmm61324mv1wlznnq537rs1xjd1mr-nodejs-slim-22.22.2-npm/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_ninja.py&quot;, line 20, in &lt;module&gt;
npm error     import gyp.generator.ninja
npm error   File &quot;/nix/store/dbwfmm61324mv1wlznnq537rs1xjd1mr-nodejs-slim-22.22.2-npm/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/ninja.py&quot;, line 8, in &lt;module&gt;
npm error     import ctypes
npm error   File &quot;/nix/store/9f44qqdb2vjk7y0vp7hni2ys6mwldcl5-python3-minimal-3.13.12/lib/python3.13/ctypes/__init__.py&quot;, line 10, in &lt;module&gt;
npm error     from _ctypes import Union, Structure, Array
npm error ModuleNotFoundError: No module named &#x27;_ctypes&#x27;
npm error gyp ERR! configure error
npm error gyp ERR! stack Error: `gyp` failed with exit code: 1
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/dbwfmm61324mv1wlznnq537rs1xjd1mr-nodejs-slim-22.22.2-npm/lib/node_modules/npm/node_modules/node-gyp/lib/configure.js:317:18)
npm error gyp ERR! stack at ChildProcess.emit (node:events:519:28)
npm error gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:293:12)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/nr8415papcsk0rgkq6irdbc091i9xd05-nodejs-slim-22.22.2/bin/node&quot; &quot;/nix/store/dbwfmm61324mv1wlznnq537rs1xjd1mr-nodejs-slim-22.22.2-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-9880-2530916912/source/node_modules/leveldown
npm error gyp ERR! node -v v22.22.2
npm error gyp ERR! node-gyp -v v11.5.0
npm error gyp ERR! not ok
npm error A complete log of this run can be found in: /nix/build/nix-9880-2530916912/cache/_logs/2026-03-29T04_18_14_183Z-debug-0.log</pre>
