From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_textsearch: 1.3.1 -> 1.4.0
Date: Sun, 23 Aug 2026 15:52:27 +0000
Message-ID: <554633.c5386897274@nixpkgs.nixlore.dev>
In-Reply-To: <554633@nixpkgs.nixlore.dev>
References: <554633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554633#issuecomment-5386897274
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554633`
Commit: `052c55460a32587bcf35a46ad5138745118bdcd4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_textsearch

  :white_check_mark: 2 packages built:

- postgresql17Packages.pg_textsearch
- postgresqlPackages.pg_textsearch (postgresql18Packages.pg_textsearch)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_textsearch

  :white_check_mark: 2 packages built:

- postgresql17Packages.pg_textsearch
- postgresqlPackages.pg_textsearch (postgresql18Packages.pg_textsearch)

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- postgresql19Packages.pg_textsearch

  :white_check_mark: 2 packages built:

- postgresql17Packages.pg_textsearch
- postgresqlPackages.pg_textsearch (postgresql18Packages.pg_textsearch)

---

postgresql19Packages.pg_textsearch
<pre> 1054 | slist_next_node(slist_head *head, slist_node *node)
      |                             ^
In file included from src/access/build_parallel.c:21:
In file included from /nix/store/a2ykddfvm8lzl7brqg4kplpcs48zkgpm-postgresql-19beta3-dev/include/server/access/tableam.h:24:
In file included from /nix/store/a2ykddfvm8lzl7brqg4kplpcs48zkgpm-postgresql-19beta3-dev/include/server/storage/read_stream.h:17:
/nix/store/a2ykddfvm8lzl7brqg4kplpcs48zkgpm-postgresql-19beta3-dev/include/server/storage/bufmgr.h:457:26: warning: unused parameter &#x27;buffer&#x27; [-Wunused-parameter]
  457 | BufferGetPageSize(Buffer buffer)
      |                          ^
src/access/build_parallel.c:251:66: error: too few arguments to function call, expected 5, have 4
  251 |                         scan = table_beginscan_tidrange(heap, snap, &amp;min_tid, &amp;max_tid);
      |                                ~~~~~~~~~~~~~~~~~~~~~~~~                               ^
/nix/store/a2ykddfvm8lzl7brqg4kplpcs48zkgpm-postgresql-19beta3-dev/include/server/access/tableam.h:1119:1: note: &#x27;table_beginscan_tidrange&#x27; declared here
 1119 | table_beginscan_tidrange(Relation rel, Snapshot snapshot,
      | ^                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1120 |                                                  ItemPointer mintid,
      |                                                  ~~~~~~~~~~~~~~~~~~~
 1121 |                                                  ItemPointer maxtid, uint32 flags)
      |                                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
5 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: src/access/build_parallel.o] Error 1</pre>

---

postgresql19Packages.pg_textsearch
<pre> 1054 | slist_next_node(slist_head *head, slist_node *node)
      |                             ^
In file included from src/access/build_parallel.c:21:
In file included from /nix/store/xp5lbkn3h658f23lr9wk4w1vnwhd73d9-postgresql-19beta3-dev/include/server/access/tableam.h:24:
In file included from /nix/store/xp5lbkn3h658f23lr9wk4w1vnwhd73d9-postgresql-19beta3-dev/include/server/storage/read_stream.h:17:
/nix/store/xp5lbkn3h658f23lr9wk4w1vnwhd73d9-postgresql-19beta3-dev/include/server/storage/bufmgr.h:457:26: warning: unused parameter &#x27;buffer&#x27; [-Wunused-parameter]
  457 | BufferGetPageSize(Buffer buffer)
      |                          ^
src/access/build_parallel.c:251:66: error: too few arguments to function call, expected 5, have 4
  251 |                         scan = table_beginscan_tidrange(heap, snap, &amp;min_tid, &amp;max_tid);
      |                                ~~~~~~~~~~~~~~~~~~~~~~~~                               ^
/nix/store/xp5lbkn3h658f23lr9wk4w1vnwhd73d9-postgresql-19beta3-dev/include/server/access/tableam.h:1119:1: note: &#x27;table_beginscan_tidrange&#x27; declared here
 1119 | table_beginscan_tidrange(Relation rel, Snapshot snapshot,
      | ^                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1120 |                                                  ItemPointer mintid,
      |                                                  ~~~~~~~~~~~~~~~~~~~
 1121 |                                                  ItemPointer maxtid, uint32 flags)
      |                                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
5 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: src/access/build_parallel.o] Error 1</pre>

---

postgresql19Packages.pg_textsearch
<pre> 1054 | slist_next_node(slist_head *head, slist_node *node)
      |                             ^
In file included from src/access/build_parallel.c:21:
In file included from /nix/store/mia7qqx7vpk68pq7gwbkj2kgmfhh2vwr-postgresql-19beta3-dev/include/server/access/tableam.h:24:
In file included from /nix/store/mia7qqx7vpk68pq7gwbkj2kgmfhh2vwr-postgresql-19beta3-dev/include/server/storage/read_stream.h:17:
/nix/store/mia7qqx7vpk68pq7gwbkj2kgmfhh2vwr-postgresql-19beta3-dev/include/server/storage/bufmgr.h:457:26: warning: unused parameter &#x27;buffer&#x27; [-Wunused-parameter]
  457 | BufferGetPageSize(Buffer buffer)
      |                          ^
src/access/build_parallel.c:251:66: error: too few arguments to function call, expected 5, have 4
  251 |                         scan = table_beginscan_tidrange(heap, snap, &amp;min_tid, &amp;max_tid);
      |                                ~~~~~~~~~~~~~~~~~~~~~~~~                               ^
/nix/store/mia7qqx7vpk68pq7gwbkj2kgmfhh2vwr-postgresql-19beta3-dev/include/server/access/tableam.h:1119:1: note: &#x27;table_beginscan_tidrange&#x27; declared here
 1119 | table_beginscan_tidrange(Relation rel, Snapshot snapshot,
      | ^                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1120 |                                                  ItemPointer mintid,
      |                                                  ~~~~~~~~~~~~~~~~~~~
 1121 |                                                  ItemPointer maxtid, uint32 flags)
      |                                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
5 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: src/access/build_parallel.o] Error 1</pre>
