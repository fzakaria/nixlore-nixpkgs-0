From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluesky-pds: 0.4.182 -> 0.4.188
Date: Sun, 02 Nov 2025 17:40:22 +0000
Message-ID: <457749.c3478136656@nixpkgs.nixlore.dev>
In-Reply-To: <457749@nixpkgs.nixlore.dev>
References: <457749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457749#issuecomment-3478136656
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457749`
Commit: [`0ff44ce050d7d466cc13cdf2191da44fc9efbb13`](https://github.com/NixOS/nixpkgs/commit/0ff44ce050d7d466cc13cdf2191da44fc9efbb13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ff44ce050d7d466cc13cdf2191da44fc9efbb13..pull/457749/head))
Merge: [`bed10ce9d7a40fa8de6d7bc047b37957795c0c67`](https://github.com/NixOS/nixpkgs/commit/bed10ce9d7a40fa8de6d7bc047b37957795c0c67)

Logs: https://github.com/t4ccer/nixpkgs-review-gha/actions/runs/19015726467

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bluesky-pds
- bluesky-pdsadmin

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bluesky-pds
- bluesky-pdsadmin

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- bluesky-pds

  :white_check_mark: 1 package built:

- bluesky-pdsadmin

---

Error logs: `x86_64-darwin`

bluesky-pds
<pre>                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ddvx7n1y63g4i9bg0bim3r4ick1cc8x9-python3-3.13.8/lib/python3.13/subprocess.py&quot;, line 1972, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: &#x27;libtool&#x27;
make: *** [deps/sqlite3.target.mk:242: Release/sqlite3.a] Error 1
rm ba23eeee118cd63e16015df367567cb043fed872.intermediate
make: Leaving directory &#x27;/nix/build/nix-37042-3003017851/source/service/node_modules/.pnpm/better-sqlite3@10.1.0/node_modules/better-sqlite3/build&#x27;
gyp ERR! build error
gyp ERR! stack Error: `make` failed with exit code: 2
gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
gyp ERR! System Darwin 24.6.0
gyp ERR! command &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot; &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot; &quot;--release&quot;
gyp ERR! cwd /nix/build/nix-37042-3003017851/source/service/node_modules/.pnpm/better-sqlite3@10.1.0/node_modules/better-sqlite3
gyp ERR! node -v v22.20.0
gyp ERR! node-gyp -v v11.2.0
gyp ERR! not ok
\</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- bluesky-pds

  :white_check_mark: 1 package built:

- bluesky-pdsadmin

---

Error logs: `aarch64-darwin`

bluesky-pds
<pre>                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/s7ik6dazn4nd2jdg9l36qf5q0z18sjyk-python3-3.13.8/lib/python3.13/subprocess.py&quot;, line 1972, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: &#x27;libtool&#x27;
make: *** [deps/sqlite3.target.mk:242: Release/sqlite3.a] Error 1
rm ba23eeee118cd63e16015df367567cb043fed872.intermediate
make: Leaving directory &#x27;/nix/build/nix-14309-3892957488/source/service/node_modules/.pnpm/better-sqlite3@10.1.0/node_modules/better-sqlite3/build&#x27;
gyp ERR! build error
gyp ERR! stack Error: `make` failed with exit code: 2
gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
gyp ERR! System Darwin 24.6.0
gyp ERR! command &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot; &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot; &quot;--release&quot;
gyp ERR! cwd /nix/build/nix-14309-3892957488/source/service/node_modules/.pnpm/better-sqlite3@10.1.0/node_modules/better-sqlite3
gyp ERR! node -v v22.20.0
gyp ERR! node-gyp -v v11.2.0
gyp ERR! not ok
\</pre>
