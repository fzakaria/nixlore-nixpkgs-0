From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weaviate-client: 4.20.5 -> 4.21.0; fix darwin build
Date: Mon, 25 May 2026 20:09:37 +0000
Message-ID: <524101.c4536926298@nixpkgs.nixlore.dev>
In-Reply-To: <524101@nixpkgs.nixlore.dev>
References: <524101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524101#issuecomment-4536926298
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524101`
Commit: [`4276aa5587f6b7b1600148bd3c5b729334b0b453`](https://github.com/NixOS/nixpkgs/commit/4276aa5587f6b7b1600148bd3c5b729334b0b453) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4276aa5587f6b7b1600148bd3c5b729334b0b453..pull/524101/head))
Merge: [`8f15da9740bfd44942b301e756eea3f8b3566391`](https://github.com/NixOS/nixpkgs/commit/8f15da9740bfd44942b301e756eea3f8b3566391)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/26411498441

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.weaviate-client
- python314Packages.weaviate-client

---

python313Packages.weaviate-client
<pre>ERROR mock_tests/test_auth.py::test_refresh - SystemExit: 1
ERROR mock_tests/test_auth.py::test_missing_scope - SystemExit: 1
ERROR mock_tests/test_auth.py::test_auth_header_without_weaviate_auth - SystemExit: 1
ERROR mock_tests/test_auth.py::test_with_simple_auth_no_oidc_via_additional_headers - SystemExit: 1
ERROR mock_tests/test_batch.py::test_ssb_canceled_stream - SystemExit: 1
ERROR mock_tests/test_collection.py::test_insufficient_permissions - SystemExit: 1
ERROR mock_tests/test_collection.py::test_return_from_bind_module - SystemExit: 1
ERROR mock_tests/test_collection.py::test_node_with_timeout[minimal] - SystemExit: 1
ERROR mock_tests/test_collection.py::test_old_version - SystemExit: 1
ERROR mock_tests/test_collection.py::test_node_with_timeout[verbose] - SystemExit: 1
ERROR mock_tests/test_collection.py::test_backup_cancel_while_create_and_restore - SystemExit: 1
ERROR mock_tests/test_collection.py::test_closed_connection - SystemExit: 1
ERROR mock_tests/test_collection.py::test_collection_exists - SystemExit: 1
ERROR mock_tests/test_collection.py::test_grpc_forbidden_exception - SystemExit: 1
ERROR mock_tests/test_tenants_get.py::test_tenants_get - SystemExit: 1
ERROR mock_tests/test_timeouts.py::test_timeout_rest_insert - SystemExit: 1
ERROR mock_tests/test_timeouts.py::test_timeout_grpc_query - SystemExit: 1
ERROR mock_tests/test_timeouts.py::test_timeout_rest_query - SystemExit: 1
ERROR mock_tests/test_timeouts.py::test_timeout_grpc_insert - SystemExit: 1
=========== 389 passed, 1 skipped, 129 warnings, 19 errors in 52.19s ===========</pre>

python314Packages.weaviate-client
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR mock_tests/test_auth.py::test_user_password - SystemExit: 1
ERROR mock_tests/test_auth.py::test_missing_scope - SystemExit: 1
ERROR mock_tests/test_auth.py::test_refresh - SystemExit: 1
ERROR mock_tests/test_auth.py::test_with_simple_auth_no_oidc_via_additional_headers - SystemExit: 1
ERROR mock_tests/test_collection.py::test_old_version - SystemExit: 1
ERROR mock_tests/test_auth.py::test_auth_header_without_weaviate_auth - SystemExit: 1
ERROR mock_tests/test_collection.py::test_closed_connection - SystemExit: 1
ERROR mock_tests/test_collection.py::test_return_from_bind_module - SystemExit: 1
ERROR mock_tests/test_collection.py::test_missing_multi_tenancy_config - SystemExit: 1
ERROR mock_tests/test_collection.py::test_year_zero - SystemExit: 1
ERROR mock_tests/test_collection.py::test_node_with_timeout[minimal] - SystemExit: 1
ERROR mock_tests/test_collection.py::test_backup_cancel_while_create_and_restore - SystemExit: 1
ERROR mock_tests/test_collection.py::test_grpc_retry_logic - SystemExit: 1
ERROR mock_tests/test_collection.py::test_grpc_client_version_header - SystemExit: 1
ERROR mock_tests/test_collection.py::test_collection_exists - SystemExit: 1
ERROR mock_tests/test_timeouts.py::test_timeout_rest_insert - SystemExit: 1
ERROR mock_tests/test_timeouts.py::test_timeout_grpc_query - SystemExit: 1
=========== 391 passed, 1 skipped, 129 warnings, 17 errors in 52.77s ===========</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.weaviate-client
- python314Packages.weaviate-client

---

python313Packages.weaviate-client
<pre>=========================== short test summary info ============================
ERROR mock_tests/test_auth.py::test_missing_scope - SystemExit: 1
ERROR mock_tests/test_auth.py::test_user_password - SystemExit: 1
ERROR mock_tests/test_auth.py::test_with_simple_auth_no_oidc_via_additional_headers - SystemExit: 1
ERROR mock_tests/test_auth.py::test_refresh - SystemExit: 1
ERROR mock_tests/test_auth.py::test_auth_header_without_weaviate_auth - SystemExit: 1
ERROR mock_tests/test_batch.py::test_ssb_canceled_stream - SystemExit: 1
ERROR mock_tests/test_collection.py::test_old_version - SystemExit: 1
ERROR mock_tests/test_collection.py::test_insufficient_permissions - SystemExit: 1
ERROR mock_tests/test_collection.py::test_closed_connection - SystemExit: 1
ERROR mock_tests/test_collection.py::test_return_from_bind_module - SystemExit: 1
ERROR mock_tests/test_collection.py::test_year_zero - SystemExit: 1
ERROR mock_tests/test_collection.py::test_node_with_timeout[verbose] - SystemExit: 1
ERROR mock_tests/test_collection.py::test_backup_cancel_while_create_and_restore - SystemExit: 1
ERROR mock_tests/test_collection.py::test_grpc_retry_logic - SystemExit: 1
ERROR mock_tests/test_collection.py::test_collection_exists - SystemExit: 1
ERROR mock_tests/test_tenants_get.py::test_tenants_get - SystemExit: 1
ERROR mock_tests/test_timeouts.py::test_timeout_grpc_insert - SystemExit: 1
ERROR mock_tests/test_timeouts.py::test_timeout_grpc_query - SystemExit: 1
=========== 390 passed, 1 skipped, 129 warnings, 18 errors in 24.56s ===========</pre>

python314Packages.weaviate-client
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR mock_tests/test_auth.py::test_missing_scope - SystemExit: 1
ERROR mock_tests/test_auth.py::test_user_password - SystemExit: 1
ERROR mock_tests/test_auth.py::test_with_simple_auth_no_oidc_via_additional_headers - SystemExit: 1
ERROR mock_tests/test_auth.py::test_refresh - SystemExit: 1
ERROR mock_tests/test_batch.py::test_ssb_canceled_stream - SystemExit: 1
ERROR mock_tests/test_auth.py::test_auth_header_without_weaviate_auth - SystemExit: 1
ERROR mock_tests/test_collection.py::test_insufficient_permissions - SystemExit: 1
ERROR mock_tests/test_collection.py::test_node_with_timeout[minimal] - SystemExit: 1
ERROR mock_tests/test_collection.py::test_missing_multi_tenancy_config - SystemExit: 1
ERROR mock_tests/test_collection.py::test_grpc_retry_logic - SystemExit: 1
ERROR mock_tests/test_collection.py::test_cluster_statistics - SystemExit: 1
ERROR mock_tests/test_collection.py::test_collection_exists - SystemExit: 1
ERROR mock_tests/test_collection.py::test_grpc_client_version_header - SystemExit: 1
ERROR mock_tests/test_timeouts.py::test_timeout_grpc_query - SystemExit: 1
ERROR mock_tests/test_timeouts.py::test_timeout_rest_insert - SystemExit: 1
ERROR mock_tests/test_timeouts.py::test_timeout_grpc_insert - SystemExit: 1
=========== 392 passed, 1 skipped, 129 warnings, 16 errors in 26.87s ===========</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.weaviate-client
- python314Packages.weaviate-client

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.weaviate-client
- python314Packages.weaviate-client
