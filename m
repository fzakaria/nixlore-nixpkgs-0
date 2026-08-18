From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.mypy-boto3-*: updates
Date: Tue, 18 Aug 2026 11:17:45 +0000
Message-ID: <553862.c5327403428@nixpkgs.nixlore.dev>
In-Reply-To: <553862@nixpkgs.nixlore.dev>
References: <553862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553862#issuecomment-5327403428
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553862`
Commit: `8dda044d76d0c2552c4b3d4cea8528adae6a8064`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- aws-sam-cli

  :white_check_mark: 10 packages built:

- python313Packages.boto3-stubs
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-drs
- python313Packages.mypy-boto3-ecr
- python313Packages.mypy-boto3-organizations
- python314Packages.boto3-stubs
- python314Packages.mypy-boto3-connect
- python314Packages.mypy-boto3-drs
- python314Packages.mypy-boto3-ecr
- python314Packages.mypy-boto3-organizations

---

aws-sam-cli
<pre>tests/unit/local/lambdafn/test_zip.py::TestUnzipWithPermissions::test_must_allow_relative_escape_symlink_with_mount_symlinks
  /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/tempfile.py:484: ResourceWarning: Implicitly cleaning up &lt;_TemporaryFileWrapper file=&lt;_io.BufferedRandom name=&#x27;/build/tmp9e4d2ul9&#x27;&gt;&gt;
    _warnings.warn(self.warn_message, ResourceWarning)

tests/unit/local/lambdafn/test_zip.py::TestUnzipWithPermissions::test_must_block_relative_escape_symlink_by_default
  /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/tempfile.py:484: ResourceWarning: Implicitly cleaning up &lt;_TemporaryFileWrapper file=&lt;_io.BufferedRandom name=&#x27;/build/tmpwx2o1ylh&#x27;&gt;&gt;
    _warnings.warn(self.warn_message, ResourceWarning)

tests/unit/local/lambdafn/test_zip.py::TestUnzipWithPermissions::test_must_unzip_1
  /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/tempfile.py:484: ResourceWarning: Implicitly cleaning up &lt;_TemporaryFileWrapper file=&lt;_io.BufferedRandom name=&#x27;/build/tmphmflcxco&#x27;&gt;&gt;
    _warnings.warn(self.warn_message, ResourceWarning)

tests/unit/local/lambdafn/test_zip.py::TestUnzipWithPermissions::test_must_unzip_0
  /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/tempfile.py:484: ResourceWarning: Implicitly cleaning up &lt;_TemporaryFileWrapper file=&lt;_io.BufferedRandom name=&#x27;/build/tmp48yzqvjl&#x27;&gt;&gt;
    _warnings.warn(self.warn_message, ResourceWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_passed_filename_used - AssertionError: True is not false
= 1 failed, 6953 passed, 11 skipped, 8 warnings, 28 subtests passed in 20.48s ==</pre>
