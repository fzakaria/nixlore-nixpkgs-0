From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musicfree-desktop: init at 0.0.8
Date: Sun, 08 Mar 2026 05:26:47 +0000
Message-ID: <427080.c4018386104@nixpkgs.nixlore.dev>
In-Reply-To: <427080@nixpkgs.nixlore.dev>
References: <427080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427080#issuecomment-4018386104
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427080`
Commit: [`19ea0971983ad5a803c8dde018c748c75db157fb`](https://github.com/NixOS/nixpkgs/commit/19ea0971983ad5a803c8dde018c748c75db157fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19ea0971983ad5a803c8dde018c748c75db157fb..pull/427080/head))
Merge: [`d154f5cbb2f9e890ed5e23a1e97e66bc45e1b606`](https://github.com/NixOS/nixpkgs/commit/d154f5cbb2f9e890ed5e23a1e97e66bc45e1b606)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/22814569385

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- musicfree-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- musicfree-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- musicfree-desktop

---

Error logs: `x86_64-darwin`

musicfree-desktop
<pre>npm error       |   ~~~~~^
npm error ../../nan/nan.h:2592:8: error: no member named &#x27;SetAccessor&#x27; in &#x27;v8::ObjectTemplate&#x27;
npm error  2592 |   tpl-&gt;SetAccessor(
npm error       |   ~~~~~^
npm error ../../nan/nan.h:2636:15: error: no member named &#x27;SetAccessor&#x27; in &#x27;v8::Object&#x27;
npm error  2636 |   return obj-&gt;SetAccessor(
npm error       |          ~~~~~^
npm error fatal error: too many errors emitted, stopping now [-ferror-limit=]
npm error 3 warnings and 20 errors generated.
npm error make: *** [volume.target.mk:124: Release/obj.target/volume/src/volume.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/5ah3081bp4k3mvcq7scp7xk546qgv6a8-nodejs-slim-24.13.0-npm/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/vmlc4m7rwjac92q07vrnm8y66p02d030-nodejs-slim-24.13.0/bin/node&quot; &quot;/nix/store/5ah3081bp4k3mvcq7scp7xk546qgv6a8-nodejs-slim-24.13.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-13501-3862030990/source/node_modules/macos-alias
npm error gyp ERR! node -v v24.13.0
npm error gyp ERR! node-gyp -v v11.4.2
npm error gyp ERR! not ok
npm error A complete log of this run can be found in: /nix/build/nix-13501-3862030990/cache/_logs/2026-03-08T05_25_27_429Z-debug-0.log</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- musicfree-desktop

---

Error logs: `aarch64-darwin`

musicfree-desktop
<pre>npm error       |   ~~~~~^
npm error ../../nan/nan.h:2592:8: error: no member named &#x27;SetAccessor&#x27; in &#x27;v8::ObjectTemplate&#x27;
npm error  2592 |   tpl-&gt;SetAccessor(
npm error       |   ~~~~~^
npm error ../../nan/nan.h:2636:15: error: no member named &#x27;SetAccessor&#x27; in &#x27;v8::Object&#x27;
npm error  2636 |   return obj-&gt;SetAccessor(
npm error       |          ~~~~~^
npm error fatal error: too many errors emitted, stopping now [-ferror-limit=]
npm error 3 warnings and 20 errors generated.
npm error make: *** [volume.target.mk:124: Release/obj.target/volume/src/volume.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/lnm0rmws82nfirx1vdyq79a94hac3avx-nodejs-slim-24.13.0-npm/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/lj2m82qrps2pkcg23w3gi209lmaz6ijj-nodejs-slim-24.13.0/bin/node&quot; &quot;/nix/store/lnm0rmws82nfirx1vdyq79a94hac3avx-nodejs-slim-24.13.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-4142-2829604821/source/node_modules/macos-alias
npm error gyp ERR! node -v v24.13.0
npm error gyp ERR! node-gyp -v v11.4.2
npm error gyp ERR! not ok
npm error A complete log of this run can be found in: /nix/build/nix-4142-2829604821/cache/_logs/2026-03-08T05_23_50_415Z-debug-0.log</pre>
