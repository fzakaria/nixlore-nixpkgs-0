From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torchao: 0.16.0 -> 0.17.0; python3Packages.executorch: 1.0.1 -> 1.2.0
Date: Mon, 06 Apr 2026 20:31:04 +0000
Message-ID: <493844.c4194819897@nixpkgs.nixlore.dev>
In-Reply-To: <493844@nixpkgs.nixlore.dev>
References: <493844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493844#issuecomment-4194819897
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493844`
Commit: `7590991e44268a581fa120081353ee50265e3e2a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist

  :white_check_mark: 4 packages built:

- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/unittest/case.py&quot;, line 606, in _callTestMethod
    if method() is not None:
       ~~~~~~^^
  File &quot;/build/executorch/examples/models/llama/tests/test_static_attention.py&quot;, line 258, in test_within_transformer
    test(*args)
    ~~~~^^^^^^^
  File &quot;/build/executorch/examples/models/llama/tests/test_static_attention.py&quot;, line 251, in test
    self.assertTrue(
    ~~~~~~~~~~~~~~~^
        torch.isclose(ys[-1].flatten(), expected.flatten(), rtol=1e-3).all()
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/unittest/case.py&quot;, line 744, in assertTrue
    raise self.failureException(msg)
AssertionError: tensor(False) is not true
=========================== short test summary info ============================
FAILED examples/models/llama/tests/test_static_attention.py::StaticAttentionTest::test_within_transformer - AssertionError: tensor(False) is not true
==== 1 failed, 1342 passed, 12 skipped, 28 deselected in 883.65s (0:14:43) =====</pre>
