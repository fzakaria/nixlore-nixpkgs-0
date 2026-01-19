From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dashscope: 1.25.6 -> 1.25.9
Date: Mon, 19 Jan 2026 02:24:23 +0000
Message-ID: <481093.c3766117854@nixpkgs.nixlore.dev>
In-Reply-To: <481093@nixpkgs.nixlore.dev>
References: <481093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481093#issuecomment-3766117854
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481093`
Commit: `86fb68981df9529720b2cffcbb462b860a22d423`

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.dashscope
- python313Packages.dashscope.dist
- python314Packages.dashscope
- python314Packages.dashscope.dist

---

Error logs: `aarch64-linux`

python313Packages.dashscope
<pre>tests/test_http_fine_tunes_api.py: 1 warning
tests/test_messages.py: 1 warning
tests/test_rerank.py: 1 warning
tests/test_runs.py: 1 warning
tests/test_sketch_image_synthesis.py: 1 warning
tests/test_threads.py: 1 warning
tests/test_tokenization.py: 1 warning
tests/test_understanding.py: 1 warning
  /nix/store/y88crn50yx35fiiwcjx6xqwi6ahk7mlq-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=538) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_messages.py::TestMessages::test_create - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_messages.py::TestMessages::test_update - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_messages.py::TestMessages::test_retrieve - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_messages.py::TestMessages::test_list - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_messages.py::TestMessages::test_list_message_files - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_messages.py::TestMessages::test_retrieve_message_file - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
==== 6 failed, 86 passed, 5 skipped, 97 deselected, 339 warnings in 54.75s =====</pre>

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
==== 67 passed, 5 skipped, 97 deselected, 327 warnings, 25 errors in 41.36s ====</pre>
