From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eth-typing: 5.2.1 -> 6.0.0
Date: Sun, 24 May 2026 15:38:18 +0000
Message-ID: <504909.c4529188260@nixpkgs.nixlore.dev>
In-Reply-To: <504909@nixpkgs.nixlore.dev>
References: <504909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504909#issuecomment-4529188260
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504909`
Commit: `3f7a26810c971f76ddab9d604f3835a6c872e0e8`

---
### `x86_64-linux`

  :x: 51 packages failed to build:

- echidna
- python313Packages.eth-abi
- python313Packages.eth-abi.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-keyfile
- python313Packages.eth-keyfile.dist
- python313Packages.eth-keys
- python313Packages.eth-keys.dist
- python313Packages.eth-rlp
- python313Packages.eth-rlp.dist
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- python313Packages.eth-utils
- python313Packages.eth-utils.dist
- python313Packages.hexbytes
- python313Packages.hexbytes.dist
- python313Packages.py-ecc
- python313Packages.py-ecc.dist
- python313Packages.py-evm
- python313Packages.py-evm.dist
- python313Packages.rlp
- python313Packages.rlp.dist
- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.trie
- python313Packages.trie.dist
- python313Packages.web3
- python313Packages.web3.dist
- python314Packages.eth-abi
- python314Packages.eth-abi.dist
- python314Packages.eth-account
- python314Packages.eth-account.dist
- python314Packages.eth-keyfile
- python314Packages.eth-keyfile.dist
- python314Packages.eth-keys
- python314Packages.eth-keys.dist
- python314Packages.eth-rlp
- python314Packages.eth-rlp.dist
- python314Packages.eth-utils
- python314Packages.eth-utils.dist
- python314Packages.hexbytes
- python314Packages.hexbytes.dist
- python314Packages.py-ecc
- python314Packages.py-ecc.dist
- python314Packages.rlp
- python314Packages.rlp.dist
- python314Packages.trie
- python314Packages.trie.dist
- trezorctl
- trezorctl.dist

  :white_check_mark: 4 packages built:

- python313Packages.eth-typing
- python313Packages.eth-typing.dist
- python314Packages.eth-typing
- python314Packages.eth-typing.dist

---

Error logs: `x86_64-linux`

python313Packages.eth-utils
<pre>
  - fixtures/mypy/to_dict_decorator.py:12: note: Revealed type is &quot;builtins.dict[builtins.int, builtins.int]&quot;
  ?                                                                ---------     ---------     ---------
  + fixtures/mypy/to_dict_decorator.py:12: note: Revealed type is &quot;dict[int, int]&quot;
    Success: no issues found in 1 source file
FAILED tests/core/functional-utils/test_type_inference.py::test_type_inference[fixtures/mypy/to_ordered_dict_decorator.py-fixtures/mypy/to_ordered_dict_decorator.py:12: note: Revealed type is &quot;collections.OrderedDict[builtins.int, builtins.int]&quot;\nSuccess: no issues found in 1 source file\n] - AssertionError:
assert &#x27;fixtures/myp...source file\n&#x27; == &#x27;fixtures/myp...source file\n&#x27;

  - fixtures/mypy/to_ordered_dict_decorator.py:12: note: Revealed type is &quot;collections.OrderedDict[builtins.int, builtins.int]&quot;
  ?                                                                                                ---------     ---------
  + fixtures/mypy/to_ordered_dict_decorator.py:12: note: Revealed type is &quot;collections.OrderedDict[int, int]&quot;
    Success: no issues found in 1 source file
FAILED tests/core/functional-utils/test_type_inference.py::test_type_inference[fixtures/mypy/apply_to_return_value_decorator.py-fixtures/mypy/apply_to_return_value_decorator.py:16: note: Revealed type is &quot;builtins.list[builtins.int]&quot;\nSuccess: no issues found in 1 source file\n] - AssertionError:
assert &#x27;fixtures/myp...source file\n&#x27; == &#x27;fixtures/myp...source file\n&#x27;

  - fixtures/mypy/apply_to_return_value_decorator.py:16: note: Revealed type is &quot;builtins.list[builtins.int]&quot;
  ?                                                                              ---------     ---------
  + fixtures/mypy/apply_to_return_value_decorator.py:16: note: Revealed type is &quot;list[int]&quot;
    Success: no issues found in 1 source file
================= 6 failed, 782 passed, 1 deselected in 7.90s ==================</pre>

python314Packages.eth-utils
<pre>
  - fixtures/mypy/to_dict_decorator.py:12: note: Revealed type is &quot;builtins.dict[builtins.int, builtins.int]&quot;
  ?                                                                ---------     ---------     ---------
  + fixtures/mypy/to_dict_decorator.py:12: note: Revealed type is &quot;dict[int, int]&quot;
    Success: no issues found in 1 source file
FAILED tests/core/functional-utils/test_type_inference.py::test_type_inference[fixtures/mypy/to_ordered_dict_decorator.py-fixtures/mypy/to_ordered_dict_decorator.py:12: note: Revealed type is &quot;collections.OrderedDict[builtins.int, builtins.int]&quot;\nSuccess: no issues found in 1 source file\n] - AssertionError:
assert &#x27;fixtures/myp...source file\n&#x27; == &#x27;fixtures/myp...source file\n&#x27;

  - fixtures/mypy/to_ordered_dict_decorator.py:12: note: Revealed type is &quot;collections.OrderedDict[builtins.int, builtins.int]&quot;
  ?                                                                                                ---------     ---------
  + fixtures/mypy/to_ordered_dict_decorator.py:12: note: Revealed type is &quot;collections.OrderedDict[int, int]&quot;
    Success: no issues found in 1 source file
FAILED tests/core/functional-utils/test_type_inference.py::test_type_inference[fixtures/mypy/apply_to_return_value_decorator.py-fixtures/mypy/apply_to_return_value_decorator.py:16: note: Revealed type is &quot;builtins.list[builtins.int]&quot;\nSuccess: no issues found in 1 source file\n] - AssertionError:
assert &#x27;fixtures/myp...source file\n&#x27; == &#x27;fixtures/myp...source file\n&#x27;

  - fixtures/mypy/apply_to_return_value_decorator.py:16: note: Revealed type is &quot;builtins.list[builtins.int]&quot;
  ?                                                                              ---------     ---------
  + fixtures/mypy/apply_to_return_value_decorator.py:16: note: Revealed type is &quot;list[int]&quot;
    Success: no issues found in 1 source file
================= 6 failed, 782 passed, 1 deselected in 8.55s ==================</pre>
