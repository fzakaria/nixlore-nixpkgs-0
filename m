From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: init at 1.0.0-alpha.94
Date: Mon, 11 May 2026 15:13:02 +0000
Message-ID: <516598.c4422003055@nixpkgs.nixlore.dev>
In-Reply-To: <516598@nixpkgs.nixlore.dev>
References: <516598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516598#issuecomment-4422003055
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#516598](https://github.com/NixOS/nixpkgs/pull/516598)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516598`
Commit: [`f558ff6eee5a57a27cf15887a509e77679003c3b`](https://github.com/NixOS/nixpkgs/commit/f558ff6eee5a57a27cf15887a509e77679003c3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f558ff6eee5a57a27cf15887a509e77679003c3b..pull/516598/head))
Merge: [`f46d14703f2168dcb425814e6513bd6721dec6c9`](https://github.com/NixOS/nixpkgs/commit/f46d14703f2168dcb425814e6513bd6721dec6c9)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/25674723139

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rustfs

---

Error logs: `x86_64-linux`

rustfs
<pre>    storage::ecfs_test::tests::test_get_object_retention_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_get_object_tag_conditions_for_policy_returns_empty_without_store
    storage::ecfs_test::tests::test_get_object_tag_conditions_for_policy_version_id_returns_empty_without_store
    storage::ecfs_test::tests::test_get_object_tagging_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_put_bucket_acl_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_put_object_acl_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_put_object_legal_hold_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_put_object_lock_configuration_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_put_object_retention_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_put_object_tagging_returns_internal_error_when_store_uninitialized
    storage::rpc::node_service::tests::test_load_bucket_metadata_no_object_layer
    storage::rpc::node_service::tests::test_load_rebalance_meta
    storage::rpc::node_service::tests::test_local_storage_info
    storage::rpc::node_service::tests::test_reload_pool_meta
    storage::rpc::node_service::tests::test_reload_site_replication_config
    storage::rpc::node_service::tests::test_stop_rebalance

test result: FAILED. 988 passed; 21 failed; 5 ignored; 0 measured; 0 filtered out; finished in 2.53s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rustfs

---

Error logs: `aarch64-linux`

rustfs
<pre>    storage::ecfs_test::tests::test_get_object_retention_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_get_object_tag_conditions_for_policy_returns_empty_without_store
    storage::ecfs_test::tests::test_get_object_tag_conditions_for_policy_version_id_returns_empty_without_store
    storage::ecfs_test::tests::test_get_object_tagging_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_put_bucket_acl_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_put_object_acl_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_put_object_legal_hold_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_put_object_lock_configuration_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_put_object_retention_returns_internal_error_when_store_uninitialized
    storage::ecfs_test::tests::test_put_object_tagging_returns_internal_error_when_store_uninitialized
    storage::rpc::node_service::tests::test_load_bucket_metadata_no_object_layer
    storage::rpc::node_service::tests::test_load_rebalance_meta
    storage::rpc::node_service::tests::test_local_storage_info
    storage::rpc::node_service::tests::test_reload_pool_meta
    storage::rpc::node_service::tests::test_reload_site_replication_config
    storage::rpc::node_service::tests::test_stop_rebalance

test result: FAILED. 991 passed; 23 failed; 5 ignored; 0 measured; 0 filtered out; finished in 2.40s

error: test failed, to rerun pass `--lib`</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rustfs

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rustfs
