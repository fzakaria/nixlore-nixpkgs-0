From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscreen: init at 1.1.0
Date: Sat, 31 Jan 2026 03:35:07 +0000
Message-ID: <483633.c3827358531@nixpkgs.nixlore.dev>
In-Reply-To: <483633@nixpkgs.nixlore.dev>
References: <483633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483633#issuecomment-3827358531
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483633`
Commit: [`5e27a9e20c4f90f6d62113ae57c7ece3d87aceb0`](https://github.com/NixOS/nixpkgs/commit/5e27a9e20c4f90f6d62113ae57c7ece3d87aceb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e27a9e20c4f90f6d62113ae57c7ece3d87aceb0..pull/483633/head))
Merge: [`12c76764b3c6bc49fb873e2163755d954408a033`](https://github.com/NixOS/nixpkgs/commit/12c76764b3c6bc49fb873e2163755d954408a033)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/21537924368

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openscreen

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openscreen

---

Error logs: `aarch64-linux`

openscreen
<pre>npm error     import gyp  # noqa: E402
npm error     ^^^^^^^^^^
npm error   File &quot;/build/source/node_modules/node-gyp/gyp/pylib/gyp/__init__.py&quot;, line 9, in &lt;module&gt;
npm error     import gyp.input
npm error   File &quot;/build/source/node_modules/node-gyp/gyp/pylib/gyp/input.py&quot;, line 19, in &lt;module&gt;
npm error     from distutils.version import StrictVersion
npm error ModuleNotFoundError: No module named &#x27;distutils&#x27;
npm error gyp ERR! configure error
npm error gyp ERR! stack Error: `gyp` failed with exit code: 1
npm error gyp ERR! stack     at ChildProcess.onCpExit (/build/source/node_modules/node-gyp/lib/configure.js:325:16)
npm error gyp ERR! stack     at ChildProcess.emit (node:events:508:28)
npm error gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:294:12)
npm error gyp ERR! System Linux 6.14.0-1014-azure
npm error gyp ERR! command &quot;/nix/store/rpyb0275h916mxx8a0cm7yavm4qbr4j9-nodejs-24.13.0/bin/node&quot; &quot;/build/source/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /build/source/node_modules/lzma-native
npm error gyp ERR! node -v v24.13.0
npm error gyp ERR! node-gyp -v v9.4.1
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/rnbwkmhg8cn9vnxbic0xqqiaj0cc5wrl-openscreen-1.1.0-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- openscreen

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- openscreen
