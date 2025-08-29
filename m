From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: fix darwin build, drop node-pty
Date: Fri, 29 Aug 2025 13:47:03 +0000
Message-ID: <438157.c3237103467@nixpkgs.nixlore.dev>
In-Reply-To: <438157@nixpkgs.nixlore.dev>
References: <438157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438157#issuecomment-3237103467
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438157`
Commit: `3886ee2adb178a542c12da521d9307a7bad8cd51`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- gemini-cli

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gemini-cli

---

Error logs: `x86_64-darwin`

gemini-cli
<pre>npm error In file included from /nix/store/nglvyi8044q98s2pmyx5ynrr7g4jifip-nodejs-20.19.4-source/deps/v8/include/v8-object.h:10:
npm error /nix/store/nglvyi8044q98s2pmyx5ynrr7g4jifip-nodejs-20.19.4-source/deps/v8/include/v8-persistent-handle.h:526:37: warning: cast from 'typename WeakCallbackInfo<ObjectWrap>::Callback' (aka 'void (*)(const WeakCallbackInfo<ObjectWrap> &)') to 'Callback' (aka 'void (*)(const WeakCallbackInfo<void> &)') converts to incompatible function type [-Wcast-function-type-mismatch]
npm error   526 |                          parameter, reinterpret_cast<Callback>(callback), type);
npm error       |                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error ../../nan/nan_object_wrap.h:64:50: note: in instantiation of function template specialization 'v8::PersistentBase<v8::Object>::SetWeak<Nan::ObjectWrap>' requested here
npm error    64 |     persistent().v8::PersistentBase<v8::Object>::SetWeak(
npm error       |                                                  ^
npm error 5 warnings and 1 error generated.
npm error make: *** [pty.target.mk:124: Release/obj.target/pty/src/unix/pty.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/n01d0j102746n1n8ybimkiz29lm7vhsr-nodejs-20.19.4/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:209:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command "/nix/store/n01d0j102746n1n8ybimkiz29lm7vhsr-nodejs-20.19.4/bin/node" "/nix/store/n01d0j102746n1n8ybimkiz29lm7vhsr-nodejs-20.19.4/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
npm error gyp ERR! cwd /nix/var/nix/builds/nix-build-gemini-cli-0.2.1.drv-1/b/source/node_modules/node-pty
npm error gyp ERR! node -v v20.19.4
npm error gyp ERR! node-gyp -v v10.1.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/x2s3kkjp3jfmqzbhh776zbqp7nvsdvyd-gemini-cli-0.2.1-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

---

Error logs: `aarch64-darwin`

gemini-cli
<pre>npm error In file included from /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/deps/v8/include/v8-object.h:10:
npm error /nix/store/xbd053jw1hw6ynjx52j7fc57rzx5b6y8-nodejs-20.19.4-source/deps/v8/include/v8-persistent-handle.h:526:37: warning: cast from 'typename WeakCallbackInfo<ObjectWrap>::Callback' (aka 'void (*)(const WeakCallbackInfo<ObjectWrap> &)') to 'Callback' (aka 'void (*)(const WeakCallbackInfo<void> &)') converts to incompatible function type [-Wcast-function-type-mismatch]
npm error   526 |                          parameter, reinterpret_cast<Callback>(callback), type);
npm error       |                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error ../../nan/nan_object_wrap.h:64:50: note: in instantiation of function template specialization 'v8::PersistentBase<v8::Object>::SetWeak<Nan::ObjectWrap>' requested here
npm error    64 |     persistent().v8::PersistentBase<v8::Object>::SetWeak(
npm error       |                                                  ^
npm error 5 warnings and 1 error generated.
npm error make: *** [pty.target.mk:124: Release/obj.target/pty/src/unix/pty.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/h498bf8iiv260ysmfslql4b1p8v3jvk2-nodejs-20.19.4/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:209:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command "/nix/store/h498bf8iiv260ysmfslql4b1p8v3jvk2-nodejs-20.19.4/bin/node" "/nix/store/h498bf8iiv260ysmfslql4b1p8v3jvk2-nodejs-20.19.4/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
npm error gyp ERR! cwd /nix/var/nix/builds/nix-build-gemini-cli-0.2.1.drv-0/b/source/node_modules/node-pty
npm error gyp ERR! node -v v20.19.4
npm error gyp ERR! node-gyp -v v10.1.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/x2s3kkjp3jfmqzbhh776zbqp7nvsdvyd-gemini-cli-0.2.1-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
