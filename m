From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.0.14 -> 0.1.0
Date: Tue, 28 Oct 2025 12:02:52 +0000
Message-ID: <456432.c3456130303@nixpkgs.nixlore.dev>
In-Reply-To: <456432@nixpkgs.nixlore.dev>
References: <456432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456432#issuecomment-3456130303
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456432`
Commit: [`d8162d0787acfe2fc2a6b4fdb31e406c0e0f2937`](https://github.com/NixOS/nixpkgs/commit/d8162d0787acfe2fc2a6b4fdb31e406c0e0f2937) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8162d0787acfe2fc2a6b4fdb31e406c0e0f2937..pull/456432/head))
Merge: [`b1e71410cc54216bdc763c517db1298f0e1160d3`](https://github.com/NixOS/nixpkgs/commit/b1e71410cc54216bdc763c517db1298f0e1160d3)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/18873870174

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qwen-code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qwen-code

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- qwen-code

---

Error logs: `x86_64-darwin`

qwen-code
<pre>npm error In file included from ../src/async.cc:4:
npm error ../../node-addon-api/napi.h:1147:39: error: in-class initializer for static data member is not a constant expression
npm error  1147 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                       ^                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error ../../node-addon-api/napi.h:1147:60: note: integer value -1 is outside the valid range of values [0, 15] for the enumeration type &#x27;napi_typedarray_type&#x27;
npm error  1147 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                                            ^
npm error 1 error generated.
npm error make: *** [keytar.target.mk:126: Release/obj.target/keytar/src/async.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot; &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-8028-3130379950/source/node_modules/keytar
npm error gyp ERR! node -v v22.20.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/x8gl77g0yqpfy88yfkw1105xl1jykp9f-qwen-code-0.1.0-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- qwen-code
