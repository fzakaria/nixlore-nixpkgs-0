From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.mypy-boto3-*: updates
Date: Sun, 04 Jan 2026 22:26:20 +0000
Message-ID: <476973.c3708482192@nixpkgs.nixlore.dev>
In-Reply-To: <476973@nixpkgs.nixlore.dev>
References: <476973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476973#issuecomment-3708482192
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476973`
Commit: `db372a0ec14c7f205ab5b6d35eade017a555c528`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 24 packages built:

- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-cleanrooms
- python313Packages.mypy-boto3-cleanrooms.dist
- python313Packages.mypy-boto3-identitystore
- python313Packages.mypy-boto3-identitystore.dist
- python313Packages.mypy-boto3-s3
- python313Packages.mypy-boto3-s3.dist
- python313Packages.types-aiobotocore
- python313Packages.types-aiobotocore.dist
- python314Packages.boto3-stubs
- python314Packages.boto3-stubs.dist
- python314Packages.botocore-stubs
- python314Packages.botocore-stubs.dist
- python314Packages.mypy-boto3-cleanrooms
- python314Packages.mypy-boto3-cleanrooms.dist
- python314Packages.mypy-boto3-identitystore
- python314Packages.mypy-boto3-identitystore.dist
- python314Packages.mypy-boto3-s3
- python314Packages.mypy-boto3-s3.dist
- python314Packages.types-aiobotocore
- python314Packages.types-aiobotocore.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>            cmd_names=[&quot;myCommand&quot;], section=&quot;mySection&quot;, key=&quot;testKey1&quot;, value=&quot;ValueFromCommand&quot;, env=&quot;myEnv&quot;
        )
&gt;       self._update_samconfig(
            cmd_names=[DEFAULT_GLOBAL_CMDNAME],
            section=&quot;mySection&quot;,
            key=&quot;testKey1&quot;,
            value=&quot;ValueFromGlobal2&quot;,
            env=&quot;myEnv&quot;,
        )

tests/unit/lib/samconfig/test_samconfig.py:149:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/unit/lib/samconfig/test_samconfig.py:47: in _update_samconfig
    self._check_config_file()
tests/unit/lib/samconfig/test_samconfig.py:37: in _check_config_file
    self.assertTrue(self.samconfig.exists())
E   AssertionError: False is not true
=========================== short test summary info ============================
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_global_param_priority - AssertionError: False is not true
================== 1 failed, 5744 passed, 20 skipped in 9.87s ==================</pre>
