From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: 0.22.0 -> 0.25.0
Date: Sun, 27 Sep 2026 17:42:53 +0000
Message-ID: <567246.c5858219365@nixpkgs.nixlore.dev>
In-Reply-To: <567246@nixpkgs.nixlore.dev>
References: <567246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567246#issuecomment-5858219365
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567246 --tests`
Commit: `c9169291e0532db4ce40da61db207e0ac373b804`

---
### `x86_64-linux`

  :white_check_mark: 3 tests built:

- ramalama.tests.nocontainer
- ramalama.tests.podman
- ramalama.tests.withoutPodman

  :white_check_mark: 1 package built:

- ramalama

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- ramalama
- ramalama.tests.mlx
- ramalama.tests.nocontainer
- ramalama.tests.withoutPodman

  :white_check_mark: 1 test built:

- ramalama.tests.podman

---

ramalama
<pre>1.15s call     test/unit/test_engine.py::test_wait_for_healthy_error[exc3]
1.15s call     test/unit/test_engine.py::test_wait_for_healthy_error[exc1]
1.15s call     test/unit/test_engine.py::test_wait_for_healthy_error[exc2]
0.03s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_env_override
0.03s call     test/unit/test_sandbox_cmd.py::test_pi_default_image_env_override
0.03s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_default_value
0.02s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_negative_value
0.02s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_file_config_override
0.02s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_config_override
=========================== short test summary info ============================
FAILED test/unit/test_router_mode.py::TestServeRouter::test_nocontainer_exits - OSError: no available port could be detected. Please ensure you have enough...
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_truncated_body_raises - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_complete_body_renames - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_missing_content_length_not_treated_as_truncated - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_range_ignored_by_server_restarts_instead_of_appending - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_mismatched_range_start_is_rejected - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_mismatched_range_start_is_rejected_from_byte_zero - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_download_file_rejects_a_persistently_bad_range - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_download_file_resumes_after_truncation - PermissionError: [Errno 1] Operation not permitted
===== 1 failed, 1183 passed, 416 deselected, 2 warnings, 8 errors in 7.75s =====</pre>

ramalama.tests.withoutPodman
<pre>1.01s call     test/unit/test_engine.py::test_wait_for_healthy_error[exc1]
1.01s call     test/unit/test_engine.py::test_wait_for_healthy_error[exc3]
1.00s call     test/unit/test_engine.py::test_wait_for_healthy_error[exc0]
0.04s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_valid_values[0_0]
0.03s call     test/unit/test_sandbox_cmd.py::test_pi_default_image_env_override
0.03s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_valid_values[4096]
0.03s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_valid_values[100]
0.03s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_env_override
0.03s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_default_value
=========================== short test summary info ============================
FAILED test/unit/test_router_mode.py::TestServeRouter::test_nocontainer_exits - OSError: no available port could be detected. Please ensure you have enough...
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_truncated_body_raises - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_complete_body_renames - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_missing_content_length_not_treated_as_truncated - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_range_ignored_by_server_restarts_instead_of_appending - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_mismatched_range_start_is_rejected - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_mismatched_range_start_is_rejected_from_byte_zero - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_download_file_rejects_a_persistently_bad_range - PermissionError: [Errno 1] Operation not permitted
ERROR test/unit/test_http_client.py::TestTruncatedDownload::test_download_file_resumes_after_truncation - PermissionError: [Errno 1] Operation not permitted
===== 1 failed, 1183 passed, 416 deselected, 2 warnings, 8 errors in 8.18s =====</pre>
