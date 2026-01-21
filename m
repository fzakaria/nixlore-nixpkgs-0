From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stract: fix build
Date: Wed, 21 Jan 2026 13:03:04 +0000
Message-ID: <482197.c3778034634@nixpkgs.nixlore.dev>
In-Reply-To: <482197@nixpkgs.nixlore.dev>
References: <482197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482197#issuecomment-3778034634
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#482197](https://github.com/NixOS/nixpkgs/pull/482197)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482197`
Commit: [`81a464a04c476e61fd7f321eda4cd12cbc0f5206`](https://github.com/NixOS/nixpkgs/commit/81a464a04c476e61fd7f321eda4cd12cbc0f5206) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81a464a04c476e61fd7f321eda4cd12cbc0f5206..pull/482197/head))
Merge: [`b516cd5f9b86e679e5b2b905287510d2130db5f4`](https://github.com/NixOS/nixpkgs/commit/b516cd5f9b86e679e5b2b905287510d2130db5f4)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/21201669886

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stract

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stract

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- stract

---

Error logs: `x86_64-darwin`

stract
<pre>    ampc::dht::tests::test_stream
    ampc::dht_conn::tests::test_dht_conn
    crawler::robot_client::tests::test_errs_disallowed_path
    distributed::sonic::service::tests::ref_serialization
    distributed::sonic::service::tests::simple_service
    distributed::sonic::service::tests::test_connection_pool
    distributed::sonic::service::tests::test_connection_reuse
    distributed::sonic::tests::basic_arb
    entrypoint::ampc::harmonic_centrality::tests::test_simple_graph
    entrypoint::ampc::shortest_path::tests::test_simple_graph
    entrypoint::live_index::tests::test_meta_segments
    entrypoint::live_index::tests::test_replica_no_fails
    entrypoint::live_index::tests::test_replica_recovery
    entrypoint::live_index::tests::test_replica_setup_after_inserts
    entrypoint::live_index::tests::test_segment_compaction
    entrypoint::live_index::tests::test_shard_without_replica

test result: FAILED. 355 passed; 19 failed; 2 ignored; 0 measured; 0 filtered out; finished in 13.04s

error: test failed, to rerun pass `-p stract --lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- stract

---

Error logs: `aarch64-darwin`

stract
<pre>    ampc::dht::tests::test_stream
    ampc::dht_conn::tests::test_dht_conn
    crawler::robot_client::tests::test_errs_disallowed_path
    distributed::sonic::service::tests::ref_serialization
    distributed::sonic::service::tests::simple_service
    distributed::sonic::service::tests::test_connection_pool
    distributed::sonic::service::tests::test_connection_reuse
    distributed::sonic::tests::basic_arb
    entrypoint::ampc::harmonic_centrality::tests::test_simple_graph
    entrypoint::ampc::shortest_path::tests::test_simple_graph
    entrypoint::live_index::tests::test_meta_segments
    entrypoint::live_index::tests::test_replica_no_fails
    entrypoint::live_index::tests::test_replica_recovery
    entrypoint::live_index::tests::test_replica_setup_after_inserts
    entrypoint::live_index::tests::test_segment_compaction
    entrypoint::live_index::tests::test_shard_without_replica

test result: FAILED. 355 passed; 19 failed; 2 ignored; 0 measured; 0 filtered out; finished in 8.04s

error: test failed, to rerun pass `-p stract --lib`</pre>
