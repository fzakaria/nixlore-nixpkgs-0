From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Fri, 31 Jul 2026 19:33:37 +0000
Message-ID: <442904.c5146738564@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#issuecomment-5146738564
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately I'm still getting the same error:

log
```
portmaster-ui> npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
portmaster-ui> npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
portmaster-ui> npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
portmaster-ui> npm error code 1
portmaster-ui> npm error path /build/source/desktop/angular/node_modules/nice-napi
portmaster-ui> npm error command failed
portmaster-ui> npm error command sh -c node-gyp-build
portmaster-ui> npm error gyp info it worked if it ends with ok
portmaster-ui> npm error gyp info using node-gyp@9.4.1
portmaster-ui> npm error gyp info using node@24.18.0 | linux | arm64
portmaster-ui> npm error (node:1751) [DEP0060] DeprecationWarning: The `util._extend` API is deprecated. Please use Object.assign() instead.
portmaster-ui> npm error (Use `node --trace-deprecation ...` to show where the warning was created)
portmaster-ui> npm error gyp info find Python using Python version 3.14.6 found at "/nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6/bin/python3"
portmaster-ui> npm error gyp info spawn /nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6/bin/python3
portmaster-ui> npm error gyp info spawn args [
portmaster-ui> npm error gyp info spawn args   '/build/source/desktop/angular/node_modules/node-gyp/gyp/gyp_main.py',
portmaster-ui> npm error gyp info spawn args   'binding.gyp',
portmaster-ui> npm error gyp info spawn args   '-f',
portmaster-ui> npm error gyp info spawn args   'make',
portmaster-ui> npm error gyp info spawn args   '-I',
portmaster-ui> npm error gyp info spawn args   '/build/source/desktop/angular/node_modules/nice-napi/build/config.gypi',
portmaster-ui> npm error gyp info spawn args   '-I',
portmaster-ui> npm error gyp info spawn args   '/build/source/desktop/angular/node_modules/node-gyp/addon.gypi',
portmaster-ui> npm error gyp info spawn args   '-I',
portmaster-ui> npm error gyp info spawn args   '/nix/store/fr7hq5y6cs4svy9vpv5bpv1j88prj92m-nodejs-24.18.0-source/include/node/common.gypi',
portmaster-ui> npm error gyp info spawn args   '-Dlibrary=shared_library',
portmaster-ui> npm error gyp info spawn args   '-Dvisibility=default',
portmaster-ui> npm error gyp info spawn args   '-Dnode_root_dir=/nix/store/fr7hq5y6cs4svy9vpv5bpv1j88prj92m-nodejs-24.18.0-source',
portmaster-ui> npm error gyp info spawn args   '-Dnode_gyp_dir=/build/source/desktop/angular/node_modules/node-gyp',
portmaster-ui> npm error gyp info spawn args   '-Dnode_lib_file=/nix/store/fr7hq5y6cs4svy9vpv5bpv1j88prj92m-nodejs-24.18.0-source/$(Configuration)/node.lib',
portmaster-ui> npm error gyp info spawn args   '-Dmodule_root_dir=/build/source/desktop/angular/node_modules/nice-napi',
portmaster-ui> npm error gyp info spawn args   '-Dnode_engine=v8',
portmaster-ui> npm error gyp info spawn args   '--depth=.',
portmaster-ui> npm error gyp info spawn args   '--no-parallel',
portmaster-ui> npm error gyp info spawn args   '--generator-output',
portmaster-ui> npm error gyp info spawn args   'build',
portmaster-ui> npm error gyp info spawn args   '-Goutput_dir=.'
portmaster-ui> npm error gyp info spawn args ]
portmaster-ui> npm error Traceback (most recent call last):
portmaster-ui> npm error   File "/build/source/desktop/angular/node_modules/node-gyp/gyp/gyp_main.py", line 42, in <module>
portmaster-ui> npm error     import gyp  # noqa: E402
portmaster-ui> npm error     ^^^^^^^^^^
portmaster-ui> npm error   File "/build/source/desktop/angular/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 9, in <module>
portmaster-ui> npm error     import gyp.input
portmaster-ui> npm error   File "/build/source/desktop/angular/node_modules/node-gyp/gyp/pylib/gyp/input.py", line 19, in <module>
portmaster-ui> npm error     from distutils.version import StrictVersion
portmaster-ui> npm error ModuleNotFoundError: No module named 'distutils'
portmaster-ui> npm error gyp ERR! configure error 
portmaster-ui> npm error gyp ERR! stack Error: `gyp` failed with exit code: 1
portmaster-ui> npm error gyp ERR! stack     at ChildProcess.onCpExit (/build/source/desktop/angular/node_modules/node-gyp/lib/configure.js:325:16)
portmaster-ui> npm error gyp ERR! stack     at ChildProcess.emit (node:events:509:28)
portmaster-ui> npm error gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:295:12)
portmaster-ui> npm error gyp ERR! System Linux 7.1.5
portmaster-ui> npm error gyp ERR! command "/nix/store/yi2d9d54ky0bkgy89gc723ycga2f42qk-nodejs-slim-24.18.0/bin/node" "/build/source/desktop/angular/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
portmaster-ui> npm error gyp ERR! cwd /build/source/desktop/angular/node_modules/nice-napi
portmaster-ui> npm error gyp ERR! node -v v24.18.0
portmaster-ui> npm error gyp ERR! node-gyp -v v9.4.1
portmaster-ui> npm error gyp ERR! not ok
portmaster-ui> npm error Log files were not written due to an error writing to the directory: /nix/store/mqh9admlj7b6bkqiqw7wxg2lv7ib2azj-portmaster-ui-2.2.1-npm-deps/_logs
portmaster-ui> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
error: builder for '/nix/store/100sx54c2is54ckh940d1q26l9ar89wn-portmaster-ui-2.2.1.drv' failed with exit code 1;
```
aside from that I would close my previous review comments because those have been resolved but I can't for some reason :3
