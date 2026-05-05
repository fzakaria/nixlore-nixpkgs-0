From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnx: unstable-2022-06-25 -> 0.9.0-master
Date: Tue, 05 May 2026 11:47:03 +0000
Message-ID: <516823.c4378897110@nixpkgs.nixlore.dev>
In-Reply-To: <516823@nixpkgs.nixlore.dev>
References: <516823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516823#issuecomment-4378897110
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516823`
Commit: [`61ccc33e3b73a96134a585180bd12839baec910a`](https://github.com/NixOS/nixpkgs/commit/61ccc33e3b73a96134a585180bd12839baec910a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61ccc33e3b73a96134a585180bd12839baec910a..pull/516823/head))
Merge: [`66c17e90bd690923bc0e8aa9154f0c733bd05027`](https://github.com/NixOS/nixpkgs/commit/66c17e90bd690923bc0e8aa9154f0c733bd05027)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25373792544

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lnx

---
### `aarch64-linux`

  :x: 1 package failed to build:

- lnx

---

Error logs: `aarch64-linux`

lnx
<pre> 2026-05-05T11:41:41.096Z DEBUG tantivy::directory::mmap_directory    &gt; Atomic Write &quot;.managed.json&quot;
 2026-05-05T11:41:41.096Z DEBUG tantivy::directory::mmap_directory    &gt; Atomic Write &quot;meta.json&quot;
 2026-05-05T11:41:41.099Z DEBUG tantivy::indexer::segment_updater     &gt; Saved metas Ok(&quot;{\n  \&quot;index_settings\&quot;: {\n    \&quot;docstore_compression\&quot;: \&quot;lz4\&quot;,\n    \&quot;docstore_blocksize\&quot;: 16384\n  },\n  \&quot;segments\&quot;: [],\n  \&quot;schema\&quot;: [\n    {\n      \&quot;name\&quot;: \&quot;_id\&quot;,\n      \&quot;type\&quot;: \&quot;u64\&quot;,\n      \&quot;options\&quot;: {\n        \&quot;indexed\&quot;: true,\n        \&quot;fieldnorms\&quot;: true,\n        \&quot;fast\&quot;: \&quot;single\&quot;,\n        \&quot;stored\&quot;: true\n      }\n    },\n    {\n      \&quot;name\&quot;: \&quot;description\&quot;,\n      \&quot;type\&quot;: \&quot;text\&quot;,\n      \&quot;options\&quot;: {\n        \&quot;indexing\&quot;: {\n          \&quot;record\&quot;: \&quot;basic\&quot;,\n          \&quot;fieldnorms\&quot;: true,\n          \&quot;tokenizer\&quot;: \&quot;raw\&quot;\n        },\n        \&quot;stored\&quot;: false,\n        \&quot;fast\&quot;: false\n      }\n    },\n    {\n      \&quot;name\&quot;: \&quot;count\&quot;,\n      \&quot;type\&quot;: \&quot;u64\&quot;,\n      \&quot;options\&quot;: {\n        \&quot;indexed\&quot;: true,\n        \&quot;fieldnorms\&quot;: true,\n        \&quot;fast\&quot;: \&quot;single\&quot;,\n        \&quot;stored\&quot;: true\n      }\n    },\n    {\n      \&quot;name\&quot;: \&quot;title\&quot;,\n      \&quot;type\&quot;: \&quot;text\&quot;,\n      \&quot;options\&quot;: {\n        \&quot;indexing\&quot;: {\n          \&quot;record\&quot;: \&quot;position\&quot;,\n          \&quot;fieldnorms\&quot;: true,\n          \&quot;tokenizer\&quot;: \&quot;default\&quot;\n        },\n        \&quot;stored\&quot;: true,\n        \&quot;fast\&quot;: false\n      }\n    },\n    {\n      \&quot;name\&quot;: \&quot;category\&quot;,\n      \&quot;type\&quot;: \&quot;facet\&quot;,\n      \&quot;options\&quot;: {\n        \&quot;stored\&quot;: true\n      }\n    }\n  ],\n  \&quot;opstamp\&quot;: 0\n}&quot;)
 2026-05-05T11:41:41.099Z DEBUG tantivy::directory::mmap_directory    &gt; Open Write &quot;5bc5db7d64cd4bb186f0683ab26bc001.fast&quot;
 2026-05-05T11:41:41.099Z DEBUG tantivy::directory::mmap_directory    &gt; Atomic Write &quot;.managed.json&quot;
 2026-05-05T11:41:41.103Z DEBUG tantivy::directory::mmap_directory    &gt; Open Write &quot;.tantivy-meta.lock&quot;
 2026-05-05T11:41:41.103Z DEBUG tantivy::directory::mmap_directory    &gt; Open Write &quot;5bc5db7d64cd4bb186f0683ab26bc001.fieldnorm&quot;
 2026-05-05T11:41:41.103Z DEBUG tantivy::directory::mmap_directory    &gt; Atomic Write &quot;.managed.json&quot;
 2026-05-05T11:41:41.103Z INFO  tantivy::directory::file_watcher      &gt; Meta file &quot;/build/.tmpyoVX1f/meta.json&quot; was modified
 2026-05-05T11:41:41.103Z DEBUG tantivy::directory::mmap_directory    &gt; Open Write &quot;.tantivy-meta.lock&quot;
 2026-05-05T11:41:41.103Z DEBUG tantivy::directory::mmap_directory    &gt; Open Write &quot;.tantivy-writer.lock&quot;
test index::tests::search_fast_fuzzy_expect_ok ... ok
 2026-05-05T11:41:41.103Z DEBUG tantivy::directory::mmap_directory    &gt; Open Write &quot;5bc5db7d64cd4bb186f0683ab26bc001.term&quot;
 2026-05-05T11:41:41.103Z DEBUG tantivy::directory::mmap_directory    &gt; Atomic Write &quot;.managed.json&quot;
 2026-05-05T11:41:41.104Z DEBUG tantivy::directory::mmap_directory    &gt; Open Write &quot;5bc5db7d64cd4bb186f0683ab26bc001.idx&quot;
 2026-05-05T11:41:41.104Z DEBUG tantivy::directory::mmap_directory    &gt; Atomic Write &quot;.managed.json&quot;
error: test failed, to rerun pass `-p search-index --lib`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/aarch64-unknown-linux-gnu/release/deps/search_index-d63cb4be8d157b5a` (signal: 6, SIGABRT: process abort signal)</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lnx

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lnx
