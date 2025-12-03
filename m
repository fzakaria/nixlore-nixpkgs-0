From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] nest-cli: 11.0.11 -> 11.0.14
Date: Wed, 03 Dec 2025 05:11:37 +0000
Message-ID: <467373.c3605116288@nixpkgs.nixlore.dev>
In-Reply-To: <467373@nixpkgs.nixlore.dev>
References: <467373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467373#issuecomment-3605116288
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467373`
Commit: [`15561420f4f4a85e2e87b3f7f58bf8ec25b13c59`](https://github.com/NixOS/nixpkgs/commit/15561420f4f4a85e2e87b3f7f58bf8ec25b13c59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15561420f4f4a85e2e87b3f7f58bf8ec25b13c59..pull/467373/head))
Merge: [`b607aa4765fd616251c8f0a6f991e8f26e84e637`](https://github.com/NixOS/nixpkgs/commit/b607aa4765fd616251c8f0a6f991e8f26e84e637)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/19882963420

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nest-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nest-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nest-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nest-cli

---

Error logs: `aarch64-darwin`

nest-cli
<pre>npm error In file included from ../binding.cc:1:
npm error /nix/build/nix-7814-3911762036/source/node_modules/node-addon-api/napi.h:911:39: error: in-class initializer for static data member is not a constant expression
npm error   911 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                       ^                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/build/nix-7814-3911762036/source/node_modules/node-addon-api/napi.h:911:60: note: integer value -1 is outside the valid range of values [0, 15] for the enumeration type &#x27;napi_typedarray_type&#x27;
npm error   911 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                                            ^
npm error 1 error generated.
npm error make: *** [nice_napi.target.mk:125: Release/obj.target/nice_napi/binding.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/bin/node&quot; &quot;/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-7814-3911762036/source/node_modules/nice-napi
npm error gyp ERR! node -v v22.21.1
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/5bf1l67w1bnqln8gzmd5rny58h5758qn-nest-cli-11.0.14-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
