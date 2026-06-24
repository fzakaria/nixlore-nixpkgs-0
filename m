From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briefcase: init at 0.4.4
Date: Wed, 24 Jun 2026 06:01:54 +0000
Message-ID: <534663.c4786345880@nixpkgs.nixlore.dev>
In-Reply-To: <534663@nixpkgs.nixlore.dev>
References: <534663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534663#issuecomment-4786345880
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#534663](https://github.com/NixOS/nixpkgs/pull/534663)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 534663`
Commit: [`cae1176103df727ac16d5f72a0677872b24f7126`](https://github.com/NixOS/nixpkgs/commit/cae1176103df727ac16d5f72a0677872b24f7126) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cae1176103df727ac16d5f72a0677872b24f7126..pull/534663/head))
Merge: [`9bb5f8e647af0c97a91723657c41a61eeb3730c6`](https://github.com/NixOS/nixpkgs/commit/9bb5f8e647af0c97a91723657c41a61eeb3730c6)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/28078048354

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.briefcase
- python313Packages.briefcase.dist
- python314Packages.briefcase
- python314Packages.briefcase.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.briefcase
- python313Packages.briefcase.dist
- python314Packages.briefcase
- python314Packages.briefcase.dist

---

Error logs: `aarch64-linux`

python313Packages.briefcase
<pre>                   % (self._mock_name or &#x27;mock&#x27;,
                      self.call_count,
                      self._calls_repr()))
&gt;           raise AssertionError(msg)
E           AssertionError: Expected &#x27;mock&#x27; to be called once. Called 0 times.

/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/lib/python3.13/unittest/mock.py:990: AssertionError
----------------------------- Captured stdout call -----------------------------

[android_sdk] The Android SDK was not found; downloading and installing...
To use an existing Android SDK instance, specify its root directory path in the ANDROID_HOME environment variable.

=========================== short test summary info ============================
FAILED tests/integrations/android_sdk/AndroidSDK/test_verify.py::test_download_sdk - briefcase.exceptions.IncompatibleToolError: Briefcase cannot install Androi...
FAILED tests/integrations/android_sdk/AndroidSDK/test_verify.py::test_upgrade_existing_sdk - briefcase.exceptions.IncompatibleToolError: Briefcase cannot install Androi...
FAILED tests/integrations/android_sdk/AndroidSDK/test_verify.py::test_download_sdk_legacy_install - briefcase.exceptions.IncompatibleToolError: Briefcase cannot install Androi...
FAILED tests/integrations/android_sdk/AndroidSDK/test_verify.py::test_download_sdk_if_sdkmanager_not_executable - briefcase.exceptions.IncompatibleToolError: Briefcase cannot install Androi...
FAILED tests/integrations/android_sdk/AndroidSDK/test_verify.py::test_raises_networkfailure_on_connectionerror - briefcase.exceptions.IncompatibleToolError: Briefcase cannot install Androi...
FAILED tests/integrations/android_sdk/AndroidSDK/test_verify.py::test_detects_bad_zipfile - AssertionError: Expected &#x27;mock&#x27; to be called once. Called 0 times.
========== 6 failed, 3725 passed, 69 skipped, 23 deselected in 32.38s ==========</pre>

python314Packages.briefcase
<pre>                   % (self._mock_name or &#x27;mock&#x27;,
                      self.call_count,
                      self._calls_repr()))
&gt;           raise AssertionError(msg)
E           AssertionError: Expected &#x27;mock&#x27; to be called once. Called 0 times.

/nix/store/rl4kma7jrdrmy725x7369n7wlmdy9is6-python3-3.14.4/lib/python3.14/unittest/mock.py:997: AssertionError
----------------------------- Captured stdout call -----------------------------

[android_sdk] The Android SDK was not found; downloading and installing...
To use an existing Android SDK instance, specify its root directory path in the ANDROID_HOME environment variable.

=========================== short test summary info ============================
FAILED tests/integrations/android_sdk/AndroidSDK/test_verify.py::test_download_sdk - briefcase.exceptions.IncompatibleToolError: Briefcase cannot install Androi...
FAILED tests/integrations/android_sdk/AndroidSDK/test_verify.py::test_upgrade_existing_sdk - briefcase.exceptions.IncompatibleToolError: Briefcase cannot install Androi...
FAILED tests/integrations/android_sdk/AndroidSDK/test_verify.py::test_download_sdk_legacy_install - briefcase.exceptions.IncompatibleToolError: Briefcase cannot install Androi...
FAILED tests/integrations/android_sdk/AndroidSDK/test_verify.py::test_download_sdk_if_sdkmanager_not_executable - briefcase.exceptions.IncompatibleToolError: Briefcase cannot install Androi...
FAILED tests/integrations/android_sdk/AndroidSDK/test_verify.py::test_raises_networkfailure_on_connectionerror - briefcase.exceptions.IncompatibleToolError: Briefcase cannot install Androi...
FAILED tests/integrations/android_sdk/AndroidSDK/test_verify.py::test_detects_bad_zipfile - AssertionError: Expected &#x27;mock&#x27; to be called once. Called 0 times.
========== 6 failed, 3725 passed, 69 skipped, 23 deselected in 33.05s ==========</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.briefcase
- python313Packages.briefcase.dist
- python314Packages.briefcase
- python314Packages.briefcase.dist

---

Error logs: `x86_64-darwin`

python313Packages.briefcase
<pre>FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[image/gif] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[message/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[model/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[multipart/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[text/markdown] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[video/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_default_mime_type - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_macOS_config_with_list_of_single_content_type[com.adobe.pdf] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_macOS_config_with_list_of_single_content_type[ls_item_content_types1] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/platforms/linux/system/test_run.py::test_supported_host_os_docker - briefcase.exceptions.BriefcaseCommandError:
FAILED tests/platforms/macOS/app/package/test_ditto.py::test_ditto - PermissionError: [Errno 1] Operation not permitted: &#x27;/usr/bin/ditto&#x27;
FAILED tests/platforms/macOS/app/package/test_package.py::test_verify - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/app/test_open.py::test_open - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/xcode/test_open.py::test_open - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/xcode/test_package.py::test_verify - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/test_mainline.py::test_command_warning - assert 200 == 0
FAILED tests/test_mainline.py::test_unknown_command_error - Failed: DID NOT RAISE &lt;class &#x27;ValueError&#x27;&gt;
FAILED tests/test_mainline.py::test_interrupted_command - assert 200 == -42
FAILED tests/test_mainline.py::test_interrupted_command_with_log - assert 200 == -42
==== 41 failed, 3712 passed, 47 skipped, 23 deselected in 77.41s (0:01:17) =====</pre>

python314Packages.briefcase
<pre>FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[image/gif] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[message/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[model/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[multipart/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[text/markdown] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[video/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_default_mime_type - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_macOS_config_with_list_of_single_content_type[com.adobe.pdf] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_macOS_config_with_list_of_single_content_type[ls_item_content_types1] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/platforms/linux/system/test_run.py::test_supported_host_os_docker - briefcase.exceptions.BriefcaseCommandError:
FAILED tests/platforms/macOS/app/package/test_ditto.py::test_ditto - PermissionError: [Errno 1] Operation not permitted: &#x27;/usr/bin/ditto&#x27;
FAILED tests/platforms/macOS/app/package/test_package.py::test_verify - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/app/test_open.py::test_open - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/xcode/test_open.py::test_open - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/xcode/test_package.py::test_verify - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/test_mainline.py::test_command_warning - assert 200 == 0
FAILED tests/test_mainline.py::test_unknown_command_error - Failed: DID NOT RAISE &lt;class &#x27;ValueError&#x27;&gt;
FAILED tests/test_mainline.py::test_interrupted_command - assert 200 == -42
FAILED tests/test_mainline.py::test_interrupted_command_with_log - assert 200 == -42
==== 41 failed, 3712 passed, 47 skipped, 23 deselected in 79.71s (0:01:19) =====</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.briefcase
- python313Packages.briefcase.dist
- python314Packages.briefcase
- python314Packages.briefcase.dist

---

Error logs: `aarch64-darwin`

python313Packages.briefcase
<pre>FAILED tests/config/test_validate_document_type_config.py::test_document_type_macOS_config_with_mimetype_single - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_macOS_config_with_mimetype_list - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_macOS_config_with_unknown_mimetype - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[application/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[audio/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[example/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[font/woff] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[haptics/ivs] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[image/gif] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[message/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[model/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[multipart/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[text/markdown] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_valid_mime_type[video/example] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_config_default_mime_type - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_macOS_config_with_list_of_single_content_type[com.adobe.pdf] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/config/test_validate_document_type_config.py::test_document_type_macOS_config_with_list_of_single_content_type[ls_item_content_types1] - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/CoreSe...
FAILED tests/platforms/linux/system/test_run.py::test_supported_host_os_docker - briefcase.exceptions.BriefcaseCommandError:
FAILED tests/platforms/macOS/app/package/test_ditto.py::test_ditto - PermissionError: [Errno 1] Operation not permitted: &#x27;/usr/bin/ditto&#x27;
========= 33 failed, 3720 passed, 47 skipped, 23 deselected in 40.09s ==========</pre>
