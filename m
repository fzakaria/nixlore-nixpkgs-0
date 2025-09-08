From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge, uptime-kuma: clean up all napi temporary files
Date: Mon, 08 Sep 2025 23:31:05 +0000
Message-ID: <441323.c3268347982@nixpkgs.nixlore.dev>
In-Reply-To: <441323@nixpkgs.nixlore.dev>
References: <441323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441323#issuecomment-3268347982
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441323`
Commit: [`5978bce17f7cfac99262d935cc9aa948938b0f6e`](https://github.com/NixOS/nixpkgs/commit/5978bce17f7cfac99262d935cc9aa948938b0f6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5978bce17f7cfac99262d935cc9aa948938b0f6e..pull/441323/head))
Merge: [`4b049591dded4ec999f3105fd191f522a993ae61`](https://github.com/NixOS/nixpkgs/commit/4b049591dded4ec999f3105fd191f522a993ae61)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17566814902

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- thelounge
- uptime-kuma

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- thelounge
- uptime-kuma

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- thelounge

---

Error logs: `x86_64-darwin`

thelounge
<pre>npm error FileNotFoundError: [Errno 2] No such file or directory: &#x27;xcodebuild&#x27;
npm error gyp ERR! configure error
npm error gyp ERR! stack Error: `gyp` failed with exit code: 1
npm error gyp ERR! stack     at ChildProcess.onCpExit (/nix/build/nix-build-thelounge-4.4.3.drv-6922-1737550432/source/node_modules/node-gyp/lib/configure.js:259:16)
npm error gyp ERR! stack     at ChildProcess.emit (node:events:518:28)
npm error gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:293:12)
npm error gyp ERR! System Darwin 24.5.0
npm error gyp ERR! command &quot;/nix/store/c5d89lgzr7np5pfv9l02vcnd84mg4gj4-nodejs-22.18.0/bin/node&quot; &quot;/nix/build/nix-build-thelounge-4.4.3.drv-6922-1737550432/source/node_modules/sqlite3/node_modules/.bin/node-gyp&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-build-thelounge-4.4.3.drv-6922-1737550432/source/node_modules/sqlite3
npm error gyp ERR! node -v v22.18.0
npm error gyp ERR! node-gyp -v v8.4.1
npm error gyp ERR! not ok
\npm verbose cwd /nix/build/nix-build-thelounge-4.4.3.drv-6922-1737550432/source
\npm verbose os Darwin 24.5.0
\npm verbose node v22.18.0
\npm verbose npm  v10.9.3
\npm verbose exit 1
\npm verbose code 1
\npm error A complete log of this run can be found in: /nix/build/nix-build-thelounge-4.4.3.drv-6922-1737550432/source/.npm/_logs/2025-09-08T23_30_29_102Z-debug-0.log
\</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- thelounge
