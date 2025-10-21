From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.12.2.1565 -> 1.12.3.1577
Date: Tue, 21 Oct 2025 06:07:49 +0000
Message-ID: <446672.c3424849847@nixpkgs.nixlore.dev>
In-Reply-To: <446672@nixpkgs.nixlore.dev>
References: <446672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446672#issuecomment-3424849847
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446672`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/18674333462

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- clojure
- logseq

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- clojure
- logseq

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- logseq

  :white_check_mark: 1 package built:

- clojure

---

Error logs: `x86_64-darwin`

logseq
<pre>npm error       |                                                            ^
npm error 1 error generated.
npm error make: *** [electron-deeplink.target.mk:153: Release/obj.target/electron-deeplink/src/electron-deeplink.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-4691-438195823/source/static/node_modules/@electron/node-gyp/lib/build.js:215:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/k400m590nxzdzjh3knhygrx9dvwymj0b-nodejs-22.19.0/bin/node&quot; &quot;/nix/build/nix-4691-438195823/source/static/node_modules/.bin/node-gyp&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-4691-438195823/source/static/node_modules/electron-deeplink
npm error gyp ERR! node -v v22.19.0
npm error gyp ERR! node-gyp -v v10.2.0-electron.1
npm error gyp ERR! not ok
/npm verbose cwd /nix/build/nix-4691-438195823/source/static
/npm verbose os Darwin 24.6.0
/npm verbose node v22.19.0
/npm verbose npm  v10.9.3
/npm verbose exit 1
/npm verbose code 1
/npm error A complete log of this run can be found in: /nix/build/nix-4691-438195823/tmp.3PgayB6Y8X/.npm/_logs/2025-10-21T06_03_47_015Z-debug-0.log
/</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- logseq

  :white_check_mark: 1 package built:

- clojure

---

Error logs: `aarch64-darwin`

logseq
<pre>npm error       |                                                            ^
npm error 1 error generated.
npm error make: *** [electron-deeplink.target.mk:153: Release/obj.target/electron-deeplink/src/electron-deeplink.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-11210-3638231950/source/static/node_modules/@electron/node-gyp/lib/build.js:215:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/7hnbd3z2flnqh17fh3sbk0srpn6zvzck-nodejs-22.19.0/bin/node&quot; &quot;/nix/build/nix-11210-3638231950/source/static/node_modules/.bin/node-gyp&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-11210-3638231950/source/static/node_modules/electron-deeplink
npm error gyp ERR! node -v v22.19.0
npm error gyp ERR! node-gyp -v v10.2.0-electron.1
npm error gyp ERR! not ok
|npm verbose cwd /nix/build/nix-11210-3638231950/source/static
|npm verbose os Darwin 24.6.0
|npm verbose node v22.19.0
|npm verbose npm  v10.9.3
|npm verbose exit 1
|npm verbose code 1
|npm error A complete log of this run can be found in: /nix/build/nix-11210-3638231950/tmp.UYnrBBd2sH/.npm/_logs/2025-10-21T06_00_20_317Z-debug-0.log
|</pre>
