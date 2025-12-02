From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: 11.0.12 -> 11.0.14
Date: Tue, 02 Dec 2025 07:58:07 +0000
Message-ID: <466840.c3600714898@nixpkgs.nixlore.dev>
In-Reply-To: <466840@nixpkgs.nixlore.dev>
References: <466840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466840#issuecomment-3600714898
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466840`
Commit: [`7b4ce9c5faaff502556b9db8223bc7058b718718`](https://github.com/NixOS/nixpkgs/commit/7b4ce9c5faaff502556b9db8223bc7058b718718) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b4ce9c5faaff502556b9db8223bc7058b718718..pull/466840/head))
Merge: [`11de0b332a4bddf64e1cbd106d831f1531bd23ae`](https://github.com/NixOS/nixpkgs/commit/11de0b332a4bddf64e1cbd106d831f1531bd23ae)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/19851042945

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
npm error /nix/build/nix-11502-970787550/source/node_modules/node-addon-api/napi.h:911:39: error: in-class initializer for static data member is not a constant expression
npm error   911 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                       ^                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/build/nix-11502-970787550/source/node_modules/node-addon-api/napi.h:911:60: note: integer value -1 is outside the valid range of values [0, 15] for the enumeration type &#x27;napi_typedarray_type&#x27;
npm error   911 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                                            ^
npm error 1 error generated.
npm error make: *** [nice_napi.target.mk:125: Release/obj.target/nice_napi/binding.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/bin/node&quot; &quot;/nix/store/92igwjsd6av0pg8dvygirhdwahwq2sh7-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-11502-970787550/source/node_modules/nice-napi
npm error gyp ERR! node -v v22.21.1
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/5bf1l67w1bnqln8gzmd5rny58h5758qn-nest-cli-11.0.14-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
