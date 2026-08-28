From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mypy-boto3-*: updates
Date: Fri, 28 Aug 2026 19:17:17 +0000
Message-ID: <557429.c5456771638@nixpkgs.nixlore.dev>
In-Reply-To: <557429@nixpkgs.nixlore.dev>
References: <557429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557429#issuecomment-5456771638
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557429`
Commit: `ee933dad869b2a68bdc25bd5a9222df03cedc2c8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- aws-sam-cli

  :white_check_mark: 14 packages built:

- python313Packages.boto3-stubs
- python313Packages.mypy-boto3-codedeploy
- python313Packages.mypy-boto3-cognito-idp
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-logs
- python313Packages.mypy-boto3-opensearch
- python313Packages.mypy-boto3-rds
- python314Packages.boto3-stubs
- python314Packages.mypy-boto3-codedeploy
- python314Packages.mypy-boto3-cognito-idp
- python314Packages.mypy-boto3-ec2
- python314Packages.mypy-boto3-logs
- python314Packages.mypy-boto3-opensearch
- python314Packages.mypy-boto3-rds

---

aws-sam-cli
<pre>tests/unit/local/lambdafn/test_zip.py::TestUnzipWithPermissions::test_must_allow_absolute_symlink_with_mount_symlinks
  /nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/tempfile.py:484: ResourceWarning: Implicitly cleaning up &lt;_TemporaryFileWrapper file=&lt;_io.BufferedRandom name=&#x27;/build/tmpdh_13rlz&#x27;&gt;&gt;
    _warnings.warn(self.warn_message, ResourceWarning)

tests/unit/local/lambdafn/test_zip.py::TestUnzipWithPermissions::test_must_unzip_1
  /nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/tempfile.py:484: ResourceWarning: Implicitly cleaning up &lt;_TemporaryFileWrapper file=&lt;_io.BufferedRandom name=&#x27;/build/tmprsongsog&#x27;&gt;&gt;
    _warnings.warn(self.warn_message, ResourceWarning)

tests/unit/local/lambdafn/test_zip.py::TestUnzipWithPermissions::test_must_unzip_0
  /nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/tempfile.py:484: ResourceWarning: Implicitly cleaning up &lt;_TemporaryFileWrapper file=&lt;_io.BufferedRandom name=&#x27;/build/tmpbj5wpq49&#x27;&gt;&gt;
    _warnings.warn(self.warn_message, ResourceWarning)

tests/unit/local/lambdafn/test_zip.py::TestUnzipWithPermissions::test_must_block_relative_escape_symlink_by_default
  /nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/tempfile.py:484: ResourceWarning: Implicitly cleaning up &lt;_TemporaryFileWrapper file=&lt;_io.BufferedRandom name=&#x27;/build/tmp943pfs4c&#x27;&gt;&gt;
    _warnings.warn(self.warn_message, ResourceWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_write_config_file_non_standard_version - AssertionError: False is not true
= 1 failed, 6953 passed, 11 skipped, 8 warnings, 28 subtests passed in 21.12s ==</pre>
