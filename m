From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: joplin-desktop
Date: Sat, 11 Oct 2025 06:18:29 +0000
Message-ID: <450249.c3392969277@nixpkgs.nixlore.dev>
In-Reply-To: <450249@nixpkgs.nixlore.dev>
References: <450249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450249#issuecomment-3392969277
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```npm error warning: libtool: archive library: Release/nothing.a the table of contents is empty (no object file members in the library define global symbols)
npm error In file included from ../src/backup.cc:2:
npm error /nix/var/nix/builds/nix-23998-1808203081/source/node_modules/node-addon-api/napi.h:1147:39: error: in-class initializer for static data member is not a constant expression
npm error  1147 |     static const napi_typedarray_type unknown_array_type = static_cast<napi_typedarray_type>(-1);
npm error       |                                       ^                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/var/nix/builds/nix-23998-1808203081/source/node_modules/node-addon-api/napi.h:1147:60: note: integer value -1 is outside the valid range of values [0, 15] for the enumeration type 'napi_typedarray_type'
npm error  1147 |     static const napi_typedarray_type unknown_array_type = static_cast<napi_typedarray_type>(-1);
npm error       |                                                            ^
npm error ../src/backup.cc:182:9: warning: unused variable 'status' [-Wunused-variable]
npm error   182 |     int status = napi_create_async_work(
npm error       |         ^~~~~~
npm error ../src/backup.cc:255:5: warning: unused variable 'status' [-Wunused-variable]
npm error   255 |     BACKUP_BEGIN(Step);
npm error       |     ^~~~~~~~~~~~~~~~~~
npm error ../src/macros.h:185:9: note: expanded from macro 'BACKUP_BEGIN'
npm error   185 |     int status = napi_create_async_work(                                       \
npm error       |         ^~~~~~
npm error ../src/backup.cc:322:5: warning: unused variable 'status' [-Wunused-variable]
npm error   322 |     BACKUP_BEGIN(Finish);
npm error       |     ^~~~~~~~~~~~~~~~~~~~
npm error ../src/macros.h:185:9: note: expanded from macro 'BACKUP_BEGIN'
npm error   185 |     int status = napi_create_async_work(                                       \
npm error       |         ^~~~~~
npm error 3 warnings and 1 error generated.
npm error make: *** [node_sqlite3.target.mk:151: Release/obj.target/node_sqlite3/src/backup.o] Error 1
npm error gyp ERR! build error 
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/7hnbd3z2flnqh17fh3sbk0srpn6zvzck-nodejs-22.19.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command "/nix/store/7hnbd3z2flnqh17fh3sbk0srpn6zvzck-nodejs-22.19.0/bin/node" "/nix/store/7hnbd3z2flnqh17fh3sbk0srpn6zvzck-nodejs-22.19.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "build" "--fallback-to-build" "--module=/nix/var/nix/builds/nix-23998-1808203081/source/node_modules/sqlite3/lib/binding/napi-v6-darwin-unknown-arm64/node_sqlite3.node" "--module_name=node_sqlite3" "--module_path=/nix/var/nix/builds/nix-23998-1808203081/source/node_modules/sqlite3/lib/binding/napi-v6-darwin-unknown-arm64" "--napi_version=10" "--node_abi_napi=napi" "--napi_build_version=6" "--node_napi_label=napi-v6"
npm error gyp ERR! cwd /nix/var/nix/builds/nix-23998-1808203081/source/node_modules/sqlite3
npm error gyp ERR! node -v v22.19.0
```
