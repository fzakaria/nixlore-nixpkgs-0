From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aws-lambda-builders: 1.59.0 -> 1.61.0
Date: Sat, 17 Jan 2026 21:29:55 +0000
Message-ID: <459069.c3764363504@nixpkgs.nixlore.dev>
In-Reply-To: <459069@nixpkgs.nixlore.dev>
References: <459069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459069#issuecomment-3764363504
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459069`
Commit: [`2510481e9a0c03883c50b29b06238d16b98d805d`](https://github.com/NixOS/nixpkgs/commit/2510481e9a0c03883c50b29b06238d16b98d805d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2510481e9a0c03883c50b29b06238d16b98d805d..pull/459069/head))
Merge: [`1a318a12ec7b8a97223e2bef941b7cf129982c86`](https://github.com/NixOS/nixpkgs/commit/1a318a12ec7b8a97223e2bef941b7cf129982c86)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/21100893222

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- python313Packages.aws-lambda-builders
- python313Packages.aws-lambda-builders.dist
- python314Packages.aws-lambda-builders
- python314Packages.aws-lambda-builders.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 4 packages built:

- python313Packages.aws-lambda-builders
- python313Packages.aws-lambda-builders.dist
- python314Packages.aws-lambda-builders
- python314Packages.aws-lambda-builders.dist

---

Error logs: `aarch64-linux`

aws-sam-cli
<pre>    samconfig = SamConfig(
samcli/lib/config/samconfig.py:53: in __init__
    self._read()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = &lt;samcli.lib.config.samconfig.SamConfig object at 0xffffe4e21fd0&gt;

    def _read(self):
        if not self.document:
            try:
                self.document = self.file_manager.read(self.filepath)
            except FileParseException as e:
&gt;               raise SamConfigFileReadException(e) from e
E               samcli.lib.config.exceptions.SamConfigFileReadException: &lt;exception str() failed&gt;

samcli/lib/config/samconfig.py:190: SamConfigFileReadException
=========================== short test summary info ============================
FAILED tests/unit/cli/test_cli_config_file.py::TestConfigProvider::test_toml_invalid_file_name - AssertionError: SamConfigFileReadException not raised
FAILED tests/unit/commands/deploy/test_guided_config.py::TestGuidedConfig::test_guided_config_init - samcli.lib.config.exceptions.SamConfigFileReadException: &lt;exception str() f...
================= 2 failed, 5587 passed, 12 skipped in 29.51s ==================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- python313Packages.aws-lambda-builders
- python313Packages.aws-lambda-builders.dist
- python314Packages.aws-lambda-builders
- python314Packages.aws-lambda-builders.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- python313Packages.aws-lambda-builders
- python313Packages.aws-lambda-builders.dist
- python314Packages.aws-lambda-builders
- python314Packages.aws-lambda-builders.dist
