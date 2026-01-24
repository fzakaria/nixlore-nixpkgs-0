From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dix: 1.4.0 -> 1.4.1
Date: Sat, 24 Jan 2026 22:18:35 +0000
Message-ID: <483473.c3795634396@nixpkgs.nixlore.dev>
In-Reply-To: <483473@nixpkgs.nixlore.dev>
References: <483473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483473#issuecomment-3795634396
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483473`
Commit: `7b68ed0057af83a01f50276ede75aea43906be79`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dix

---
### `aarch64-linux`

  :x: 1 package failed to build:

- dix

---

Error logs: `aarch64-linux`

dix
<pre>  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  TARGET = Some(aarch64-unknown-linux-gnu)
  CARGO_CFG_TARGET_FEATURE = Some(neon)
  HOST = Some(aarch64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_aarch64_unknown_linux_gnu
  CFLAGS_aarch64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_aarch64-unknown-linux-gnu
  CFLAGS_aarch64-unknown-linux-gnu = None

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): LC_ALL=&quot;C&quot; &quot;/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-w&quot; &quot;-fno-omit-frame-pointer&quot; &quot;-DSQLITE_CORE&quot; &quot;-DSQLITE_DEFAULT_FOREIGN_KEYS=1&quot; &quot;-DSQLITE_ENABLE_API_ARMOR&quot; &quot;-DSQLITE_ENABLE_COLUMN_METADATA&quot; &quot;-DSQLITE_ENABLE_DBSTAT_VTAB&quot; &quot;-DSQLITE_ENABLE_FTS3&quot; &quot;-DSQLITE_ENABLE_FTS3_PARENTHESIS&quot; &quot;-DSQLITE_ENABLE_FTS5&quot; &quot;-DSQLITE_ENABLE_JSON1&quot; &quot;-DSQLITE_ENABLE_LOAD_EXTENSION=1&quot; &quot;-DSQLITE_ENABLE_MEMORY_MANAGEMENT&quot; &quot;-DSQLITE_ENABLE_RTREE&quot; &quot;-DSQLITE_ENABLE_STAT4&quot; &quot;-DSQLITE_SOUNDEX&quot; &quot;-DSQLITE_THREADSAFE=1&quot; &quot;-DSQLITE_USE_URI&quot; &quot;-DHAVE_USLEEP=1&quot; &quot;-DHAVE_ISNAN&quot; &quot;-D_POSIX_THREAD_SAFE_FUNCTIONS&quot; &quot;-DHAVE_LOCALTIME_R&quot; &quot;-o&quot; &quot;/build/source/target/aarch64-unknown-linux-gnu/release/build/libsqlite3-sys-f25c3096b276de71/out/c877a2978823c39d-sqlite3.o&quot; &quot;-c&quot; &quot;sqlite3/sqlite3.c&quot;

</pre>
