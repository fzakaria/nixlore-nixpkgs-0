From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: 16.32.0 -> 18.7.0
Date: Tue, 14 Apr 2026 17:28:18 +0000
Message-ID: <502838.c4245881971@nixpkgs.nixlore.dev>
In-Reply-To: <502838@nixpkgs.nixlore.dev>
References: <502838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502838#issuecomment-4245881971
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502838`
Commit: `3a9fd5e390d88600a3ea7702102e8573a4f7ba6e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eas-cli

---
### `aarch64-linux`

  :x: 1 package failed to build:

- eas-cli

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- eas-cli

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- eas-cli

---

Error logs: `aarch64-linux`

eas-cli
<pre>➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! find Python **********************************************************
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! find Python
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! configure error
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! stack Error: Could not find any Python installation to use
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! stack at PythonFinder.fail (/build/source/node_modules/node-gyp/lib/find-python.js:300:11)
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! stack at PythonFinder.findPython (/build/source/node_modules/node-gyp/lib/find-python.js:160:17)
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! stack at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! stack at async configure (/build/source/node_modules/node-gyp/lib/configure.js:27:18)
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! stack at async run (/build/source/node_modules/node-gyp/bin/node-gyp.js:81:18)
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! System Linux 6.18.21
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! command &quot;/nix/store/zjyl82b0q026c948y3sbhghgkbiafnqz-nodejs-slim-24.14.0/bin/node&quot; &quot;/build/source/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! cwd /build/source/node_modules/utf-8-validate
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! node -v v24.14.0
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! node-gyp -v v12.2.0
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! $npm_package_name utf-8-validate
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! $npm_package_version 5.0.3
➤ YN0000: │ utf-8-validate@npm:5.0.3 STDERR gyp ERR! not ok
➤ YN0009: │ utf-8-validate@npm:5.0.3 couldn&#x27;t be built successfully (exit code 1, logs can be found here: /build/xfs-c4843e6c/build.log)
➤ YN0000: └ Completed in 1s 738ms
➤ YN0000: · Failed with errors in 4s 444ms</pre>

---

Error logs: `aarch64-darwin`

eas-cli
<pre>➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! find Python **********************************************************
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! find Python
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! configure error
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! stack Error: Could not find any Python installation to use
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! stack at PythonFinder.fail (/nix/var/nix/builds/nix-7191-1722277048/source/node_modules/node-gyp/lib/find-python.js:300:11)
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! stack at PythonFinder.findPython (/nix/var/nix/builds/nix-7191-1722277048/source/node_modules/node-gyp/lib/find-python.js:160:17)
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! stack at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! stack at async configure (/nix/var/nix/builds/nix-7191-1722277048/source/node_modules/node-gyp/lib/configure.js:27:18)
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! stack at async run (/nix/var/nix/builds/nix-7191-1722277048/source/node_modules/node-gyp/bin/node-gyp.js:81:18)
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! System Darwin 24.6.0
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! command &quot;/nix/store/z05gk72w5i2d4as6kdx338q4c1jy5y1f-nodejs-slim-24.14.0/bin/node&quot; &quot;/nix/var/nix/builds/nix-7191-1722277048/source/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! cwd /nix/var/nix/builds/nix-7191-1722277048/source/node_modules/bufferutil
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! node -v v24.14.0
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! node-gyp -v v12.2.0
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! $npm_package_name bufferutil
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! $npm_package_version 4.0.2
➤ YN0000: │ bufferutil@npm:4.0.2 STDERR gyp ERR! not ok
➤ YN0009: │ bufferutil@npm:4.0.2 couldn&#x27;t be built successfully (exit code 1, logs can be found here: /nix/var/nix/builds/nix-7191-1722277048/xfs-f91000d1/build.log)
➤ YN0000: └ Completed in 1s 530ms
➤ YN0000: · Failed with errors in 2s 167ms</pre>
