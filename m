From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_textsearch: 1.3.0 -> 1.3.1
Date: Tue, 30 Jun 2026 08:26:58 +0000
Message-ID: <536102.c4841385667@nixpkgs.nixlore.dev>
In-Reply-To: <536102@nixpkgs.nixlore.dev>
References: <536102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536102#issuecomment-4841385667
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536102`
Commit: `d8a9ba31cff26e900390a8d693ba355f4f1d8e44`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_textsearch

  :white_check_mark: 2 packages built:

- postgresqlPackages.pg_textsearch (postgresql17Packages.pg_textsearch)
- postgresql18Packages.pg_textsearch

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_textsearch

  :white_check_mark: 2 packages built:

- postgresqlPackages.pg_textsearch (postgresql17Packages.pg_textsearch)
- postgresql18Packages.pg_textsearch

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- postgresql19Packages.pg_textsearch

  :white_check_mark: 2 packages built:

- postgresqlPackages.pg_textsearch (postgresql17Packages.pg_textsearch)
- postgresql18Packages.pg_textsearch

---

postgresql19Packages.pg_textsearch
<pre> 1054 | slist_next_node(slist_head *head, slist_node *node)
      |                             ^
In file included from src/access/build_parallel.c:21:
In file included from /nix/store/jjgxwdf9ckazkx7vvsmipwmrdsmhimmf-postgresql-19beta1-dev/include/server/access/tableam.h:24:
In file included from /nix/store/jjgxwdf9ckazkx7vvsmipwmrdsmhimmf-postgresql-19beta1-dev/include/server/storage/read_stream.h:17:
/nix/store/jjgxwdf9ckazkx7vvsmipwmrdsmhimmf-postgresql-19beta1-dev/include/server/storage/bufmgr.h:457:26: warning: unused parameter &#x27;buffer&#x27; [-Wunused-parameter]
  457 | BufferGetPageSize(Buffer buffer)
      |                          ^
src/access/build_parallel.c:251:66: error: too few arguments to function call, expected 5, have 4
  251 |                         scan = table_beginscan_tidrange(heap, snap, &amp;min_tid, &amp;max_tid);
      |                                ~~~~~~~~~~~~~~~~~~~~~~~~                               ^
/nix/store/jjgxwdf9ckazkx7vvsmipwmrdsmhimmf-postgresql-19beta1-dev/include/server/access/tableam.h:1119:1: note: &#x27;table_beginscan_tidrange&#x27; declared here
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
In file included from /nix/store/cwxmqlfj2f34wglj7n3x119y162rwfs3-postgresql-19beta1-dev/include/server/access/tableam.h:24:
In file included from /nix/store/cwxmqlfj2f34wglj7n3x119y162rwfs3-postgresql-19beta1-dev/include/server/storage/read_stream.h:17:
/nix/store/cwxmqlfj2f34wglj7n3x119y162rwfs3-postgresql-19beta1-dev/include/server/storage/bufmgr.h:457:26: warning: unused parameter &#x27;buffer&#x27; [-Wunused-parameter]
  457 | BufferGetPageSize(Buffer buffer)
      |                          ^
src/access/build_parallel.c:251:66: error: too few arguments to function call, expected 5, have 4
  251 |                         scan = table_beginscan_tidrange(heap, snap, &amp;min_tid, &amp;max_tid);
      |                                ~~~~~~~~~~~~~~~~~~~~~~~~                               ^
/nix/store/cwxmqlfj2f34wglj7n3x119y162rwfs3-postgresql-19beta1-dev/include/server/access/tableam.h:1119:1: note: &#x27;table_beginscan_tidrange&#x27; declared here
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
In file included from /nix/store/p78ybm02g40zp0x85zs4s0s34xc9q9qy-postgresql-19beta1-dev/include/server/access/tableam.h:24:
In file included from /nix/store/p78ybm02g40zp0x85zs4s0s34xc9q9qy-postgresql-19beta1-dev/include/server/storage/read_stream.h:17:
/nix/store/p78ybm02g40zp0x85zs4s0s34xc9q9qy-postgresql-19beta1-dev/include/server/storage/bufmgr.h:457:26: warning: unused parameter &#x27;buffer&#x27; [-Wunused-parameter]
  457 | BufferGetPageSize(Buffer buffer)
      |                          ^
src/access/build_parallel.c:251:66: error: too few arguments to function call, expected 5, have 4
  251 |                         scan = table_beginscan_tidrange(heap, snap, &amp;min_tid, &amp;max_tid);
      |                                ~~~~~~~~~~~~~~~~~~~~~~~~                               ^
/nix/store/p78ybm02g40zp0x85zs4s0s34xc9q9qy-postgresql-19beta1-dev/include/server/access/tableam.h:1119:1: note: &#x27;table_beginscan_tidrange&#x27; declared here
 1119 | table_beginscan_tidrange(Relation rel, Snapshot snapshot,
      | ^                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1120 |                                                  ItemPointer mintid,
      |                                                  ~~~~~~~~~~~~~~~~~~~
 1121 |                                                  ItemPointer maxtid, uint32 flags)
      |                                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
5 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: src/access/build_parallel.o] Error 1</pre>
