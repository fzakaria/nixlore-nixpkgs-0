From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: 1.163.0 -> 1.165.0
Date: Mon, 23 Feb 2026 19:17:07 +0000
Message-ID: <491766.c3946795717@nixpkgs.nixlore.dev>
In-Reply-To: <491766@nixpkgs.nixlore.dev>
References: <491766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491766#issuecomment-3946795717
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491766`
Commit: [`ac98a08f91163b28a90ef0270978144dabefc882`](https://github.com/NixOS/nixpkgs/commit/ac98a08f91163b28a90ef0270978144dabefc882) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac98a08f91163b28a90ef0270978144dabefc882..pull/491766/head))
Merge: [`e8cac8999c45189364d23865dccdeb0eea0cc02f`](https://github.com/NixOS/nixpkgs/commit/e8cac8999c45189364d23865dccdeb0eea0cc02f)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/22320788062

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>            config.put(  # put some config options so it creates the file
                cmd_names=[&quot;any&quot;, &quot;command&quot;], section=&quot;section&quot;, key=&quot;key&quot;, value=&quot;value&quot;
            )
            config.flush()
            config_files.append(config)

        while extensions_in_priority:
            config = SamConfig(self.config_dir)
            next_priority = extensions_in_priority.pop(0)
&gt;           self.assertEqual(config.filepath, Path(self.config_dir, DEFAULT_CONFIG_FILE + next_priority))
E           AssertionError: PosixPath(&#x27;/build/source/samconfig.toml&#x27;) != PosixPath(&#x27;/build/source/samconfig.yml&#x27;)

tests/unit/lib/samconfig/test_samconfig.py:274: AssertionError
------------------------------ Captured log call -------------------------------
INFO     samcli.lib.config.samconfig:samconfig.py:274 More than one samconfig file found; using samconfig.toml. To use another config file, please specify it using the &#x27;--config-file&#x27; flag.
INFO     samcli.lib.config.samconfig:samconfig.py:274 More than one samconfig file found; using samconfig.yaml. To use another config file, please specify it using the &#x27;--config-file&#x27; flag.
INFO     samcli.lib.config.samconfig:samconfig.py:274 More than one samconfig file found; using samconfig.toml. To use another config file, please specify it using the &#x27;--config-file&#x27; flag.
=========================== short test summary info ============================
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_config_priority - AssertionError: PosixPath(&#x27;/build/source/samconfig.toml&#x27;) != PosixPath(&#x27;/bu...
================= 1 failed, 5620 passed, 12 skipped in 49.02s ==================</pre>

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- aws-sam-cli
- aws-sam-cli.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- aws-sam-cli
- aws-sam-cli.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- aws-sam-cli
- aws-sam-cli.dist
