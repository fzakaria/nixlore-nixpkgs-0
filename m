From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.0.6 -> 0.0.11
Date: Wed, 17 Sep 2025 11:13:14 +0000
Message-ID: <442446.c3302504469@nixpkgs.nixlore.dev>
In-Reply-To: <442446@nixpkgs.nixlore.dev>
References: <442446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442446#issuecomment-3302504469
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442446`
Commit: [`0078bfc2ae01851207117fc68e385b7acdbac513`](https://github.com/NixOS/nixpkgs/commit/0078bfc2ae01851207117fc68e385b7acdbac513) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0078bfc2ae01851207117fc68e385b7acdbac513..pull/442446/head))
Merge: [`b25369fcaada3a4ca441eb40722fb76ca62efcba`](https://github.com/NixOS/nixpkgs/commit/b25369fcaada3a4ca441eb40722fb76ca62efcba)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/17795447045

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qwen-code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qwen-code

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- qwen-code

---

Error logs: `x86_64-darwin`

qwen-code
<pre>npm error       | ^~~~~~~~~~~~~~~~~~~~~~
npm error /nix/store/ha64ikws19bqb6s08qcmv6ybqjza3gki-nodejs-22.19.0-source/src/node.h:1262:3: note: expanded from macro &#x27;NODE_MODULE&#x27;
npm error  1262 |   NODE_MODULE_X(modname, regfunc, NULL, 0)  // NOLINT (readability/null_usage)
npm error       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/store/ha64ikws19bqb6s08qcmv6ybqjza3gki-nodejs-22.19.0-source/src/node.h:1228:7: note: expanded from macro &#x27;NODE_MODULE_X&#x27;
npm error  1228 |       (node::addon_register_func) (regfunc),                          \
npm error       |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error 3 warnings and 1 error generated.
npm error make: *** [pty.target.mk:124: Release/obj.target/pty/src/unix/pty.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/xgqkmyswq6s9jbdhvx6x8ix2jkj0jbip-nodejs-22.19.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/xgqkmyswq6s9jbdhvx6x8ix2jkj0jbip-nodejs-22.19.0/bin/node&quot; &quot;/nix/store/xgqkmyswq6s9jbdhvx6x8ix2jkj0jbip-nodejs-22.19.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-build-qwen-code-0.0.11.drv-9911-2791541879/source/node_modules/node-pty
npm error gyp ERR! node -v v22.19.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/d4sk7bvldgw2j92hg8rs4xdm8zvf3n0m-qwen-code-0.0.11-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- qwen-code

---

Error logs: `aarch64-darwin`

qwen-code
<pre>npm error       | ^~~~~~~~~~~~~~~~~~~~~~
npm error /nix/store/rmms24dkf1z5fdj2lfx9ln79r8lkm2aq-nodejs-22.19.0-source/src/node.h:1262:3: note: expanded from macro &#x27;NODE_MODULE&#x27;
npm error  1262 |   NODE_MODULE_X(modname, regfunc, NULL, 0)  // NOLINT (readability/null_usage)
npm error       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/store/rmms24dkf1z5fdj2lfx9ln79r8lkm2aq-nodejs-22.19.0-source/src/node.h:1228:7: note: expanded from macro &#x27;NODE_MODULE_X&#x27;
npm error  1228 |       (node::addon_register_func) (regfunc),                          \
npm error       |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error 3 warnings and 1 error generated.
npm error make: *** [pty.target.mk:124: Release/obj.target/pty/src/unix/pty.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/3scj3c1qxh5iclf8jy5hbl9pki40y77n-nodejs-22.19.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/3scj3c1qxh5iclf8jy5hbl9pki40y77n-nodejs-22.19.0/bin/node&quot; &quot;/nix/store/3scj3c1qxh5iclf8jy5hbl9pki40y77n-nodejs-22.19.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-build-qwen-code-0.0.11.drv-5132-717482643/source/node_modules/node-pty
npm error gyp ERR! node -v v22.19.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/d4sk7bvldgw2j92hg8rs4xdm8zvf3n0m-qwen-code-0.0.11-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
