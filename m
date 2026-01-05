From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inshellisense: do not build against nodejs 24
Date: Mon, 05 Jan 2026 02:32:15 +0000
Message-ID: <476561.c3708738830@nixpkgs.nixlore.dev>
In-Reply-To: <476561@nixpkgs.nixlore.dev>
References: <476561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476561#issuecomment-3708738830
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476561`
Commit: [`09686bdce28bbf57c9117230bf4c4fb3ef5e53fe`](https://github.com/NixOS/nixpkgs/commit/09686bdce28bbf57c9117230bf4c4fb3ef5e53fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09686bdce28bbf57c9117230bf4c4fb3ef5e53fe..pull/476561/head))
Merge: [`3cbd6d3d3a07c661af93e86b10e731bf216418cc`](https://github.com/NixOS/nixpkgs/commit/3cbd6d3d3a07c661af93e86b10e731bf216418cc)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20703236297

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476561-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s1kcz81vr8rbrj2zcsxh65s693x0lqcn-inshellisense-0.0.1-rc.21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476561-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3rjrxfvp53qw9kzhyddfaryqj6qabris-inshellisense-0.0.1-rc.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inshellisense

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inshellisense

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- inshellisense

---

Error logs: `x86_64-darwin`

inshellisense
<pre>npm error   136 |     struct kevent change = {0};
npm error       |                              ^
npm error ../src/unix/pty.cc:156:31: warning: missing field &#x27;filter&#x27; initializer [-Wmissing-field-initializers]
npm error   156 |       struct kevent event = {0};
npm error       |                               ^
npm error ../src/unix/pty.cc:478:13: error: use of undeclared identifier &#x27;openpty&#x27;
npm error   478 |   int ret = openpty(&amp;master, &amp;slave, nullptr, NULL, static_cast&lt;winsize*&gt;(&amp;winp));
npm error       |             ^~~~~~~
npm error 2 warnings and 1 error generated.
npm error make: *** [pty.target.mk:127: Release/obj.target/pty/src/unix/pty.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/wnvypvf376m0nrh3krh3mdkv6597lkj0-nodejs-20.19.6/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:209:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/wnvypvf376m0nrh3krh3mdkv6597lkj0-nodejs-20.19.6/bin/node&quot; &quot;/nix/store/wnvypvf376m0nrh3krh3mdkv6597lkj0-nodejs-20.19.6/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-8619-2348433444/source/node_modules/@homebridge/node-pty-prebuilt-multiarch
npm error gyp ERR! node -v v20.19.6
npm error gyp ERR! node-gyp -v v10.1.0
npm error gyp ERR! not ok
npm error A complete log of this run can be found in: /nix/build/nix-8619-2348433444/cache/_logs/2026-01-05T02_31_16_935Z-debug-0.log</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- inshellisense

---

Error logs: `aarch64-darwin`

inshellisense
<pre>npm error In file included from /nix/store/xw4nq1b7b2lnsbx7gbjljdyl2h8b7s7v-nodejs-20.19.6-source/deps/v8/include/v8-array-buffer.h:13:
npm error In file included from /nix/store/xw4nq1b7b2lnsbx7gbjljdyl2h8b7s7v-nodejs-20.19.6-source/deps/v8/include/v8-object.h:10:
npm error /nix/store/xw4nq1b7b2lnsbx7gbjljdyl2h8b7s7v-nodejs-20.19.6-source/deps/v8/include/v8-persistent-handle.h:526:37: warning: cast from &#x27;typename WeakCallbackInfo&lt;Nan::ObjectWrap&gt;::Callback&#x27; (aka &#x27;void (*)(const WeakCallbackInfo&lt;Nan::ObjectWrap&gt; &amp;)&#x27;) to &#x27;Callback&#x27; (aka &#x27;void (*)(const WeakCallbackInfo&lt;void&gt; &amp;)&#x27;) converts to incompatible function type [-Wcast-function-type-mismatch]
npm error   526 |                          parameter, reinterpret_cast&lt;Callback&gt;(callback), type);
npm error       |                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error ../../../../../../nan/nan_object_wrap.h:64:50: note: in instantiation of function template specialization &#x27;v8::PersistentBase&lt;v8::Object&gt;::SetWeak&lt;Nan::ObjectWrap&gt;&#x27; requested here
npm error    64 |     persistent().v8::PersistentBase&lt;v8::Object&gt;::SetWeak(
npm error       |                                                  ^
npm error 6 warnings and 1 error generated.
npm error make: *** [pty.target.mk:124: Release/obj.target/pty/src/unix/pty.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/4zsj5qcmdgbs33fcgzm6v2h4bv4zz7p4-nodejs-20.19.6/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:209:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/4zsj5qcmdgbs33fcgzm6v2h4bv4zz7p4-nodejs-20.19.6/bin/node&quot; &quot;/nix/store/4zsj5qcmdgbs33fcgzm6v2h4bv4zz7p4-nodejs-20.19.6/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-4603-3234015143/source/node_modules/@microsoft/tui-test/node_modules/@homebridge/node-pty-prebuilt-multiarch
npm error gyp ERR! node -v v20.19.6
npm error gyp ERR! node-gyp -v v10.1.0
npm error gyp ERR! not ok
npm error A complete log of this run can be found in: /nix/build/nix-4603-3234015143/cache/_logs/2026-01-05T02_31_15_280Z-debug-0.log</pre>
