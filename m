From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.1.42 -> 0.1.58
Date: Mon, 23 Mar 2026 13:57:17 +0000
Message-ID: <502565.r3991929966@nixpkgs.nixlore.dev>
In-Reply-To: <502565@nixpkgs.nixlore.dev>
References: <502565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502565#pullrequestreview-3991929966
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502565`
Commit: `103e0fb060745eebeba8d23452f8e2f93ea579d0`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- rumdl

---

Error logs: `x86_64-darwin`

rumdl
<pre>  stdout ---

    running 1 test
    test workspace_index::tests::test_vulnerable_anchors_multiple_files_same_anchor ... ok

    test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 4912 filtered out; finished in 0.00s

        PASS [   0.025s] rumdl workspace_index::tests::test_workspace_index_basic
  stdout ---

    running 1 test
    test workspace_index::tests::test_workspace_index_basic ... ok

    test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 4912 filtered out; finished in 0.00s

  TRY 3 FAIL [   0.026s] rumdl lsp::tests::test_multiple_tcp_connections
  TRY 3 FAIL [   0.025s] rumdl lsp::tests::test_tcp_server_bind
error: test run failed</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- rumdl

---

Error logs: `aarch64-darwin`

rumdl
<pre>  stdout ---

    running 1 test
    test workspace_index::tests::test_vulnerable_anchors_multiple_files_same_anchor ... ok

    test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 4912 filtered out; finished in 0.00s

        PASS [   0.010s] rumdl workspace_index::tests::test_workspace_index_basic
  stdout ---

    running 1 test
    test workspace_index::tests::test_workspace_index_basic ... ok

    test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 4912 filtered out; finished in 0.00s

  TRY 3 FAIL [   0.011s] rumdl lsp::tests::test_multiple_tcp_connections
  TRY 3 FAIL [   0.012s] rumdl lsp::tests::test_tcp_server_bind
error: test run failed</pre>
