From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 3.0.10 -> 3.0.11
Date: Wed, 24 Dec 2025 16:42:24 +0000
Message-ID: <468010.c3690225245@nixpkgs.nixlore.dev>
In-Reply-To: <468010@nixpkgs.nixlore.dev>
References: <468010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468010#issuecomment-3690225245
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468010 --additional-package emacs30 --package-regex ^guile.*$`
Commit: `7021a565aaa91b181c38d2ccbd0aee688f591c29`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- guile-git

  :white_check_mark: 40 packages built:

- emacs30
- guile (guile_3_0)
- guile-aspell
- guile-avahi
- guile-cairo
- guile-chickadee
- guile-commonmark
- guile-config
- guile-curl
- guile-fibers
- guile-gcrypt
- guile-gnutls
- guile-goblins
- guile-hall
- guile-hoot
- guile-irregex
- guile-json
- guile-json-rpc
- guile-lib
- guile-lsp-server
- guile-lzlib
- guile-lzma
- guile-mqtt
- guile-ncurses
- guile-opengl
- guile-quickcheck
- guile-reader
- guile-redis
- guile-sdl2
- guile-semver
- guile-sjson
- guile-sqlite3
- guile-srfi-145
- guile-srfi-180
- guile-ssh
- guile-websocket
- guile-zlib
- guile-zstd
- guile.dev (guile_3_0.dev)
- guile.info (guile_3_0.info)

---

Error logs: `aarch64-linux`

guile-git
<pre>PASS: git_diff_binary_file
PASS: git_diff_delta
PASS: git_diff_binary
PASS: git_status_entry
PASS: git_diff_line
PASS: git_diff_hunk
PASS: git_config_entry
PASS: git_proxy_options
PASS: git_indexer_progress
PASS: git_remote_callbacks
PASS: git_fetch_options
PASS: git_checkout_options
PASS: git_clone_options
PASS: git_submodule_update_options
PASS: git_remote_head
PASS: git_describe_options
PASS: git_describe_format_options
PASS: git_diff_options
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:1373: check-am] Error 2</pre>
