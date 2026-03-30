From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typesense: 29.0 -> 30.2; python3Packages.typesense: 1.3.0 -> 2.0.0
Date: Mon, 30 Mar 2026 09:33:20 +0000
Message-ID: <503394.c4153595542@nixpkgs.nixlore.dev>
In-Reply-To: <503394@nixpkgs.nixlore.dev>
References: <503394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503394#issuecomment-4153595542
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#503394](https://github.com/NixOS/nixpkgs/pull/503394)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503394`
Commit: [`cdbe01c95e09cf3da173ebe43cd59c69c85306d2`](https://github.com/NixOS/nixpkgs/commit/cdbe01c95e09cf3da173ebe43cd59c69c85306d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cdbe01c95e09cf3da173ebe43cd59c69c85306d2..pull/503394/head))
Merge: [`1764b0f38937d274d8ce09572311e67f5558ff77`](https://github.com/NixOS/nixpkgs/commit/1764b0f38937d274d8ce09572311e67f5558ff77)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/23737423015

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.typesense
- python313Packages.typesense.dist
- python314Packages.typesense
- python314Packages.typesense.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.typesense
- python313Packages.typesense.dist
- python314Packages.typesense
- python314Packages.typesense.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.typesense
- python313Packages.typesense.dist
- python314Packages.typesense
- python314Packages.typesense.dist

---

Error logs: `x86_64-darwin`

python313Packages.typesense
<pre>sh: ps: command not found
E20260330 09:32:22.730155 62066 default_variables.cpp:232] Fail to read memory state
sh: sysctl: command not found
E20260330 09:32:22.772526 62066 default_variables.cpp:294] Fail to read loadavg
I20260330 09:32:23.225126 62381 batched_indexer.cpp:486] Notifying batch indexer threads about shutdown...
I20260330 09:32:23.225904 62381 batched_indexer.cpp:492] Notifying reference sequence thread about shutdown...
I20260330 09:32:23.227166 62381 batched_indexer.cpp:496] Batched indexer threadpool shutdown...
I20260330 09:32:23.228513 62380 typesense_server_utils.cpp:578] Shutting down event sink thread...
I20260330 09:32:23.228685 62380 typesense_server_utils.cpp:581] Waiting for event sink thread to be done...
I20260330 09:32:23.229120 62380 typesense_server_utils.cpp:584] Shutting down conversation garbage collector thread...
I20260330 09:32:23.229247 62380 typesense_server_utils.cpp:587] Waiting for conversation garbage collector thread to be done...
I20260330 09:32:23.229571 62380 typesense_server_utils.cpp:590] Waiting for housekeeping thread to be done...
I20260330 09:32:23.229847 62380 typesense_server_utils.cpp:594] Shutting down server_thread_pool
I20260330 09:32:23.232422 62380 typesense_server_utils.cpp:598] Shutting down app_thread_pool.
I20260330 09:32:23.234884 62380 typesense_server_utils.cpp:602] Shutting down replication_thread_pool.
I20260330 09:32:23.237313 61342 typesense_server_utils.cpp:619] Deleting batch indexer
I20260330 09:32:23.237769 61342 typesense_server_utils.cpp:623] CURL clean up
I20260330 09:32:23.238114 61342 typesense_server_utils.cpp:627] Deleting server
I20260330 09:32:23.239001 61342 typesense_server_utils.cpp:631] CollectionManager dispose, this might take some time...
I20260330 09:32:23.252209 61342 typesense_server_utils.cpp:640] Bye.</pre>

python314Packages.typesense
<pre>sh: ps: command not found
WARNING: Logging before InitGoogleLogging() is written to STDERR
W20260330 09:32:21.944226 61443 default_variables.cpp:117] Fail to sscanf: Undefined error: 0 [0]
I20260330 09:32:21.959903 61443 typesense_server_utils.cpp:362] Starting Typesense 29.0
I20260330 09:32:21.960362 61443 typesense_server_utils.cpp:365] Typesense is using jemalloc.
I20260330 09:32:21.962014 61443 typesense_server_utils.cpp:432] Thread pool size: 24
I20260330 09:32:21.976902 61443 store.cpp:39] Initializing DB by opening state dir: /nix/build/nix-10704-2435598708/tmp.XM8bnRwkgi/db
I20260330 09:32:22.057228 61443 store.cpp:39] Initializing DB by opening state dir: /nix/build/nix-10704-2435598708/tmp.XM8bnRwkgi/meta
I20260330 09:32:22.125216 61443 ratelimit_manager.cpp:546] Loaded 0 rate limit rules.
I20260330 09:32:22.125485 61443 ratelimit_manager.cpp:547] Loaded 0 rate limit bans.
I20260330 09:32:22.127640 61443 typesense_server_utils.cpp:536] Loaded 0 natural language search model(s).
I20260330 09:32:22.130796 62394 typesense_server_utils.cpp:261] Since no --nodes argument is provided, starting a single node Typesense cluster.
I20260330 09:32:22.133204 62398 batched_indexer.cpp:196] Starting batch indexer with 24 threads.
I20260330 09:32:22.134090 62401 typesense_server_utils.cpp:551] Conversation garbage collector thread started.
I20260330 09:32:22.138996 62398 batched_indexer.cpp:201] BatchedIndexer skip_index: -9999
I20260330 09:32:22.147946 62459 batched_indexer.cpp:353] Starting reference sequence thread.
I20260330 09:32:22.152514 61443 typesense_server_utils.cpp:608] Starting API service...
I20260330 09:32:22.153925 61443 http_server.cpp:180] Typesense has started listening on port 8108
E20260330 09:32:22.166775 62394 server.cpp:1068] Fail to listen 192.168.64.3:8107
E20260330 09:32:22.167052 62394 typesense_server_utils.cpp:297] Failed to start peering service</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.typesense
- python313Packages.typesense.dist
- python314Packages.typesense
- python314Packages.typesense.dist

---

Error logs: `aarch64-darwin`

python313Packages.typesense
<pre>sh: ps: command not found
WARNING: Logging before InitGoogleLogging() is written to STDERR
W20260330 09:27:06.192639 57790 default_variables.cpp:117] Fail to sscanf: Undefined error: 0 [0]
I20260330 09:27:06.219306 57790 typesense_server_utils.cpp:362] Starting Typesense 29.0
I20260330 09:27:06.219363 57790 typesense_server_utils.cpp:365] Typesense is using jemalloc.
I20260330 09:27:06.219652 57790 typesense_server_utils.cpp:432] Thread pool size: 24
I20260330 09:27:06.220779 57790 store.cpp:39] Initializing DB by opening state dir: /nix/build/nix-11369-1266654696/tmp.qc20XoCWrD/db
I20260330 09:27:06.260857 57790 store.cpp:39] Initializing DB by opening state dir: /nix/build/nix-11369-1266654696/tmp.qc20XoCWrD/meta
I20260330 09:27:06.318802 57790 ratelimit_manager.cpp:546] Loaded 0 rate limit rules.
I20260330 09:27:06.318890 57790 ratelimit_manager.cpp:547] Loaded 0 rate limit bans.
I20260330 09:27:06.319164 57790 typesense_server_utils.cpp:536] Loaded 0 natural language search model(s).
I20260330 09:27:06.319334 57790 typesense_server_utils.cpp:608] Starting API service...
I20260330 09:27:06.319468 58164 typesense_server_utils.cpp:261] Since no --nodes argument is provided, starting a single node Typesense cluster.
I20260330 09:27:06.319630 58171 typesense_server_utils.cpp:551] Conversation garbage collector thread started.
I20260330 09:27:06.319468 58166 batched_indexer.cpp:196] Starting batch indexer with 24 threads.
I20260330 09:27:06.320297 57790 http_server.cpp:180] Typesense has started listening on port 8108
I20260330 09:27:06.320771 58166 batched_indexer.cpp:201] BatchedIndexer skip_index: -9999
I20260330 09:27:06.321039 58223 batched_indexer.cpp:353] Starting reference sequence thread.
E20260330 09:27:06.331967 58164 server.cpp:1068] Fail to listen 192.168.64.5:8107
E20260330 09:27:06.332062 58164 typesense_server_utils.cpp:297] Failed to start peering service</pre>

python314Packages.typesense
<pre>I20260330 09:27:07.321897 58167 batched_indexer.cpp:496] Batched indexer threadpool shutdown...
I20260330 09:27:07.323182 58165 typesense_server_utils.cpp:578] Shutting down event sink thread...
I20260330 09:27:07.323340 58165 typesense_server_utils.cpp:581] Waiting for event sink thread to be done...
I20260330 09:27:07.323597 58165 typesense_server_utils.cpp:584] Shutting down conversation garbage collector thread...
I20260330 09:27:07.323758 58165 typesense_server_utils.cpp:587] Waiting for conversation garbage collector thread to be done...
I20260330 09:27:07.323966 58165 typesense_server_utils.cpp:590] Waiting for housekeeping thread to be done...
I20260330 09:27:07.324069 58165 typesense_server_utils.cpp:594] Shutting down server_thread_pool
I20260330 09:27:07.324658 58165 typesense_server_utils.cpp:598] Shutting down app_thread_pool.
I20260330 09:27:07.325172 58165 typesense_server_utils.cpp:602] Shutting down replication_thread_pool.
I20260330 09:27:07.325779 57852 typesense_server_utils.cpp:619] Deleting batch indexer
I20260330 09:27:07.325843 57852 typesense_server_utils.cpp:623] CURL clean up
I20260330 09:27:07.325883 57852 typesense_server_utils.cpp:627] Deleting server
I20260330 09:27:07.326157 57852 typesense_server_utils.cpp:631] CollectionManager dispose, this might take some time...
sh: ps: command not found
W20260330 09:27:07.332855 57897 default_variables.cpp:117] Fail to sscanf: Undefined error: 0 [0]
sh: ps: command not found
E20260330 09:27:07.336272 57897 default_variables.cpp:232] Fail to read memory state
sh: sysctl: command not found
E20260330 09:27:07.340453 57897 default_variables.cpp:294] Fail to read loadavg
I20260330 09:27:07.357197 57852 typesense_server_utils.cpp:640] Bye.</pre>
