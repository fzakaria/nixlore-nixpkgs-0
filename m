From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] python3Packages.mypy-boto3-*: updates
Date: Wed, 21 Oct 2026 21:02:19 +0000
Message-ID: <576752.c6326480289@nixpkgs.nixlore.dev>
In-Reply-To: <576752@nixpkgs.nixlore.dev>
References: <576752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576752#issuecomment-6326480289
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576752`
Commit: `c41654755f182a89f66401e99431fcb5319b6087`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- aws-sam-cli

  ✅ 20 packages built:

- python313Packages.botocore-stubs
- python313Packages.boto3-stubs
- python314Packages.botocore-stubs
- python314Packages.boto3-stubs
- python314Packages.mypy-boto3-cloudwatch
- python314Packages.mypy-boto3-rds
- python314Packages.types-aiobotocore
- python313Packages.mypy-boto3-rds
- python313Packages.types-aiobotocore
- python313Packages.mypy-boto3-elasticache
- python314Packages.mypy-boto3-cleanrooms
- python313Packages.mypy-boto3-marketplace-catalog
- python314Packages.mypy-boto3-elasticache
- python313Packages.mypy-boto3-dynamodb
- python314Packages.mypy-boto3-marketplace-catalog
- python313Packages.mypy-boto3-cleanrooms
- python313Packages.mypy-boto3-ecs
- python313Packages.mypy-boto3-cloudwatch
- python314Packages.mypy-boto3-ecs
- python314Packages.mypy-boto3-dynamodb

---

aws-sam-cli
<pre>FAILED tests/unit/commands/init/core/test_options.py::TestOptions::test_all_options_formatted - AssertionError: Lists differ: [&#x27;app_template&#x27;, &#x27;application_insights&#x27;, &#x27;a[2...
FAILED tests/unit/commands/deploy/core/test_options.py::TestOptions::test_all_options_formatted - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;capabilities&#x27;, &#x27;config_e[5...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_hook_package_with_other_options_from_sam_config - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_hook_package_with_skipping_prepare_hook_and_built_path_does_not_exist - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/validate/core/test_options.py::TestOptions::test_all_options_formatted - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[9...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_hook_package_with_skipping_prepare_hook_and_built_path_exists - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/remote/invoke/core/test_options.py::TestOptions::test_all_options_formatted - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[1...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_hook_package_with_use_container_and_build_image - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_hook_package_with_use_container_false_and_no_build_image - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_parameter_hook_with_valid_absolute_project_root_directory - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/remote/test_event/core/test_options.py::TestOptions::test_all_options_formatted_0 - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[7...
FAILED tests/unit/commands/remote/test_event/core/test_options.py::TestOptions::test_all_options_formatted_1 - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[5...
FAILED tests/unit/commands/remote/test_event/core/test_options.py::TestOptions::test_all_options_formatted_2 - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[5...
FAILED tests/unit/commands/_utils/custom_options/test_hook_package_id_option.py::TestHookPackageIdOption::test_valid_parameter_hook_with_valid_relative_project_root_directory - TypeError: &#x27;&lt;&#x27; not supported between instances of &#x27;ParameterSource&#x27; and &#x27;Ma...
FAILED tests/unit/commands/remote/execution/core/test_options.py::TestRemoteExecutionOptions::test_get_options_formatted - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[6...
FAILED tests/unit/commands/remote/execution/core/test_options.py::TestRemoteExecutionOptions::test_history_options_formatted - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[6...
FAILED tests/unit/commands/remote/execution/core/test_options.py::TestRemoteExecutionOptions::test_stop_options_formatted - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[1...
FAILED tests/unit/commands/remote/test_event/core/test_options.py::TestOptions::test_all_options_formatted_3 - AssertionError: Lists differ: [&#x27;beta_features&#x27;, &#x27;config_env&#x27;, &#x27;config_fil[9...
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_add_params_from_different_cmd_names - AssertionError: False is not true
= 28 failed, 6926 passed, 11 skipped, 8 warnings, 28 subtests passed in 20.57s =</pre>
