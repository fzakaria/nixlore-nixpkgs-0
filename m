From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] httptoolkit: 1.22.1 -> 1.24.4, httptoolkit-server: 1.23.0 -> 1.24.2
Date: Mon, 23 Mar 2026 10:13:55 +0000
Message-ID: <501914.c4109461990@nixpkgs.nixlore.dev>
In-Reply-To: <501914@nixpkgs.nixlore.dev>
References: <501914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501914#issuecomment-4109461990
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501914`
Commit: [`73e355149a0d640e099581cbd5e68e0884263b3a`](https://github.com/NixOS/nixpkgs/commit/73e355149a0d640e099581cbd5e68e0884263b3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73e355149a0d640e099581cbd5e68e0884263b3a..pull/501914/head))
Merge: [`2f4781733fae825bf1fe4109457b076e89567feb`](https://github.com/NixOS/nixpkgs/commit/2f4781733fae825bf1fe4109457b076e89567feb)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/23431726436

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- httptoolkit
- httptoolkit-server

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- httptoolkit
- httptoolkit-server

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- httptoolkit

  :white_check_mark: 1 package built:

- httptoolkit-server

---

Error logs: `x86_64-darwin`

httptoolkit
<pre>npm error                         ^^^^^^^^^^^^^^^^^^^
npm error     ...&lt;5 lines&gt;...
npm error                         gid, gids, uid, umask,
npm error                         ^^^^^^^^^^^^^^^^^^^^^^
npm error                         start_new_session, process_group)
npm error                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
npm error   File &quot;/nix/store/sasf8nrmgag3xrqy3z27f4pn9inb5f1p-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 1991, in _execute_child
npm error     raise child_exception_type(errno_num, err_msg, err_filename)
npm error FileNotFoundError: [Errno 2] No such file or directory: &#x27;xcodebuild&#x27;
npm error Error: `gyp` failed with exit code: 1
npm error     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-41407-1226665542/source/node_modules/@electron/node-gyp/lib/configure.js:317:18)
npm error     at ChildProcess.emit (node:events:519:28)
npm error     at ChildProcess._handle.onexit (node:internal/child_process:293:12)
npm error
npm error
npm error   ⨯ node-gyp failed to rebuild &#x27;/nix/build/nix-41407-1226665542/source/node_modules/registry-js&#x27;  failedTask=installAppDeps stackTrace=Error: node-gyp failed to rebuild &#x27;/nix/build/nix-41407-1226665542/source/node_modules/registry-js&#x27;
npm error     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-41407-1226665542/source/node_modules/@electron/rebuild/lib/module-type/node-gyp/node-gyp.js:121:24)
npm error     at ChildProcess.emit (node:events:519:28)
npm error     at ChildProcess._handle.onexit (node:internal/child_process:293:12)
npm error A complete log of this run can be found in: /nix/build/nix-41407-1226665542/cache/_logs/2026-03-23T10_13_07_615Z-debug-0.log</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- httptoolkit
- httptoolkit-server
