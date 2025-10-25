From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres-lsp: 0.15.0 -> 0.16.1
Date: Sat, 25 Oct 2025 06:28:27 +0000
Message-ID: <455465.c3445990069@nixpkgs.nixlore.dev>
In-Reply-To: <455465@nixpkgs.nixlore.dev>
References: <455465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455465#issuecomment-3445990069
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455465`
Commit: `3131c5318656e7995cc17a286936dfe27030c9ca`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgres-lsp

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

postgres-lsp
<pre>   Compiling strsim v0.11.1
   Compiling anstream v0.6.18
   Compiling streaming-iterator v0.1.9
   Compiling biome_string_case v0.5.8
   Compiling biome_unicode_table v0.5.7
   Compiling clap_lex v0.7.4
   Compiling getrandom v0.3.3
error: failed to run custom build command for `pgt_treesitter_grammar v0.0.0 (/build/postgres-language-server/crates/pgt_treesitter_grammar)`

Caused by:
  process didn&#x27;t exit successfully: `/build/postgres-language-server/target/release/build/pgt_treesitter_grammar-49e4fd556d0feb45/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=grammar.js

  --- stderr

  thread &#x27;main&#x27; panicked at crates/pgt_treesitter_grammar/build.rs:26:17:
  tree-sitter CLI not found. Please install it with: `just install`
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
