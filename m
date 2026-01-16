From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nest-cli: 11.0.14 -> 11.0.15
Date: Fri, 16 Jan 2026 02:24:43 +0000
Message-ID: <480561.c3757808857@nixpkgs.nixlore.dev>
In-Reply-To: <480561@nixpkgs.nixlore.dev>
References: <480561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480561#issuecomment-3757808857
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480561`
Commit: [`b809d537dbdd5d0bf95af9818d5460812f8b0d17`](https://github.com/NixOS/nixpkgs/commit/b809d537dbdd5d0bf95af9818d5460812f8b0d17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b809d537dbdd5d0bf95af9818d5460812f8b0d17..pull/480561/head))
Merge: [`4b1135f1c4d5cc5dfe7e1255dff9226282200a52`](https://github.com/NixOS/nixpkgs/commit/4b1135f1c4d5cc5dfe7e1255dff9226282200a52)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/21053174685

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nest-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nest-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nest-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nest-cli

---

Error logs: `aarch64-darwin`

nest-cli
<pre>npm error In file included from ../binding.cc:1:
npm error /nix/build/nix-9431-541504580/source/node_modules/node-addon-api/napi.h:911:39: error: in-class initializer for static data member is not a constant expression
npm error   911 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                       ^                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/build/nix-9431-541504580/source/node_modules/node-addon-api/napi.h:911:60: note: integer value -1 is outside the valid range of values [0, 15] for the enumeration type &#x27;napi_typedarray_type&#x27;
npm error   911 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                                            ^
npm error 1 error generated.
npm error make: *** [nice_napi.target.mk:125: Release/obj.target/nice_napi/binding.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node&quot; &quot;/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-9431-541504580/source/node_modules/nice-napi
npm error gyp ERR! node -v v22.21.1
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/qcr1b7xsnmizp3ivp30lqd45iwh7b981-nest-cli-11.0.15-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
