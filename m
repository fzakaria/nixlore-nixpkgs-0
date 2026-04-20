From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bravado: init at 12.0.1
Date: Mon, 20 Apr 2026 22:25:37 +0000
Message-ID: <511895.c4284662106@nixpkgs.nixlore.dev>
In-Reply-To: <511895@nixpkgs.nixlore.dev>
References: <511895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511895#issuecomment-4284662106
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511895`
Commit: [`a0d1b1b0a6d2e667484d3920786b2746fdee055f`](https://github.com/NixOS/nixpkgs/commit/a0d1b1b0a6d2e667484d3920786b2746fdee055f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0d1b1b0a6d2e667484d3920786b2746fdee055f..pull/511895/head))
Merge: [`b004328992f60846fde3fa45b6371570b340b98f`](https://github.com/NixOS/nixpkgs/commit/b004328992f60846fde3fa45b6371570b340b98f)

Logs: https://github.com/Gigahawk/nixpkgs-review-gha/actions/runs/24693276555

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.bravado
- python313Packages.bravado.dist
- python314Packages.bravado
- python314Packages.bravado.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.bravado
- python313Packages.bravado.dist
- python314Packages.bravado
- python314Packages.bravado.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.bravado
- python313Packages.bravado.dist
- python314Packages.bravado
- python314Packages.bravado.dist

---

Error logs: `x86_64-darwin`

python313Packages.bravado
<pre>ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_unsanitized_resource_and_param[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_unsanitized_param_as_header[result] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_unsanitized_param_as_header[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_multiple_requests - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_post_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_non_string_headers - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_msgpack_support - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_following_redirects - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_redirects_are_not_followed - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_timeout_errors_are_thrown_as_BravadoTimeoutError - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_request_timeout_errors_are_thrown_as_BravadoTimeoutError - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_timeout_errors_are_thrown_as_BravadoTimeoutError[result] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_timeout_errors_are_thrown_as_BravadoTimeoutError[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_timeout_errors_are_catchable_with_original_exception_types - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_connection_errors_are_thrown_as_BravadoConnectionError - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_connection_errors_are_catchable_with_original_exception_types - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_connection_errors_are_thrown_as_BravadoConnectionError[result] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_connection_errors_are_thrown_as_BravadoConnectionError[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_timeout_error_not_throws_BravadoTimeoutError_if_no_timeout_errors_specified - PermissionError: [Errno 1] Operation not permitted
===== 159 passed, 1 xfailed, 1 xpassed, 860 warnings, 66 errors in 13.20s ======</pre>

python314Packages.bravado
<pre>ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_unsanitized_resource_and_param[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_unsanitized_param_as_header[result] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_unsanitized_param_as_header[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_multiple_requests - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_post_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_non_string_headers - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_msgpack_support - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_following_redirects - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_redirects_are_not_followed - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_timeout_errors_are_thrown_as_BravadoTimeoutError - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_request_timeout_errors_are_thrown_as_BravadoTimeoutError - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_timeout_errors_are_thrown_as_BravadoTimeoutError[result] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_timeout_errors_are_thrown_as_BravadoTimeoutError[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_timeout_errors_are_catchable_with_original_exception_types - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_connection_errors_are_thrown_as_BravadoConnectionError - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_connection_errors_are_catchable_with_original_exception_types - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_connection_errors_are_thrown_as_BravadoConnectionError[result] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_connection_errors_are_thrown_as_BravadoConnectionError[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_timeout_error_not_throws_BravadoTimeoutError_if_no_timeout_errors_specified - PermissionError: [Errno 1] Operation not permitted
===== 159 passed, 1 xfailed, 1 xpassed, 860 warnings, 66 errors in 13.92s ======</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.bravado
- python313Packages.bravado.dist
- python314Packages.bravado
- python314Packages.bravado.dist

---

Error logs: `aarch64-darwin`

python313Packages.bravado
<pre>ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_unsanitized_resource_and_param[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_unsanitized_param_as_header[result] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_unsanitized_param_as_header[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_multiple_requests - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_post_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_non_string_headers - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_msgpack_support - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_following_redirects - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_redirects_are_not_followed - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_timeout_errors_are_thrown_as_BravadoTimeoutError - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_request_timeout_errors_are_thrown_as_BravadoTimeoutError - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_timeout_errors_are_thrown_as_BravadoTimeoutError[result] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_timeout_errors_are_thrown_as_BravadoTimeoutError[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_timeout_errors_are_catchable_with_original_exception_types - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_connection_errors_are_thrown_as_BravadoConnectionError - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_connection_errors_are_catchable_with_original_exception_types - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_connection_errors_are_thrown_as_BravadoConnectionError[result] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_connection_errors_are_thrown_as_BravadoConnectionError[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_timeout_error_not_throws_BravadoTimeoutError_if_no_timeout_errors_specified - PermissionError: [Errno 1] Operation not permitted
====== 159 passed, 1 xfailed, 1 xpassed, 860 warnings, 66 errors in 3.35s ======</pre>

python314Packages.bravado
<pre>ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_unsanitized_resource_and_param[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_unsanitized_param_as_header[result] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_unsanitized_param_as_header[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_multiple_requests - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_post_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_non_string_headers - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_msgpack_support - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_following_redirects - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_redirects_are_not_followed - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_timeout_errors_are_thrown_as_BravadoTimeoutError - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_request_timeout_errors_are_thrown_as_BravadoTimeoutError - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_timeout_errors_are_thrown_as_BravadoTimeoutError[result] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_timeout_errors_are_thrown_as_BravadoTimeoutError[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_timeout_errors_are_catchable_with_original_exception_types - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_connection_errors_are_thrown_as_BravadoConnectionError - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_connection_errors_are_catchable_with_original_exception_types - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_connection_errors_are_thrown_as_BravadoConnectionError[result] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_swagger_client_connection_errors_are_thrown_as_BravadoConnectionError[response] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/integration/requests_client_test.py::TestServerRequestsClientFake::test_timeout_error_not_throws_BravadoTimeoutError_if_no_timeout_errors_specified - PermissionError: [Errno 1] Operation not permitted
====== 159 passed, 1 xfailed, 1 xpassed, 860 warnings, 66 errors in 2.77s ======</pre>
