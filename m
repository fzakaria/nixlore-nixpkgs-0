From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.mypy-boto3-*: updates
Date: Tue, 20 Oct 2026 18:53:42 +0000
Message-ID: <576482.c6298685721@nixpkgs.nixlore.dev>
In-Reply-To: <576482@nixpkgs.nixlore.dev>
References: <576482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576482#issuecomment-6298685721
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576482`
Commit: `9ca9dc6b577843f28a410a789c11181e846286a6`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- aws-sam-cli

  ✅ 46 packages built:

- python313Packages.botocore-stubs
- python313Packages.boto3-stubs
- python313Packages.mypy-boto3-codedeploy
- python313Packages.mypy-boto3-guardduty
- python313Packages.mypy-boto3-iotwireless
- python313Packages.mypy-boto3-logs
- python313Packages.mypy-boto3-opensearch
- python313Packages.mypy-boto3-workspaces
- python313Packages.mypy-boto3-xray
- python313Packages.types-aiobotocore
- python314Packages.boto3-stubs
- python314Packages.botocore-stubs
- python313Packages.mypy-boto3-controltower
- python313Packages.mypy-boto3-codestar-notifications
- python313Packages.mypy-boto3-emr-containers
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-amplify
- python313Packages.mypy-boto3-databrew
- python313Packages.mypy-boto3-grafana
- python313Packages.mypy-boto3-codepipeline
- python313Packages.mypy-boto3-cloudwatch
- python313Packages.mypy-boto3-codecommit
- python314Packages.mypy-boto3-amplify
- python313Packages.mypy-boto3-drs
- python314Packages.mypy-boto3-ecs
- python314Packages.mypy-boto3-grafana
- python314Packages.mypy-boto3-guardduty
- python314Packages.mypy-boto3-iotwireless
- python314Packages.mypy-boto3-logs
- python314Packages.mypy-boto3-opensearch
- python314Packages.mypy-boto3-workspaces
- python314Packages.mypy-boto3-xray
- python314Packages.mypy-boto3-codecommit
- python314Packages.types-aiobotocore
- python314Packages.mypy-boto3-cloudwatch
- python313Packages.mypy-boto3-ecs
- python314Packages.mypy-boto3-codedeploy
- python314Packages.mypy-boto3-codepipeline
- python314Packages.mypy-boto3-codestar-notifications
- python313Packages.mypy-boto3-dynamodb
- python314Packages.mypy-boto3-controltower
- python314Packages.mypy-boto3-databrew
- python314Packages.mypy-boto3-connect
- python314Packages.mypy-boto3-drs
- python314Packages.mypy-boto3-dynamodb
- python314Packages.mypy-boto3-emr-containers

---

aws-sam-cli
<pre>FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_hook_package_with_only_hook_id_option - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/package/core/test_options.py::TestOptions::test_all_options_formatted - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[3...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_hook_package_with_other_options - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_hook_package_with_other_options_from_sam_config - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_hook_package_with_skipping_prepare_hook_and_built_path_does_not_exist - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/remote/invoke/core/test_options.py::TestOptions::test_all_options_formatted - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[1...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_hook_package_with_skipping_prepare_hook_and_built_path_exists - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_hook_package_with_use_container_and_build_image - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/remote/test_event/core/test_options.py::TestOptions::test_all_options_formatted_0 - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[7...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_hook_package_with_use_container_false_and_no_build_image - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/remote/test_event/core/test_options.py::TestOptions::test_all_options_formatted_1 - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[5...
FAILED tests/unit/commands/validate/core/test_options.py::TestOptions::test_all_options_formatted - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[9...
FAILED tests/unit/commands/remote/test_event/core/test_options.py::TestOptions::test_all_options_formatted_2 - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[5...
FAILED tests/unit/commands/remote/test_event/core/test_options.py::TestOptions::test_all_options_formatted_3 - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[9...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_parameter_hook_with_valid_absolute_project_root_directory - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_parameter_hook_with_valid_relative_project_root_directory - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/remote/execution/core/test_options.py::TestRemoteExecutionOptions::test_get_options_formatted - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[6...
FAILED tests/unit/commands/remote/execution/core/test_options.py::TestRemoteExecutionOptions::test_history_options_formatted - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[6...
FAILED tests/unit/commands/remote/execution/core/test_options.py::TestRemoteExecutionOptions::test_stop_options_formatted - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[1...
= 27 failed, 6927 passed, 11 skipped, 8 warnings, 28 subtests passed in 20.60s =</pre>
