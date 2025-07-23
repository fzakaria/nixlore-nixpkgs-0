From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.mypy-boto-*: updates
Date: Wed, 23 Jul 2025 17:59:44 +0000
Message-ID: <427560.c3109588153@nixpkgs.nixlore.dev>
In-Reply-To: <427560@nixpkgs.nixlore.dev>
References: <427560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427560#issuecomment-3109588153
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427560`
Commit: `f80d88b2ebd575ceee9c617038b1f82d86d78fab`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 32 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.mypy-boto3-cloudfront
- python312Packages.mypy-boto3-cloudfront.dist
- python312Packages.mypy-boto3-ec2
- python312Packages.mypy-boto3-ec2.dist
- python312Packages.mypy-boto3-ecr
- python312Packages.mypy-boto3-ecr.dist
- python312Packages.mypy-boto3-emr
- python312Packages.mypy-boto3-emr.dist
- python312Packages.mypy-boto3-lambda
- python312Packages.mypy-boto3-lambda.dist
- python312Packages.mypy-boto3-neptunedata
- python312Packages.mypy-boto3-neptunedata.dist
- python312Packages.mypy-boto3-sagemaker
- python312Packages.mypy-boto3-sagemaker.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.mypy-boto3-cloudfront
- python313Packages.mypy-boto3-cloudfront.dist
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-ec2.dist
- python313Packages.mypy-boto3-ecr
- python313Packages.mypy-boto3-ecr.dist
- python313Packages.mypy-boto3-emr
- python313Packages.mypy-boto3-emr.dist
- python313Packages.mypy-boto3-lambda
- python313Packages.mypy-boto3-lambda.dist
- python313Packages.mypy-boto3-neptunedata
- python313Packages.mypy-boto3-neptunedata.dist
- python313Packages.mypy-boto3-sagemaker
- python313Packages.mypy-boto3-sagemaker.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>                   % (self._mock_name or 'mock',
                      self.call_count,
                      self._calls_repr()))
>           raise AssertionError(msg)
E           AssertionError: Expected 'telemetry_enabled' to be called once. Called 2 times.
E           Calls: [call(), call()].

/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/unittest/mock.py:990: AssertionError
=============================== warnings summary ===============================
tests/unit/commands/local/cli_common/test_invoke_context.py::TestInvokeContext_local_lambda_runner::test_must_create_runner_using_warm_containers
tests/unit/lib/utils/test_colors.py::TestColored::test_color_log_log_handlers_1
  /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/asyncio/base_events.py:764: ResourceWarning: unclosed event loop <_UnixSelectorEventLoop running=False closed=False debug=False>
    _warn(f"unclosed event loop {self!r}", ResourceWarning, source=self)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/cli/test_main.py::TestCliBase::test_prompt_skipped_when_value_set - AssertionError: Expected 'telemetry_enabled' to be called once. Called 2 ti...
=========== 1 failed, 5458 passed, 20 skipped, 2 warnings in 24.87s ============</pre>
