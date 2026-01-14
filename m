From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.fastai: 2.8.5 -> 2.8.6
Date: Wed, 14 Jan 2026 15:39:52 +0000
Message-ID: <473213.c3750157154@nixpkgs.nixlore.dev>
In-Reply-To: <473213@nixpkgs.nixlore.dev>
References: <473213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473213#issuecomment-3750157154
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473213`
Commit: `f69493d40cc8dae9a766c3f607b723cce3dbab74`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fasttransform
- python313Packages.fasttransform.dist
- python313Packages.plum-dispatch
- python313Packages.plum-dispatch.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fasttransform
- python313Packages.fasttransform.dist
- python313Packages.plum-dispatch
- python313Packages.plum-dispatch.dist

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fasttransform
- python313Packages.fasttransform.dist
- python313Packages.plum-dispatch
- python313Packages.plum-dispatch.dist

---
### `aarch64-darwin`

  :white_check_mark: 6 packages built:

- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fasttransform
- python313Packages.fasttransform.dist
- python313Packages.plum-dispatch
- python313Packages.plum-dispatch.dist

---

Error logs: `x86_64-darwin`

python313Packages.plum-dispatch
<pre>tests/test_cache.py:26: AssertionError
=============================== warnings summary ===============================
tests/test_type.py::test_is_faithful
  /nix/var/nix/builds/nix-80274-3497371417/source/plum/type.py:267: UserWarning: Could not resolve the type hint of `1`. I have ended the resolution here to not make your code break, but some types might not be working correctly. Please open an issue at https://github.com/beartype/plum.
    return _is_faithful(resolve_type_hint(x))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [2] ../../../../../store/bxsn03bzdv3ky7p27nlb03db0hf1xpir-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unittest.py:385: `multipledispatch` is not installed.
SKIPPED [8] ../../../../../store/bxsn03bzdv3ky7p27nlb03db0hf1xpir-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unittest.py:385: `multipledispatch` and `multimethod` not installed.
SKIPPED [3] ../../../../../store/bxsn03bzdv3ky7p27nlb03db0hf1xpir-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unittest.py:385: `package` is not a real package.
SKIPPED [15] ../../../../../store/bxsn03bzdv3ky7p27nlb03db0hf1xpir-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unittest.py:385: Example code
SKIPPED [1] ../../../../../store/bxsn03bzdv3ky7p27nlb03db0hf1xpir-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unittest.py:385: Definition
SKIPPED [11] ../../../../../store/bxsn03bzdv3ky7p27nlb03db0hf1xpir-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unittest.py:385: Requires `tensorflow`.
SKIPPED [1] ../../../../../store/bxsn03bzdv3ky7p27nlb03db0hf1xpir-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unittest.py:385: Example
SKIPPED [2] ../../../../../store/bxsn03bzdv3ky7p27nlb03db0hf1xpir-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unittest.py:385: Result depends on NumPy version.
XFAIL tests/test_init.py::test_beartype_on_strategy
XFAIL tests/test_signature.py::test_117_case2 - bug #117
FAILED tests/test_cache.py::test_cache_class - assert 40.04669189453125 &lt;= (50 * 0.5998611450195312)
======= 1 failed, 389 passed, 43 skipped, 2 xfailed, 1 warning in 26.16s =======</pre>
