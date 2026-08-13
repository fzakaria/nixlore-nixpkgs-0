From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop: 6.2.2 -> 6.3.0
Date: Thu, 13 Aug 2026 11:43:33 +0000
Message-ID: <552245.c5279945751@nixpkgs.nixlore.dev>
In-Reply-To: <552245@nixpkgs.nixlore.dev>
References: <552245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552245#issuecomment-5279945751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 mattermost-desktop> npm error command sh -c node-gyp rebuild
  mattermost-desktop> npm error make: Entering directory '/nix/build/nix-5101-4080629575/source/node_modules/cf-prefs/build'
  mattermost-desktop> npm error   CC(target) Release/obj.target/nothing/node_modules/node-addon-api/nothing.o
  mattermost-desktop> npm error   LIBTOOL-STATIC Release/nothing.a
  mattermost-desktop> npm error   CXX(target) Release/obj.target/cf-prefs/preferences.o
  mattermost-desktop> npm error make: Leaving directory '/nix/build/nix-5101-4080629575/source/node_modules/cf-prefs/build'
  mattermost-desktop> npm error gyp info it worked if it ends with ok
  mattermost-desktop> npm error gyp info using node-gyp@12.4.0
  mattermost-desktop> npm error gyp info using node@24.19.0 | darwin | arm64
  mattermost-desktop> npm error gyp info find Python using Python version 3.14.7 found at "/nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7/bin/python3"
  mattermost-desktop> npm error gyp info spawn /nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7/bin/python3
  mattermost-desktop> npm error gyp info spawn args [
  mattermost-desktop> npm error gyp info spawn args '/nix/store/zp923as888r1i191lk8iqgsvynm964g4-nodejs-slim-24.19.0-npm/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
  mattermost-desktop> npm error gyp info spawn args 'binding.gyp',
  mattermost-desktop> npm error gyp info spawn args '-f',
  mattermost-desktop> npm error gyp info spawn args 'make',
  mattermost-desktop> npm error gyp info spawn args '-I',
  mattermost-desktop> npm error gyp info spawn args '/nix/build/nix-5101-4080629575/source/node_modules/cf-prefs/build/config.gypi',
  mattermost-desktop> npm error gyp info spawn args '-I',
  mattermost-desktop> npm error gyp info spawn args '/nix/store/zp923as888r1i191lk8iqgsvynm964g4-nodejs-slim-24.19.0-npm/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
  mattermost-desktop> npm error gyp info spawn args '-I',
  mattermost-desktop> npm error gyp info spawn args '/nix/store/637qhvx9jzjs6mn1377f70j997b4q788-nodejs-24.19.0-source/include/node/common.gypi',
  mattermost-desktop> npm error gyp info spawn args '-Dlibrary=shared_library',
  mattermost-desktop> npm error gyp info spawn args '-Dvisibility=default',
  mattermost-desktop> npm error gyp info spawn args '-Dnode_root_dir=/nix/store/637qhvx9jzjs6mn1377f70j997b4q788-nodejs-24.19.0-source',
  mattermost-desktop> npm error gyp info spawn args '-Dnode_gyp_dir=/nix/store/zp923as888r1i191lk8iqgsvynm964g4-nodejs-slim-24.19.0-npm/lib/node_modules/npm/node_modules/node-gyp',
  mattermost-desktop> npm error gyp info spawn args '-Dnode_lib_file=/nix/store/637qhvx9jzjs6mn1377f70j997b4q788-nodejs-24.19.0-source/$(Configuration)/node.lib',
  mattermost-desktop> npm error gyp info spawn args '-Dmodule_root_dir=/nix/build/nix-5101-4080629575/source/node_modules/cf-prefs',
  mattermost-desktop> npm error gyp info spawn args '-Dnode_engine=v8',
  mattermost-desktop> npm error gyp info spawn args '--depth=.',
  mattermost-desktop> npm error gyp info spawn args '--no-parallel',
  mattermost-desktop> npm error gyp info spawn args '--generator-output',
  mattermost-desktop> npm error gyp info spawn args 'build',
  mattermost-desktop> npm error gyp info spawn args '-Goutput_dir=.'
  mattermost-desktop> npm error gyp info spawn args ]
  mattermost-desktop> npm error gyp info spawn make
  mattermost-desktop> npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
  mattermost-desktop> npm error warning: libtool: archive library: Release/nothing.a the table of contents is empty (no object file members in the library define global symbols)
  mattermost-desktop> npm error In file included from ../preferences.mm:1:
  mattermost-desktop> npm error /nix/build/nix-5101-4080629575/source/node_modules/cf-prefs/node_modules/node-addon-api/napi.h:911:39: error: in-class initializer for static data member is not a constant expression
  mattermost-desktop> npm error   911 |     static const napi_typedarray_type unknown_array_type = static_cast<napi_typedarray_type>(-1);
  mattermost-desktop> npm error       |                                       ^                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  mattermost-desktop> npm error /nix/build/nix-5101-4080629575/source/node_modules/cf-prefs/node_modules/node-addon-api/napi.h:911:60: note: integer value -1 is outside the valid range of values [0, 15] for the enumeration type 'napi_typedarray_type'
  mattermost-desktop> npm error   911 |     static const napi_typedarray_type unknown_array_type = static_cast<napi_typedarray_type>(-1);
  mattermost-desktop> npm error       |                                                            ^
  mattermost-desktop> npm error 1 error generated.
  mattermost-desktop> npm error make: *** [cf-prefs.target.mk:129: Release/obj.target/cf-prefs/preferences.o] Error 1
  mattermost-desktop> npm error gyp ERR! build error
  mattermost-desktop> npm error gyp ERR! stack Error: `make` failed with exit code: 2
  mattermost-desktop> npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/zp923as888r1i191lk8iqgsvynm964g4-nodejs-slim-24.19.0-npm/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
  mattermost-desktop> npm error gyp ERR! System Darwin 25.5.0
  mattermost-desktop> npm error gyp ERR! command "/nix/store/r8aiprpyml1kxbkdf4zs8ji7faxrsbdb-nodejs-slim-24.19.0/bin/node" "/nix/store/zp923as888r1i191lk8iqgsvynm964g4-nodejs-slim-24.19.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
  mattermost-desktop> npm error gyp ERR! cwd /nix/build/nix-5101-4080629575/source/node_modules/cf-prefs
  mattermost-desktop> npm error gyp ERR! node -v v24.19.0
  mattermost-desktop> npm error gyp ERR! node-gyp -v v12.4.0
  mattermost-desktop> npm error gyp ERR! $npm_package_name cf-prefs
  mattermost-desktop> npm error gyp ERR! $npm_package_version 2.0.1
  mattermost-desktop> npm error gyp ERR! not ok
  mattermost-desktop> npm error A complete log of this run can be found in: /nix/build/nix-5101-4080629575/cache/_logs/2026-08-13T11_23_15_965Z-debug-0.log
  error: Cannot build '/nix/store/dy0x9dhrfv9dj9y6wdzk1wz0087c62il-mattermost-desktop-6.3.0.drv'.
```
