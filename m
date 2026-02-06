From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sigstore: 4.1.0 -> 4.2.0
Date: Fri, 06 Feb 2026 03:05:07 +0000
Message-ID: <487180.c3857676705@nixpkgs.nixlore.dev>
In-Reply-To: <487180@nixpkgs.nixlore.dev>
References: <487180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487180#issuecomment-3857676705
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487180`
Commit: [`8f69ac3e52fd07797446bf4186f21aa9b8bd1afb`](https://github.com/NixOS/nixpkgs/commit/8f69ac3e52fd07797446bf4186f21aa9b8bd1afb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f69ac3e52fd07797446bf4186f21aa9b8bd1afb..pull/487180/head))
Merge: [`fa1a33c83707f6cff9ae6222e16af93159b65d27`](https://github.com/NixOS/nixpkgs/commit/fa1a33c83707f6cff9ae6222e16af93159b65d27)

Logs: https://github.com/Bot-wxt1221/nixpkgs-review-gha/actions/runs/21713573028

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore.dist

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist

  :white_check_mark: 8 packages built:

- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist

  :white_check_mark: 10 packages built:

- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore.dist

---

Error logs: `aarch64-darwin`

python314Packages.kagglehub
<pre>ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_get_user_agent - SystemExit: 1
ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_get_user_agent_colab - SystemExit: 1
ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_get_user_agent_keras_hub - SystemExit: 1
ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_get_user_agent_keras_nlp - SystemExit: 1
ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_get_user_agent_kkb - SystemExit: 1
ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_get_user_agent_torch_tune - SystemExit: 1
ERROR tests/test_kaggle_api_client.py::TestKaggleClient::test_resumable_download_with_integrity_check - SystemExit: 1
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
========== 14 failed, 131 passed, 1 deselected, 106 errors in 16.33s ===========</pre>
