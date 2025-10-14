From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logseq: 0.10.12 -> 0.10.14
Date: Tue, 14 Oct 2025 02:23:32 +0000
Message-ID: <451585.c3399861869@nixpkgs.nixlore.dev>
In-Reply-To: <451585@nixpkgs.nixlore.dev>
References: <451585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451585#issuecomment-3399861869
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451585`
Commit: [`67376f68ba418ca384c68920254a4f5654a465f6`](https://github.com/NixOS/nixpkgs/commit/67376f68ba418ca384c68920254a4f5654a465f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67376f68ba418ca384c68920254a4f5654a465f6..pull/451585/head))
Merge: [`a46345d37a59000b73f4e96b40b1e0a8bb6f6b70`](https://github.com/NixOS/nixpkgs/commit/a46345d37a59000b73f4e96b40b1e0a8bb6f6b70)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18480839743

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- logseq

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- logseq

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- logseq

---

Error logs: `x86_64-darwin`

logseq
<pre>npm error       |                                                            ^
npm error 1 error generated.
npm error make: *** [electron-deeplink.target.mk:153: Release/obj.target/electron-deeplink/src/electron-deeplink.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-16699-2790092290/source/static/node_modules/@electron/node-gyp/lib/build.js:215:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/k400m590nxzdzjh3knhygrx9dvwymj0b-nodejs-22.19.0/bin/node&quot; &quot;/nix/build/nix-16699-2790092290/source/static/node_modules/.bin/node-gyp&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-16699-2790092290/source/static/node_modules/electron-deeplink
npm error gyp ERR! node -v v22.19.0
npm error gyp ERR! node-gyp -v v10.2.0-electron.1
npm error gyp ERR! not ok
-npm verbose cwd /nix/build/nix-16699-2790092290/source/static
-npm verbose os Darwin 24.6.0
-npm verbose node v22.19.0
-npm verbose npm  v10.9.3
-npm verbose exit 1
-npm verbose code 1
-npm error A complete log of this run can be found in: /nix/build/nix-16699-2790092290/tmp.qqsRlPM6bk/.npm/_logs/2025-10-14T02_11_47_539Z-debug-0.log
-</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- logseq

---

Error logs: `aarch64-darwin`

logseq
<pre>npm error       |                                                            ^
npm error 1 error generated.
npm error make: *** [electron-deeplink.target.mk:153: Release/obj.target/electron-deeplink/src/electron-deeplink.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-6671-2398056130/source/static/node_modules/@electron/node-gyp/lib/build.js:215:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/7hnbd3z2flnqh17fh3sbk0srpn6zvzck-nodejs-22.19.0/bin/node&quot; &quot;/nix/build/nix-6671-2398056130/source/static/node_modules/.bin/node-gyp&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-6671-2398056130/source/static/node_modules/electron-deeplink
npm error gyp ERR! node -v v22.19.0
npm error gyp ERR! node-gyp -v v10.2.0-electron.1
npm error gyp ERR! not ok
-npm verbose cwd /nix/build/nix-6671-2398056130/source/static
-npm verbose os Darwin 24.6.0
-npm verbose node v22.19.0
-npm verbose npm  v10.9.3
-npm verbose exit 1
-npm verbose code 1
-npm error A complete log of this run can be found in: /nix/build/nix-6671-2398056130/tmp.wz5kxVQUKc/.npm/_logs/2025-10-14T02_22_38_773Z-debug-0.log
-</pre>
