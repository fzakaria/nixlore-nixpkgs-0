From: "kivikakk" <kivikakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: fix build
Date: Tue, 21 Apr 2026 07:14:03 +0000
Message-ID: <512001.c4286592893@nixpkgs.nixlore.dev>
In-Reply-To: <512001@nixpkgs.nixlore.dev>
References: <512001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512001#issuecomment-4286592893
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512001`
Commit: `4688e7277b3f8d5b5a1c1e237aeae803c68ce21a`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitlab-duo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitlab-duo

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- gitlab-duo

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- gitlab-duo

---

Error logs: `x86_64-darwin`

gitlab-duo
<pre>npm error /nix/var/nix/builds/nix-41408-336073484/source/node_modules/deasync/node_modules/node-addon-api/napi.h:806:39: error: in-class initializer for static data member is not a constant expression
npm error   806 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                       ^                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/var/nix/builds/nix-41408-336073484/source/node_modules/deasync/node_modules/node-addon-api/napi.h:806:60: note: integer value -1 is outside the valid range of values [0, 15] for the enumeration type &#x27;napi_typedarray_type&#x27;
npm error   806 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                                            ^
npm error 1 error generated.
npm error make: *** [deasync.target.mk:122: Release/obj.target/deasync/src/deasync.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/vh19ghg2bfz5h9ijcd43ax2kqc07xihr-nodejs-slim-22.22.2-npm/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 25.3.0
npm error gyp ERR! command &quot;/nix/store/6yaxcipap0li8zlngj6z4ia9s9fn9dnz-nodejs-slim-22.22.2/bin/node&quot; &quot;/nix/store/vh19ghg2bfz5h9ijcd43ax2kqc07xihr-nodejs-slim-22.22.2-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/var/nix/builds/nix-41408-336073484/source/node_modules/deasync
npm error gyp ERR! node -v v22.22.2
npm error gyp ERR! node-gyp -v v11.5.0
npm error gyp ERR! not ok
npm error Build failed
npm error Log files were not written due to an error writing to the directory: /nix/store/6qlixjragvy7hxrrsbnaam1zqy6x77ab-gitlab-duo-8.67.0-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
