From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages: various fixes
Date: Thu, 21 May 2026 09:48:06 +0000
Message-ID: <522582.c4506886072@nixpkgs.nixlore.dev>
In-Reply-To: <522582@nixpkgs.nixlore.dev>
References: <522582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522582#issuecomment-4506886072
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522582`
Commit: `84bfc5e8cb92a1d02ccdbf8270eac3fdb82a2e4f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.executorch
- python313Packages.torchtune

  :white_check_mark: 7 packages built:

- ggshield
- python313Packages.kagglehub
- python313Packages.model-signing
- python313Packages.sigstore
- python314Packages.kagglehub
- python314Packages.model-signing
- python314Packages.sigstore

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- ggshield
- python313Packages.kagglehub
- python313Packages.model-signing
- python313Packages.sigstore
- python314Packages.kagglehub
- python314Packages.model-signing
- python314Packages.sigstore

---
### `x86_64-darwin`

  :white_check_mark: 5 packages built:

- ggshield
- python313Packages.model-signing
- python313Packages.sigstore
- python314Packages.model-signing
- python314Packages.sigstore

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- python313Packages.kagglehub
- python313Packages.torchtune
- python314Packages.kagglehub

  :white_check_mark: 5 packages built:

- ggshield
- python313Packages.model-signing
- python313Packages.sigstore
- python314Packages.model-signing
- python314Packages.sigstore

---

python313Packages.kagglehub
<pre>ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_download_no_integrity_check - SystemExit: 1
ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_download_with_integrity_check - SystemExit: 1
ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_get_user_agent - SystemExit: 1
ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_get_user_agent_colab - SystemExit: 1
ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_get_user_agent_keras_hub - SystemExit: 1
ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_get_user_agent_keras_nlp - SystemExit: 1
ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_get_user_agent_kkb - SystemExit: 1
ERROR tests/test_model_upload.py::TestModelUpload::test_model_upload_instance_with_nested_directories - SystemExit: 1
ERROR tests/test_model_upload.py::TestModelUpload::test_model_upload_instance_with_valid_handle - SystemExit: 1
ERROR tests/test_model_upload.py::TestModelUpload::test_model_upload_resumable - SystemExit: 1
ERROR tests/test_model_upload.py::TestModelUpload::test_model_upload_version_with_valid_handle - SystemExit: 1
ERROR tests/test_model_upload.py::TestModelUpload::test_model_upload_with_directory_structure - SystemExit: 1
ERROR tests/test_model_upload.py::TestModelUpload::test_model_upload_with_ignore_patterns - SystemExit: 1
ERROR tests/test_model_upload.py::TestModelUpload::test_model_upload_with_invalid_handle - SystemExit: 1
ERROR tests/test_model_upload.py::TestModelUpload::test_model_upload_with_invalid_license_fails - SystemExit: 1
ERROR tests/test_model_upload.py::TestModelUpload::test_model_upload_with_none_license - SystemExit: 1
ERROR tests/test_model_upload.py::TestModelUpload::test_model_upload_with_too_many_files - SystemExit: 1
ERROR tests/test_model_upload.py::TestModelUpload::test_model_upload_without_license - SystemExit: 1
ERROR tests/test_model_upload.py::TestModelUpload::test_single_file_upload - SystemExit: 1
===== 5 failed, 235 passed, 1 deselected, 3 warnings, 38 errors in 44.50s ======</pre>

python314Packages.kagglehub
<pre>                    )

                    if sys.platform == &quot;darwin&quot; and port == 5000:
                        print(
                            &quot;On macOS, try searching for and disabling&quot;
                            &quot; &#x27;AirPlay Receiver&#x27; in System Settings.&quot;,
                            file=sys.stderr,
                        )

&gt;               sys.exit(1)
E               SystemExit: 1

/nix/store/jv21p7adlwinp85mjhx4417a3ra3pxr6-python3.14-werkzeug-3.1.6/lib/python3.14/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
Address already in use
Port 7777 is in use by another program. Either identify and stop that program, or start the server with a different port.
=========================== short test summary info ============================
ERROR tests/test_auth.py::TestAuth::test_capture_logger_output - SystemExit: 1
ERROR tests/test_auth.py::TestAuth::test_login_raises_error_with_empty_api_token - SystemExit: 1
================= 276 passed, 1 deselected, 2 errors in 41.37s =================</pre>
