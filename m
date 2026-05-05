From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_textsearch: init at 1.1.0
Date: Tue, 05 May 2026 13:25:23 +0000
Message-ID: <516852.c4379674442@nixpkgs.nixlore.dev>
In-Reply-To: <516852@nixpkgs.nixlore.dev>
References: <516852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516852#issuecomment-4379674442
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516852`
Commit: [`aa0ee180eaf0fffaa6200b6701ec0fcd1ae07593`](https://github.com/NixOS/nixpkgs/commit/aa0ee180eaf0fffaa6200b6701ec0fcd1ae07593) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa0ee180eaf0fffaa6200b6701ec0fcd1ae07593..pull/516852/head))
Merge: [`9bd2c213bef577a4f27dacbebd5c4cb1034f6aed`](https://github.com/NixOS/nixpkgs/commit/9bd2c213bef577a4f27dacbebd5c4cb1034f6aed)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25378865667

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- postgresql14Packages.pg_textsearch
- postgresql15Packages.pg_textsearch
- postgresql16Packages.pg_textsearch

  :white_check_mark: 2 packages built:

- postgresqlPackages.pg_textsearch (postgresql17Packages.pg_textsearch)
- postgresql18Packages.pg_textsearch

---

Error logs: `x86_64-linux`

postgresql14Packages.pg_textsearch
<pre>build flags: SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash
Makefile:162: warning: overriding recipe for target &#x27;installcheck&#x27;
/nix/store/qp4rvhpws4xp9bsag6z6ajvq2riarmw8-postgresql-14.22-dev/lib/pgxs/src/makefiles/pgxs.mk:433: warning: ignoring old recipe for target &#x27;installcheck&#x27;
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -fPIC -I.//src -g -O2 -Wall -Wextra -Wunused-function -Wunused-variable -Wunused-parameter -Wunused-but-set-variable -DPG_TEXTSEARCH_VERSION=\&quot;1.1.0\&quot; -Wno-unknown-warning-option -Wno-clobbered -Wno-packed-not-aligned -I. -I./ -I/nix/store/qp4rvhpws4xp9bsag6z6ajvq2riarmw8-postgresql-14.22-dev/include/server -I/nix/store/qp4rvhpws4xp9bsag6z6ajvq2riarmw8-postgresql-14.22-dev/include/internal -D_GNU_SOURCE  -I/nix/store/6sirsgrlw5wpjb61v07sbgs4sfsfdwx6-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/i7arixgp0p933iicqzfza1dm9g2vgbzf-lz4-1.10.0-dev/include -I/nix/store/fga8simmllr8rlxql3qfb41620yh3n3p-icu4c-76.1-dev/include  -c -o src/mod.o src/mod.c
In file included from src/mod.c:20:
In file included from /nix/store/qp4rvhpws4xp9bsag6z6ajvq2riarmw8-postgresql-14.22-dev/include/server/tcop/utility.h:18:
In file included from /nix/store/qp4rvhpws4xp9bsag6z6ajvq2riarmw8-postgresql-14.22-dev/include/server/tcop/tcopprot.h:21:
In file included from /nix/store/qp4rvhpws4xp9bsag6z6ajvq2riarmw8-postgresql-14.22-dev/include/server/utils/guc.h:17:
In file included from /nix/store/qp4rvhpws4xp9bsag6z6ajvq2riarmw8-postgresql-14.22-dev/include/server/tcop/dest.h:70:
In file included from /nix/store/qp4rvhpws4xp9bsag6z6ajvq2riarmw8-postgresql-14.22-dev/include/server/executor/tuptable.h:18:
In file included from /nix/store/qp4rvhpws4xp9bsag6z6ajvq2riarmw8-postgresql-14.22-dev/include/server/access/htup_details.h:21:
/nix/store/qp4rvhpws4xp9bsag6z6ajvq2riarmw8-postgresql-14.22-dev/include/server/storage/bufpage.h:313:33: warning: unused parameter &#x27;page&#x27; [-Wunused-parameter]
  313 | PageValidateSpecialPointer(Page page)
      |                                 ^
In file included from src/mod.c:28:
src/memtable/memtable.h:12:10: fatal error: &#x27;storage/dsm_registry.h&#x27; file not found
   12 | #include &lt;storage/dsm_registry.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
1 warning and 1 error generated.
make: *** [&lt;builtin&gt;: src/mod.o] Error 1</pre>

postgresql15Packages.pg_textsearch
<pre>build flags: SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash
Makefile:162: warning: overriding recipe for target &#x27;installcheck&#x27;
/nix/store/fnm7rdz62rk1hjxy8dclk0njwdpxj0l3-postgresql-15.17-dev/lib/pgxs/src/makefiles/pgxs.mk:433: warning: ignoring old recipe for target &#x27;installcheck&#x27;
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -fPIC -I.//src -g -O2 -Wall -Wextra -Wunused-function -Wunused-variable -Wunused-parameter -Wunused-but-set-variable -DPG_TEXTSEARCH_VERSION=\&quot;1.1.0\&quot; -Wno-unknown-warning-option -Wno-clobbered -Wno-packed-not-aligned -I. -I./ -I/nix/store/fnm7rdz62rk1hjxy8dclk0njwdpxj0l3-postgresql-15.17-dev/include/server -I/nix/store/fnm7rdz62rk1hjxy8dclk0njwdpxj0l3-postgresql-15.17-dev/include/internal -D_GNU_SOURCE  -I/nix/store/6sirsgrlw5wpjb61v07sbgs4sfsfdwx6-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/i7arixgp0p933iicqzfza1dm9g2vgbzf-lz4-1.10.0-dev/include -I/nix/store/vbqakw4shfcbmdxs6kkp3jmp9k5br94y-zstd-1.5.7-dev/include -I/nix/store/fga8simmllr8rlxql3qfb41620yh3n3p-icu4c-76.1-dev/include  -c -o src/mod.o src/mod.c
In file included from src/mod.c:20:
In file included from /nix/store/fnm7rdz62rk1hjxy8dclk0njwdpxj0l3-postgresql-15.17-dev/include/server/tcop/utility.h:18:
In file included from /nix/store/fnm7rdz62rk1hjxy8dclk0njwdpxj0l3-postgresql-15.17-dev/include/server/tcop/tcopprot.h:21:
In file included from /nix/store/fnm7rdz62rk1hjxy8dclk0njwdpxj0l3-postgresql-15.17-dev/include/server/utils/guc.h:17:
In file included from /nix/store/fnm7rdz62rk1hjxy8dclk0njwdpxj0l3-postgresql-15.17-dev/include/server/tcop/dest.h:70:
In file included from /nix/store/fnm7rdz62rk1hjxy8dclk0njwdpxj0l3-postgresql-15.17-dev/include/server/executor/tuptable.h:18:
In file included from /nix/store/fnm7rdz62rk1hjxy8dclk0njwdpxj0l3-postgresql-15.17-dev/include/server/access/htup_details.h:21:
/nix/store/fnm7rdz62rk1hjxy8dclk0njwdpxj0l3-postgresql-15.17-dev/include/server/storage/bufpage.h:313:33: warning: unused parameter &#x27;page&#x27; [-Wunused-parameter]
  313 | PageValidateSpecialPointer(Page page)
      |                                 ^
In file included from src/mod.c:28:
src/memtable/memtable.h:12:10: fatal error: &#x27;storage/dsm_registry.h&#x27; file not found
   12 | #include &lt;storage/dsm_registry.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
1 warning and 1 error generated.
make: *** [&lt;builtin&gt;: src/mod.o] Error 1</pre>

postgresql16Packages.pg_textsearch
<pre>      |                             ^
/nix/store/fgvyy2msh39p4ydgxnf69vf3jv2a42dy-postgresql-16.13-dev/include/server/lib/ilist.h:1054:29: warning: unused parameter &#x27;head&#x27; [-Wunused-parameter]
 1054 | slist_next_node(slist_head *head, slist_node *node)
      |                             ^
In file included from src/mod.c:20:
In file included from /nix/store/fgvyy2msh39p4ydgxnf69vf3jv2a42dy-postgresql-16.13-dev/include/server/tcop/utility.h:18:
In file included from /nix/store/fgvyy2msh39p4ydgxnf69vf3jv2a42dy-postgresql-16.13-dev/include/server/tcop/tcopprot.h:21:
In file included from /nix/store/fgvyy2msh39p4ydgxnf69vf3jv2a42dy-postgresql-16.13-dev/include/server/utils/guc.h:16:
In file included from /nix/store/fgvyy2msh39p4ydgxnf69vf3jv2a42dy-postgresql-16.13-dev/include/server/tcop/dest.h:70:
In file included from /nix/store/fgvyy2msh39p4ydgxnf69vf3jv2a42dy-postgresql-16.13-dev/include/server/executor/tuptable.h:18:
In file included from /nix/store/fgvyy2msh39p4ydgxnf69vf3jv2a42dy-postgresql-16.13-dev/include/server/access/htup_details.h:21:
/nix/store/fgvyy2msh39p4ydgxnf69vf3jv2a42dy-postgresql-16.13-dev/include/server/storage/bufpage.h:325:33: warning: unused parameter &#x27;page&#x27; [-Wunused-parameter]
  325 | PageValidateSpecialPointer(Page page)
      |                                 ^
In file included from src/mod.c:28:
src/memtable/memtable.h:12:10: fatal error: &#x27;storage/dsm_registry.h&#x27; file not found
   12 | #include &lt;storage/dsm_registry.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
4 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: src/mod.o] Error 1</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- postgresql14Packages.pg_textsearch
- postgresql15Packages.pg_textsearch
- postgresql16Packages.pg_textsearch

  :white_check_mark: 2 packages built:

- postgresqlPackages.pg_textsearch (postgresql17Packages.pg_textsearch)
- postgresql18Packages.pg_textsearch

---

Error logs: `aarch64-linux`

postgresql14Packages.pg_textsearch
<pre>build flags: SHELL=/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash
Makefile:162: warning: overriding recipe for target &#x27;installcheck&#x27;
/nix/store/fbkp6h01qdsh485wwpjxf1hx91xs3jid-postgresql-14.22-dev/lib/pgxs/src/makefiles/pgxs.mk:433: warning: ignoring old recipe for target &#x27;installcheck&#x27;
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -fPIC -I.//src -g -O2 -Wall -Wextra -Wunused-function -Wunused-variable -Wunused-parameter -Wunused-but-set-variable -DPG_TEXTSEARCH_VERSION=\&quot;1.1.0\&quot; -Wno-unknown-warning-option -Wno-clobbered -Wno-packed-not-aligned -I. -I./ -I/nix/store/fbkp6h01qdsh485wwpjxf1hx91xs3jid-postgresql-14.22-dev/include/server -I/nix/store/fbkp6h01qdsh485wwpjxf1hx91xs3jid-postgresql-14.22-dev/include/internal -D_GNU_SOURCE  -I/nix/store/dp6hpr89pvq3xkg47xwq3cdwm1ymxxyw-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/vjwlc5rp7g2w2q7sim5xnqbrfi2sxnnk-lz4-1.10.0-dev/include -I/nix/store/9a9962p948rmqwc9nw1v9yr3i7sh23mk-icu4c-76.1-dev/include  -c -o src/mod.o src/mod.c
In file included from src/mod.c:20:
In file included from /nix/store/fbkp6h01qdsh485wwpjxf1hx91xs3jid-postgresql-14.22-dev/include/server/tcop/utility.h:18:
In file included from /nix/store/fbkp6h01qdsh485wwpjxf1hx91xs3jid-postgresql-14.22-dev/include/server/tcop/tcopprot.h:21:
In file included from /nix/store/fbkp6h01qdsh485wwpjxf1hx91xs3jid-postgresql-14.22-dev/include/server/utils/guc.h:17:
In file included from /nix/store/fbkp6h01qdsh485wwpjxf1hx91xs3jid-postgresql-14.22-dev/include/server/tcop/dest.h:70:
In file included from /nix/store/fbkp6h01qdsh485wwpjxf1hx91xs3jid-postgresql-14.22-dev/include/server/executor/tuptable.h:18:
In file included from /nix/store/fbkp6h01qdsh485wwpjxf1hx91xs3jid-postgresql-14.22-dev/include/server/access/htup_details.h:21:
/nix/store/fbkp6h01qdsh485wwpjxf1hx91xs3jid-postgresql-14.22-dev/include/server/storage/bufpage.h:313:33: warning: unused parameter &#x27;page&#x27; [-Wunused-parameter]
  313 | PageValidateSpecialPointer(Page page)
      |                                 ^
In file included from src/mod.c:28:
src/memtable/memtable.h:12:10: fatal error: &#x27;storage/dsm_registry.h&#x27; file not found
   12 | #include &lt;storage/dsm_registry.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
1 warning and 1 error generated.
make: *** [&lt;builtin&gt;: src/mod.o] Error 1</pre>

postgresql15Packages.pg_textsearch
<pre>build flags: SHELL=/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash
Makefile:162: warning: overriding recipe for target &#x27;installcheck&#x27;
/nix/store/w5qpmvwc5afw2qk6rqzx3dpprzrssmw2-postgresql-15.17-dev/lib/pgxs/src/makefiles/pgxs.mk:433: warning: ignoring old recipe for target &#x27;installcheck&#x27;
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -fPIC -I.//src -g -O2 -Wall -Wextra -Wunused-function -Wunused-variable -Wunused-parameter -Wunused-but-set-variable -DPG_TEXTSEARCH_VERSION=\&quot;1.1.0\&quot; -Wno-unknown-warning-option -Wno-clobbered -Wno-packed-not-aligned -I. -I./ -I/nix/store/w5qpmvwc5afw2qk6rqzx3dpprzrssmw2-postgresql-15.17-dev/include/server -I/nix/store/w5qpmvwc5afw2qk6rqzx3dpprzrssmw2-postgresql-15.17-dev/include/internal -D_GNU_SOURCE  -I/nix/store/dp6hpr89pvq3xkg47xwq3cdwm1ymxxyw-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/vjwlc5rp7g2w2q7sim5xnqbrfi2sxnnk-lz4-1.10.0-dev/include -I/nix/store/7p0vzhckiikcich963zvspqh2j4i5b1f-zstd-1.5.7-dev/include -I/nix/store/9a9962p948rmqwc9nw1v9yr3i7sh23mk-icu4c-76.1-dev/include  -c -o src/mod.o src/mod.c
In file included from src/mod.c:20:
In file included from /nix/store/w5qpmvwc5afw2qk6rqzx3dpprzrssmw2-postgresql-15.17-dev/include/server/tcop/utility.h:18:
In file included from /nix/store/w5qpmvwc5afw2qk6rqzx3dpprzrssmw2-postgresql-15.17-dev/include/server/tcop/tcopprot.h:21:
In file included from /nix/store/w5qpmvwc5afw2qk6rqzx3dpprzrssmw2-postgresql-15.17-dev/include/server/utils/guc.h:17:
In file included from /nix/store/w5qpmvwc5afw2qk6rqzx3dpprzrssmw2-postgresql-15.17-dev/include/server/tcop/dest.h:70:
In file included from /nix/store/w5qpmvwc5afw2qk6rqzx3dpprzrssmw2-postgresql-15.17-dev/include/server/executor/tuptable.h:18:
In file included from /nix/store/w5qpmvwc5afw2qk6rqzx3dpprzrssmw2-postgresql-15.17-dev/include/server/access/htup_details.h:21:
/nix/store/w5qpmvwc5afw2qk6rqzx3dpprzrssmw2-postgresql-15.17-dev/include/server/storage/bufpage.h:313:33: warning: unused parameter &#x27;page&#x27; [-Wunused-parameter]
  313 | PageValidateSpecialPointer(Page page)
      |                                 ^
In file included from src/mod.c:28:
src/memtable/memtable.h:12:10: fatal error: &#x27;storage/dsm_registry.h&#x27; file not found
   12 | #include &lt;storage/dsm_registry.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
1 warning and 1 error generated.
make: *** [&lt;builtin&gt;: src/mod.o] Error 1</pre>

postgresql16Packages.pg_textsearch
<pre>      |                             ^
/nix/store/b1ibrm8wzsy29fsdxrng5nyxwliapwl4-postgresql-16.13-dev/include/server/lib/ilist.h:1054:29: warning: unused parameter &#x27;head&#x27; [-Wunused-parameter]
 1054 | slist_next_node(slist_head *head, slist_node *node)
      |                             ^
In file included from src/mod.c:20:
In file included from /nix/store/b1ibrm8wzsy29fsdxrng5nyxwliapwl4-postgresql-16.13-dev/include/server/tcop/utility.h:18:
In file included from /nix/store/b1ibrm8wzsy29fsdxrng5nyxwliapwl4-postgresql-16.13-dev/include/server/tcop/tcopprot.h:21:
In file included from /nix/store/b1ibrm8wzsy29fsdxrng5nyxwliapwl4-postgresql-16.13-dev/include/server/utils/guc.h:16:
In file included from /nix/store/b1ibrm8wzsy29fsdxrng5nyxwliapwl4-postgresql-16.13-dev/include/server/tcop/dest.h:70:
In file included from /nix/store/b1ibrm8wzsy29fsdxrng5nyxwliapwl4-postgresql-16.13-dev/include/server/executor/tuptable.h:18:
In file included from /nix/store/b1ibrm8wzsy29fsdxrng5nyxwliapwl4-postgresql-16.13-dev/include/server/access/htup_details.h:21:
/nix/store/b1ibrm8wzsy29fsdxrng5nyxwliapwl4-postgresql-16.13-dev/include/server/storage/bufpage.h:325:33: warning: unused parameter &#x27;page&#x27; [-Wunused-parameter]
  325 | PageValidateSpecialPointer(Page page)
      |                                 ^
In file included from src/mod.c:28:
src/memtable/memtable.h:12:10: fatal error: &#x27;storage/dsm_registry.h&#x27; file not found
   12 | #include &lt;storage/dsm_registry.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
4 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: src/mod.o] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- postgresql14Packages.pg_textsearch
- postgresql15Packages.pg_textsearch
- postgresql16Packages.pg_textsearch

  :white_check_mark: 2 packages built:

- postgresqlPackages.pg_textsearch (postgresql17Packages.pg_textsearch)
- postgresql18Packages.pg_textsearch

---

Error logs: `aarch64-darwin`

postgresql14Packages.pg_textsearch
<pre>build flags: SHELL=/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash
Makefile:162: warning: overriding recipe for target &#x27;installcheck&#x27;
/nix/store/nfm912dhgff1r2rmdvl315a6dj1w64wz-postgresql-14.22-dev/lib/pgxs/src/makefiles/pgxs.mk:433: warning: ignoring old recipe for target &#x27;installcheck&#x27;
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto  -I.//src -g -O2 -Wall -Wextra -Wunused-function -Wunused-variable -Wunused-parameter -Wunused-but-set-variable -DPG_TEXTSEARCH_VERSION=\&quot;1.1.0\&quot; -Wno-unknown-warning-option -Wno-clobbered -Wno-packed-not-aligned -I. -I./ -I/nix/store/nfm912dhgff1r2rmdvl315a6dj1w64wz-postgresql-14.22-dev/include/server -I/nix/store/nfm912dhgff1r2rmdvl315a6dj1w64wz-postgresql-14.22-dev/include/internal -isysroot /nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/dpfzwkn47cs3n8jdf8flk6nqbzmfbngq-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/5mv0f5fvd2v91r9xxw750vs9abl72k67-lz4-1.10.0-dev/include -I/nix/store/w556nwah845yxg9k43ir930h9psxkp1s-icu4c-76.1-dev/include  -c -o src/mod.o src/mod.c
In file included from src/mod.c:20:
In file included from /nix/store/nfm912dhgff1r2rmdvl315a6dj1w64wz-postgresql-14.22-dev/include/server/tcop/utility.h:18:
In file included from /nix/store/nfm912dhgff1r2rmdvl315a6dj1w64wz-postgresql-14.22-dev/include/server/tcop/tcopprot.h:21:
In file included from /nix/store/nfm912dhgff1r2rmdvl315a6dj1w64wz-postgresql-14.22-dev/include/server/utils/guc.h:17:
In file included from /nix/store/nfm912dhgff1r2rmdvl315a6dj1w64wz-postgresql-14.22-dev/include/server/tcop/dest.h:70:
In file included from /nix/store/nfm912dhgff1r2rmdvl315a6dj1w64wz-postgresql-14.22-dev/include/server/executor/tuptable.h:18:
In file included from /nix/store/nfm912dhgff1r2rmdvl315a6dj1w64wz-postgresql-14.22-dev/include/server/access/htup_details.h:21:
/nix/store/nfm912dhgff1r2rmdvl315a6dj1w64wz-postgresql-14.22-dev/include/server/storage/bufpage.h:313:33: warning: unused parameter &#x27;page&#x27; [-Wunused-parameter]
  313 | PageValidateSpecialPointer(Page page)
      |                                 ^
In file included from src/mod.c:28:
src/memtable/memtable.h:12:10: fatal error: &#x27;storage/dsm_registry.h&#x27; file not found
   12 | #include &lt;storage/dsm_registry.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
1 warning and 1 error generated.
make: *** [&lt;builtin&gt;: src/mod.o] Error 1</pre>

postgresql15Packages.pg_textsearch
<pre>build flags: SHELL=/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash
Makefile:162: warning: overriding recipe for target &#x27;installcheck&#x27;
/nix/store/ffx0v0pr5m7x74q4avfkhyy9g9w9k7zx-postgresql-15.17-dev/lib/pgxs/src/makefiles/pgxs.mk:433: warning: ignoring old recipe for target &#x27;installcheck&#x27;
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto  -I.//src -g -O2 -Wall -Wextra -Wunused-function -Wunused-variable -Wunused-parameter -Wunused-but-set-variable -DPG_TEXTSEARCH_VERSION=\&quot;1.1.0\&quot; -Wno-unknown-warning-option -Wno-clobbered -Wno-packed-not-aligned -I. -I./ -I/nix/store/ffx0v0pr5m7x74q4avfkhyy9g9w9k7zx-postgresql-15.17-dev/include/server -I/nix/store/ffx0v0pr5m7x74q4avfkhyy9g9w9k7zx-postgresql-15.17-dev/include/internal -isysroot /nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/dpfzwkn47cs3n8jdf8flk6nqbzmfbngq-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/5mv0f5fvd2v91r9xxw750vs9abl72k67-lz4-1.10.0-dev/include -I/nix/store/wyxql7maladsv5hhizxj5smkapnsnhk2-zstd-1.5.7-dev/include -I/nix/store/w556nwah845yxg9k43ir930h9psxkp1s-icu4c-76.1-dev/include  -c -o src/mod.o src/mod.c
In file included from src/mod.c:20:
In file included from /nix/store/ffx0v0pr5m7x74q4avfkhyy9g9w9k7zx-postgresql-15.17-dev/include/server/tcop/utility.h:18:
In file included from /nix/store/ffx0v0pr5m7x74q4avfkhyy9g9w9k7zx-postgresql-15.17-dev/include/server/tcop/tcopprot.h:21:
In file included from /nix/store/ffx0v0pr5m7x74q4avfkhyy9g9w9k7zx-postgresql-15.17-dev/include/server/utils/guc.h:17:
In file included from /nix/store/ffx0v0pr5m7x74q4avfkhyy9g9w9k7zx-postgresql-15.17-dev/include/server/tcop/dest.h:70:
In file included from /nix/store/ffx0v0pr5m7x74q4avfkhyy9g9w9k7zx-postgresql-15.17-dev/include/server/executor/tuptable.h:18:
In file included from /nix/store/ffx0v0pr5m7x74q4avfkhyy9g9w9k7zx-postgresql-15.17-dev/include/server/access/htup_details.h:21:
/nix/store/ffx0v0pr5m7x74q4avfkhyy9g9w9k7zx-postgresql-15.17-dev/include/server/storage/bufpage.h:313:33: warning: unused parameter &#x27;page&#x27; [-Wunused-parameter]
  313 | PageValidateSpecialPointer(Page page)
      |                                 ^
In file included from src/mod.c:28:
src/memtable/memtable.h:12:10: fatal error: &#x27;storage/dsm_registry.h&#x27; file not found
   12 | #include &lt;storage/dsm_registry.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
1 warning and 1 error generated.
make: *** [&lt;builtin&gt;: src/mod.o] Error 1</pre>

postgresql16Packages.pg_textsearch
<pre>      |                             ^
/nix/store/2vggyp95q6k5glxgxw7fsjx5mj2iz8gk-postgresql-16.13-dev/include/server/lib/ilist.h:1054:29: warning: unused parameter &#x27;head&#x27; [-Wunused-parameter]
 1054 | slist_next_node(slist_head *head, slist_node *node)
      |                             ^
In file included from src/mod.c:20:
In file included from /nix/store/2vggyp95q6k5glxgxw7fsjx5mj2iz8gk-postgresql-16.13-dev/include/server/tcop/utility.h:18:
In file included from /nix/store/2vggyp95q6k5glxgxw7fsjx5mj2iz8gk-postgresql-16.13-dev/include/server/tcop/tcopprot.h:21:
In file included from /nix/store/2vggyp95q6k5glxgxw7fsjx5mj2iz8gk-postgresql-16.13-dev/include/server/utils/guc.h:16:
In file included from /nix/store/2vggyp95q6k5glxgxw7fsjx5mj2iz8gk-postgresql-16.13-dev/include/server/tcop/dest.h:70:
In file included from /nix/store/2vggyp95q6k5glxgxw7fsjx5mj2iz8gk-postgresql-16.13-dev/include/server/executor/tuptable.h:18:
In file included from /nix/store/2vggyp95q6k5glxgxw7fsjx5mj2iz8gk-postgresql-16.13-dev/include/server/access/htup_details.h:21:
/nix/store/2vggyp95q6k5glxgxw7fsjx5mj2iz8gk-postgresql-16.13-dev/include/server/storage/bufpage.h:325:33: warning: unused parameter &#x27;page&#x27; [-Wunused-parameter]
  325 | PageValidateSpecialPointer(Page page)
      |                                 ^
In file included from src/mod.c:28:
src/memtable/memtable.h:12:10: fatal error: &#x27;storage/dsm_registry.h&#x27; file not found
   12 | #include &lt;storage/dsm_registry.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
4 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: src/mod.o] Error 1</pre>
