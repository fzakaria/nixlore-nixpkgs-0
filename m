From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: 0.17.1 -> 0.18.0
Date: Fri, 27 Mar 2026 20:57:20 +0000
Message-ID: <502106.c4145217735@nixpkgs.nixlore.dev>
In-Reply-To: <502106@nixpkgs.nixlore.dev>
References: <502106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502106#issuecomment-4145217735
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502106`
Commit: `ab05de78ef7e9040b5867fa6347ba3d7bc965561`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ramalama
- ramalama.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ramalama
- ramalama.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- ramalama
- ramalama.dist

---

Error logs: `aarch64-darwin`

ramalama
<pre>
../../../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/mark/structures.py:390
  /nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/mark/structures.py:390: PytestCollectionWarning: cannot collect &#x27;test_chat_endpoint&#x27; because it is not a function.
    def __call__(self, *args: object, **kwargs: object):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
1.15s call     test/unit/test_engine.py::test_wait_for_healthy_error[exc0]
1.14s call     test/unit/test_engine.py::test_wait_for_healthy_error[exc3]
1.11s call     test/unit/test_engine.py::test_wait_for_healthy_error[exc2]
1.04s call     test/unit/test_engine.py::test_wait_for_healthy_error[exc1]
0.01s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_valid_values[0_0]
0.01s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_file_config_override
0.01s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_default_value
0.01s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_valid_values[100]
0.01s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_negative_value
0.01s call     test/unit/test_max_tokens.py::TestMaxTokensConfig::test_max_tokens_env_overrides_file_config
=========================== short test summary info ============================
FAILED test/unit/test_config.py::test_cfg_container_not_set - AssertionError: assert False is True
========== 1 failed, 715 passed, 340 deselected, 2 warnings in 6.47s ===========</pre>
