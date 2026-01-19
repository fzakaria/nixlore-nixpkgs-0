From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dashscope: 1.25.6 -> 1.25.9
Date: Mon, 19 Jan 2026 02:24:18 +0000
Message-ID: <481093.c3766117711@nixpkgs.nixlore.dev>
In-Reply-To: <481093@nixpkgs.nixlore.dev>
References: <481093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481093#issuecomment-3766117711
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481093`
Commit: `86fb68981df9529720b2cffcbb462b860a22d423`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.dashscope
- python314Packages.dashscope.dist

  :white_check_mark: 2 packages built:

- python313Packages.dashscope
- python313Packages.dashscope.dist

---

Error logs: `x86_64-linux`

python314Packages.dashscope
<pre>ERROR tests/test_http_api.py::TestHttpRequest::test_disable_data_inspection - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_api.py::TestHttpRequest::test_enable_data_inspection - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_api.py::TestHttpRequest::test_independent_model_sync_stream_request - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_api.py::TestHttpRequest::test_echo_request_with_file_object - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_api.py::TestHttpRequest::test_echo_request_with_generator - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_api.py::TestHttpRequest::test_send_receive_files - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_deployments_api.py::TestDeploymentRequest::test_create_deployment_tune_job - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_deployments_api.py::TestDeploymentRequest::test_list_deployment_job - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_deployments_api.py::TestDeploymentRequest::test_get_deployment_job - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_deployments_api.py::TestDeploymentRequest::test_delete_deployment_job - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_files_api.py::TestFileRequest::test_upload_files - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_files_api.py::TestFileRequest::test_list_files - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_files_api.py::TestFileRequest::test_get_file - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_files_api.py::TestFileRequest::test_delete_file - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_models_api.py::TestModelRequest::test_list_models - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_http_models_api.py::TestModelRequest::test_get_model - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_text_embedding.py::TestTextEmbeddingRequest::test_call_with_string - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_text_embedding.py::TestTextEmbeddingRequest::test_call_with_list_str - TypeError: self._frozen cannot be converted to a Python object for pickling
ERROR tests/test_text_embedding.py::TestTextEmbeddingRequest::test_call_with_opened_file - TypeError: self._frozen cannot be converted to a Python object for pickling
==== 67 passed, 5 skipped, 97 deselected, 327 warnings, 25 errors in 39.71s ====</pre>
