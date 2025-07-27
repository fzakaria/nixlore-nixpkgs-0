From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update many Ethereum Python packages (common fixes)
Date: Sun, 27 Jul 2025 19:15:26 +0000
Message-ID: <426863.c3124672233@nixpkgs.nixlore.dev>
In-Reply-To: <426863@nixpkgs.nixlore.dev>
References: <426863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426863#issuecomment-3124672233
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426863`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16554520134

---
### `x86_64-linux`

  :x: 53 packages failed to build:

- echidna
- python312Packages.eth-abi
- python312Packages.eth-abi.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.eth-rlp
- python312Packages.eth-rlp.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.hexbytes
- python312Packages.hexbytes.dist
- python312Packages.py-ecc
- python312Packages.py-ecc.dist
- python312Packages.py-evm
- python312Packages.py-evm.dist
- python312Packages.rlp
- python312Packages.rlp.dist
- python312Packages.slither-analyzer
- python312Packages.slither-analyzer.dist
- python312Packages.trie
- python312Packages.trie.dist
- python312Packages.web3
- python312Packages.web3.dist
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

  :white_check_mark: 8 packages built:

- python312Packages.eth-typing
- python312Packages.eth-typing.dist
- python312Packages.eth-utils
- python312Packages.eth-utils.dist
- python313Packages.eth-typing
- python313Packages.eth-typing.dist
- python313Packages.eth-utils
- python313Packages.eth-utils.dist

---

Error logs: `x86_64-linux`

python312Packages.eth-abi
<pre>  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/vpsry3d74wbb3fcn1cdjqj97jjzjkxbv-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/__init__.py", line 5, in <module>
    from eth_abi.abi import (
  File "/nix/store/vpsry3d74wbb3fcn1cdjqj97jjzjkxbv-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/abi.py", line 1, in <module>
    from eth_abi.codec import (
  File "/nix/store/vpsry3d74wbb3fcn1cdjqj97jjzjkxbv-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/codec.py", line 13, in <module>
    from eth_abi.decoding import (
  File "/nix/store/vpsry3d74wbb3fcn1cdjqj97jjzjkxbv-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/decoding.py", line 9, in <module>
    from eth_utils import (
  File "/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
  File "/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
  File "/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
ModuleNotFoundError: No module named 'pydantic'</pre>

python312Packages.eth-keys
<pre>  File "/nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/1bsvv7qdyipk400hqm8dr1qd7xx7fg8y-python3.12-eth-keys-0.7.0/lib/python3.12/site-packages/eth_keys/__init__.py", line 5, in <module>
    from .main import (
  File "/nix/store/1bsvv7qdyipk400hqm8dr1qd7xx7fg8y-python3.12-eth-keys-0.7.0/lib/python3.12/site-packages/eth_keys/main.py", line 1, in <module>
    from eth_utils import (
  File "/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
  File "/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
  File "/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
ModuleNotFoundError: No module named 'pydantic'</pre>

python312Packages.hexbytes
<pre>==================================== ERRORS ====================================
_________________ ERROR collecting tests/core/test_hexbytes.py _________________
ImportError while importing test module '/build/source/tests/core/test_hexbytes.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/core/test_hexbytes.py:4: in <module>
    from eth_utils import (
/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/core/test_hexbytes.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 1.56s ========================</pre>

python312Packages.py-ecc
<pre>    from eth_utils import (
/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/bls/ciphersuites/test_g2_basic.py
ERROR tests/bls/ciphersuites/test_g2_message_augmentation.py
ERROR tests/bls/ciphersuites/test_g2_pop.py
ERROR tests/bls/test_expand_message_xmd.py
ERROR tests/bls/test_g2_core.py
ERROR tests/bls/test_g2_primatives.py
ERROR tests/bls/test_hash_to_curve.py
ERROR tests/bls/test_hkdf.py
ERROR tests/bls/test_point_compression.py
!!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 33 deselected, 9 errors in 1.98s =======================</pre>

python312Packages.rlp
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/nbwcjw6bg3yc924rfpdibvf14phahphl-python3.12-rlp-4.1.0/lib/python3.12/site-packages/rlp/__init__.py", line 5, in <module>
    from . import (
  File "/nix/store/nbwcjw6bg3yc924rfpdibvf14phahphl-python3.12-rlp-4.1.0/lib/python3.12/site-packages/rlp/sedes/__init__.py", line 4, in <module>
    from .big_endian_int import (
  File "/nix/store/nbwcjw6bg3yc924rfpdibvf14phahphl-python3.12-rlp-4.1.0/lib/python3.12/site-packages/rlp/sedes/big_endian_int.py", line 1, in <module>
    from eth_utils import (
  File "/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
  File "/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
  File "/nix/store/qynx990fipia5z8lpxgash0njxj71hd8-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
ModuleNotFoundError: No module named 'pydantic'</pre>

python313Packages.eth-abi
<pre>    from eth_abi.decoding import (
    ...<2 lines>...
    )
  File "/nix/store/4scd5jjryarq0drdn9almdsc2bvn21gn-python3.13-eth-abi-5.2.0/lib/python3.13/site-packages/eth_abi/decoding.py", line 9, in <module>
    from eth_utils import (
    ...<3 lines>...
    )
  File "/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
    ...<8 lines>...
    )
  File "/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
        CamelModel,
    )
  File "/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
    ...<2 lines>...
    )
ModuleNotFoundError: No module named 'pydantic'</pre>

python313Packages.eth-keys
<pre>    from .main import (
    ...<2 lines>...
    )
  File "/nix/store/858ily1ph1rm7rjy65fnmml8mjc0qmxh-python3.13-eth-keys-0.7.0/lib/python3.13/site-packages/eth_keys/main.py", line 1, in <module>
    from eth_utils import (
        ValidationError,
    )
  File "/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
    ...<8 lines>...
    )
  File "/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
        CamelModel,
    )
  File "/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
    ...<2 lines>...
    )
ModuleNotFoundError: No module named 'pydantic'</pre>

python313Packages.hexbytes
<pre>==================================== ERRORS ====================================
_________________ ERROR collecting tests/core/test_hexbytes.py _________________
ImportError while importing test module '/build/source/tests/core/test_hexbytes.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/core/test_hexbytes.py:4: in <module>
    from eth_utils import (
/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/core/test_hexbytes.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 1.38s ========================</pre>

python313Packages.py-ecc
<pre>    from eth_utils import (
/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/bls/ciphersuites/test_g2_basic.py
ERROR tests/bls/ciphersuites/test_g2_message_augmentation.py
ERROR tests/bls/ciphersuites/test_g2_pop.py
ERROR tests/bls/test_expand_message_xmd.py
ERROR tests/bls/test_g2_core.py
ERROR tests/bls/test_g2_primatives.py
ERROR tests/bls/test_hash_to_curve.py
ERROR tests/bls/test_hkdf.py
ERROR tests/bls/test_point_compression.py
!!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 33 deselected, 9 errors in 0.95s =======================</pre>

python313Packages.rlp
<pre>    from .big_endian_int import (
    ...<2 lines>...
    )
  File "/nix/store/amgkwbb0snhgfg6c4j9xgs2npjvrw1n4-python3.13-rlp-4.1.0/lib/python3.13/site-packages/rlp/sedes/big_endian_int.py", line 1, in <module>
    from eth_utils import (
    ...<2 lines>...
    )
  File "/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
    ...<8 lines>...
    )
  File "/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
        CamelModel,
    )
  File "/nix/store/qqv0wf6906gpcp8np7d6jfxgfvl525sz-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
    ...<2 lines>...
    )
ModuleNotFoundError: No module named 'pydantic'</pre>

---
### `aarch64-linux`

  :x: 53 packages failed to build:

- echidna
- python312Packages.eth-abi
- python312Packages.eth-abi.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.eth-rlp
- python312Packages.eth-rlp.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.hexbytes
- python312Packages.hexbytes.dist
- python312Packages.py-ecc
- python312Packages.py-ecc.dist
- python312Packages.py-evm
- python312Packages.py-evm.dist
- python312Packages.rlp
- python312Packages.rlp.dist
- python312Packages.slither-analyzer
- python312Packages.slither-analyzer.dist
- python312Packages.trie
- python312Packages.trie.dist
- python312Packages.web3
- python312Packages.web3.dist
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

  :white_check_mark: 8 packages built:

- python312Packages.eth-typing
- python312Packages.eth-typing.dist
- python312Packages.eth-utils
- python312Packages.eth-utils.dist
- python313Packages.eth-typing
- python313Packages.eth-typing.dist
- python313Packages.eth-utils
- python313Packages.eth-utils.dist

---

Error logs: `aarch64-linux`

python312Packages.eth-abi
<pre>  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/0zrs52nr7286x8b8w7fxga96yim49cjl-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/__init__.py", line 5, in <module>
    from eth_abi.abi import (
  File "/nix/store/0zrs52nr7286x8b8w7fxga96yim49cjl-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/abi.py", line 1, in <module>
    from eth_abi.codec import (
  File "/nix/store/0zrs52nr7286x8b8w7fxga96yim49cjl-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/codec.py", line 13, in <module>
    from eth_abi.decoding import (
  File "/nix/store/0zrs52nr7286x8b8w7fxga96yim49cjl-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/decoding.py", line 9, in <module>
    from eth_utils import (
  File "/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
  File "/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
  File "/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
ModuleNotFoundError: No module named 'pydantic'</pre>

python312Packages.eth-keys
<pre>  File "/nix/store/4k1n9qx7di8k7p2fq14phwhw9bzdfzki-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/1m850az0yyjlh6h91k2hib0r2dj4fg27-python3.12-eth-keys-0.7.0/lib/python3.12/site-packages/eth_keys/__init__.py", line 5, in <module>
    from .main import (
  File "/nix/store/1m850az0yyjlh6h91k2hib0r2dj4fg27-python3.12-eth-keys-0.7.0/lib/python3.12/site-packages/eth_keys/main.py", line 1, in <module>
    from eth_utils import (
  File "/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
  File "/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
  File "/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
ModuleNotFoundError: No module named 'pydantic'</pre>

python312Packages.hexbytes
<pre>==================================== ERRORS ====================================
_________________ ERROR collecting tests/core/test_hexbytes.py _________________
ImportError while importing test module '/build/source/tests/core/test_hexbytes.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/4k1n9qx7di8k7p2fq14phwhw9bzdfzki-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/core/test_hexbytes.py:4: in <module>
    from eth_utils import (
/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/core/test_hexbytes.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 1.81s ========================</pre>

python312Packages.py-ecc
<pre>    from eth_utils import (
/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/bls/ciphersuites/test_g2_basic.py
ERROR tests/bls/ciphersuites/test_g2_message_augmentation.py
ERROR tests/bls/ciphersuites/test_g2_pop.py
ERROR tests/bls/test_expand_message_xmd.py
ERROR tests/bls/test_g2_core.py
ERROR tests/bls/test_g2_primatives.py
ERROR tests/bls/test_hash_to_curve.py
ERROR tests/bls/test_hkdf.py
ERROR tests/bls/test_point_compression.py
!!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 33 deselected, 9 errors in 1.73s =======================</pre>

python312Packages.rlp
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/hyg7jfk59p3szwm8g95099xsjb2sn1bb-python3.12-rlp-4.1.0/lib/python3.12/site-packages/rlp/__init__.py", line 5, in <module>
    from . import (
  File "/nix/store/hyg7jfk59p3szwm8g95099xsjb2sn1bb-python3.12-rlp-4.1.0/lib/python3.12/site-packages/rlp/sedes/__init__.py", line 4, in <module>
    from .big_endian_int import (
  File "/nix/store/hyg7jfk59p3szwm8g95099xsjb2sn1bb-python3.12-rlp-4.1.0/lib/python3.12/site-packages/rlp/sedes/big_endian_int.py", line 1, in <module>
    from eth_utils import (
  File "/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
  File "/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
  File "/nix/store/ml5s4vb4lg93kcx7fyfj0y7zi946mjlb-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
ModuleNotFoundError: No module named 'pydantic'</pre>

python313Packages.eth-abi
<pre>    from eth_abi.decoding import (
    ...<2 lines>...
    )
  File "/nix/store/jqph5lwpvikfg370jwm64yh6j4rjr9j8-python3.13-eth-abi-5.2.0/lib/python3.13/site-packages/eth_abi/decoding.py", line 9, in <module>
    from eth_utils import (
    ...<3 lines>...
    )
  File "/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
    ...<8 lines>...
    )
  File "/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
        CamelModel,
    )
  File "/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
    ...<2 lines>...
    )
ModuleNotFoundError: No module named 'pydantic'</pre>

python313Packages.eth-keys
<pre>    from .main import (
    ...<2 lines>...
    )
  File "/nix/store/2rl94pjys7dsmjgcwr6c4bzpsdw6fyaz-python3.13-eth-keys-0.7.0/lib/python3.13/site-packages/eth_keys/main.py", line 1, in <module>
    from eth_utils import (
        ValidationError,
    )
  File "/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
    ...<8 lines>...
    )
  File "/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
        CamelModel,
    )
  File "/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
    ...<2 lines>...
    )
ModuleNotFoundError: No module named 'pydantic'</pre>

python313Packages.hexbytes
<pre>==================================== ERRORS ====================================
_________________ ERROR collecting tests/core/test_hexbytes.py _________________
ImportError while importing test module '/build/source/tests/core/test_hexbytes.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/core/test_hexbytes.py:4: in <module>
    from eth_utils import (
/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/core/test_hexbytes.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.72s ========================</pre>

python313Packages.py-ecc
<pre>    from eth_utils import (
/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/bls/ciphersuites/test_g2_basic.py
ERROR tests/bls/ciphersuites/test_g2_message_augmentation.py
ERROR tests/bls/ciphersuites/test_g2_pop.py
ERROR tests/bls/test_expand_message_xmd.py
ERROR tests/bls/test_g2_core.py
ERROR tests/bls/test_g2_primatives.py
ERROR tests/bls/test_hash_to_curve.py
ERROR tests/bls/test_hkdf.py
ERROR tests/bls/test_point_compression.py
!!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 33 deselected, 9 errors in 0.70s =======================</pre>

python313Packages.rlp
<pre>    from .big_endian_int import (
    ...<2 lines>...
    )
  File "/nix/store/6cnagd33s511pbdrcmx9xyjyq6llh4r0-python3.13-rlp-4.1.0/lib/python3.13/site-packages/rlp/sedes/big_endian_int.py", line 1, in <module>
    from eth_utils import (
    ...<2 lines>...
    )
  File "/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
    ...<8 lines>...
    )
  File "/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
        CamelModel,
    )
  File "/nix/store/mvvsilg1zj8k9xzb9i4rrwsfr2y9586i-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
    ...<2 lines>...
    )
ModuleNotFoundError: No module named 'pydantic'</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 53 packages failed to build:

- echidna
- python312Packages.eth-abi
- python312Packages.eth-abi.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.eth-rlp
- python312Packages.eth-rlp.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.hexbytes
- python312Packages.hexbytes.dist
- python312Packages.py-ecc
- python312Packages.py-ecc.dist
- python312Packages.py-evm
- python312Packages.py-evm.dist
- python312Packages.rlp
- python312Packages.rlp.dist
- python312Packages.slither-analyzer
- python312Packages.slither-analyzer.dist
- python312Packages.trie
- python312Packages.trie.dist
- python312Packages.web3
- python312Packages.web3.dist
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

  :white_check_mark: 8 packages built:

- python312Packages.eth-typing
- python312Packages.eth-typing.dist
- python312Packages.eth-utils
- python312Packages.eth-utils.dist
- python313Packages.eth-typing
- python313Packages.eth-typing.dist
- python313Packages.eth-utils
- python313Packages.eth-utils.dist

---

Error logs: `x86_64-darwin`

python312Packages.eth-abi
<pre>  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/27sw307sx7f2fp32z6drrshznfy8kdxs-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/__init__.py", line 5, in <module>
    from eth_abi.abi import (
  File "/nix/store/27sw307sx7f2fp32z6drrshznfy8kdxs-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/abi.py", line 1, in <module>
    from eth_abi.codec import (
  File "/nix/store/27sw307sx7f2fp32z6drrshznfy8kdxs-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/codec.py", line 13, in <module>
    from eth_abi.decoding import (
  File "/nix/store/27sw307sx7f2fp32z6drrshznfy8kdxs-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/decoding.py", line 9, in <module>
    from eth_utils import (
  File "/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
  File "/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
  File "/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
ModuleNotFoundError: No module named 'pydantic'</pre>

python312Packages.eth-keys
<pre>  File "/nix/store/pfdb4894kx655ivy97y4qibncwd3spqx-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/ygvz7wgh3lwfimaspc5ppkvmnpl8fqli-python3.12-eth-keys-0.7.0/lib/python3.12/site-packages/eth_keys/__init__.py", line 5, in <module>
    from .main import (
  File "/nix/store/ygvz7wgh3lwfimaspc5ppkvmnpl8fqli-python3.12-eth-keys-0.7.0/lib/python3.12/site-packages/eth_keys/main.py", line 1, in <module>
    from eth_utils import (
  File "/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
  File "/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
  File "/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
ModuleNotFoundError: No module named 'pydantic'</pre>

python312Packages.hexbytes
<pre>==================================== ERRORS ====================================
_________________ ERROR collecting tests/core/test_hexbytes.py _________________
ImportError while importing test module '/nix/build/nix-build-python3.12-hexbytes-1.3.1.drv-9075-2732169558/source/tests/core/test_hexbytes.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/pfdb4894kx655ivy97y4qibncwd3spqx-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/core/test_hexbytes.py:4: in <module>
    from eth_utils import (
/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/core/test_hexbytes.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 1.56s ========================</pre>

python312Packages.py-ecc
<pre>    from eth_utils import (
/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/bls/ciphersuites/test_g2_basic.py
ERROR tests/bls/ciphersuites/test_g2_message_augmentation.py
ERROR tests/bls/ciphersuites/test_g2_pop.py
ERROR tests/bls/test_expand_message_xmd.py
ERROR tests/bls/test_g2_core.py
ERROR tests/bls/test_g2_primatives.py
ERROR tests/bls/test_hash_to_curve.py
ERROR tests/bls/test_hkdf.py
ERROR tests/bls/test_point_compression.py
!!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 33 deselected, 9 errors in 1.48s =======================</pre>

python312Packages.rlp
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/zgg5cz99h2a5ws54dlvg89hw52kycryq-python3.12-rlp-4.1.0/lib/python3.12/site-packages/rlp/__init__.py", line 5, in <module>
    from . import (
  File "/nix/store/zgg5cz99h2a5ws54dlvg89hw52kycryq-python3.12-rlp-4.1.0/lib/python3.12/site-packages/rlp/sedes/__init__.py", line 4, in <module>
    from .big_endian_int import (
  File "/nix/store/zgg5cz99h2a5ws54dlvg89hw52kycryq-python3.12-rlp-4.1.0/lib/python3.12/site-packages/rlp/sedes/big_endian_int.py", line 1, in <module>
    from eth_utils import (
  File "/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
  File "/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
  File "/nix/store/669hn78v2q7yzbxyidw9k25m3gyz18d1-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
ModuleNotFoundError: No module named 'pydantic'</pre>

python313Packages.eth-abi
<pre>    from eth_abi.decoding import (
    ...<2 lines>...
    )
  File "/nix/store/52j0jfd2pmwcmidm54ih03znnj7yp5pl-python3.13-eth-abi-5.2.0/lib/python3.13/site-packages/eth_abi/decoding.py", line 9, in <module>
    from eth_utils import (
    ...<3 lines>...
    )
  File "/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
    ...<8 lines>...
    )
  File "/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
        CamelModel,
    )
  File "/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
    ...<2 lines>...
    )
ModuleNotFoundError: No module named 'pydantic'</pre>

python313Packages.eth-keys
<pre>    from .main import (
    ...<2 lines>...
    )
  File "/nix/store/vr89x109y2qzwsrdsq7zwyy5pbh0qvk1-python3.13-eth-keys-0.7.0/lib/python3.13/site-packages/eth_keys/main.py", line 1, in <module>
    from eth_utils import (
        ValidationError,
    )
  File "/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
    ...<8 lines>...
    )
  File "/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
        CamelModel,
    )
  File "/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
    ...<2 lines>...
    )
ModuleNotFoundError: No module named 'pydantic'</pre>

python313Packages.hexbytes
<pre>==================================== ERRORS ====================================
_________________ ERROR collecting tests/core/test_hexbytes.py _________________
ImportError while importing test module '/nix/build/nix-build-python3.13-hexbytes-1.3.1.drv-9075-2732169563/source/tests/core/test_hexbytes.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/core/test_hexbytes.py:4: in <module>
    from eth_utils import (
/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/core/test_hexbytes.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 2.52s ========================</pre>

python313Packages.py-ecc
<pre>    from eth_utils import (
/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/bls/ciphersuites/test_g2_basic.py
ERROR tests/bls/ciphersuites/test_g2_message_augmentation.py
ERROR tests/bls/ciphersuites/test_g2_pop.py
ERROR tests/bls/test_expand_message_xmd.py
ERROR tests/bls/test_g2_core.py
ERROR tests/bls/test_g2_primatives.py
ERROR tests/bls/test_hash_to_curve.py
ERROR tests/bls/test_hkdf.py
ERROR tests/bls/test_point_compression.py
!!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 33 deselected, 9 errors in 2.22s =======================</pre>

python313Packages.rlp
<pre>    from .big_endian_int import (
    ...<2 lines>...
    )
  File "/nix/store/yr6gz704flawhxhxln4d77yk9pds2igs-python3.13-rlp-4.1.0/lib/python3.13/site-packages/rlp/sedes/big_endian_int.py", line 1, in <module>
    from eth_utils import (
    ...<2 lines>...
    )
  File "/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
    ...<8 lines>...
    )
  File "/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
        CamelModel,
    )
  File "/nix/store/mrai5yfq8vzipifq7xl4xiv8cpjhda96-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
    ...<2 lines>...
    )
ModuleNotFoundError: No module named 'pydantic'</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 53 packages failed to build:

- echidna
- python312Packages.eth-abi
- python312Packages.eth-abi.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.eth-rlp
- python312Packages.eth-rlp.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.hexbytes
- python312Packages.hexbytes.dist
- python312Packages.py-ecc
- python312Packages.py-ecc.dist
- python312Packages.py-evm
- python312Packages.py-evm.dist
- python312Packages.rlp
- python312Packages.rlp.dist
- python312Packages.slither-analyzer
- python312Packages.slither-analyzer.dist
- python312Packages.trie
- python312Packages.trie.dist
- python312Packages.web3
- python312Packages.web3.dist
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

  :white_check_mark: 8 packages built:

- python312Packages.eth-typing
- python312Packages.eth-typing.dist
- python312Packages.eth-utils
- python312Packages.eth-utils.dist
- python313Packages.eth-typing
- python313Packages.eth-typing.dist
- python313Packages.eth-utils
- python313Packages.eth-utils.dist

---

Error logs: `aarch64-darwin`

python312Packages.eth-abi
<pre>  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/ichnskbivq8k1m9p5j1fhccjg71kfg9l-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/__init__.py", line 5, in <module>
    from eth_abi.abi import (
  File "/nix/store/ichnskbivq8k1m9p5j1fhccjg71kfg9l-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/abi.py", line 1, in <module>
    from eth_abi.codec import (
  File "/nix/store/ichnskbivq8k1m9p5j1fhccjg71kfg9l-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/codec.py", line 13, in <module>
    from eth_abi.decoding import (
  File "/nix/store/ichnskbivq8k1m9p5j1fhccjg71kfg9l-python3.12-eth-abi-5.2.0/lib/python3.12/site-packages/eth_abi/decoding.py", line 9, in <module>
    from eth_utils import (
  File "/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
  File "/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
  File "/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
ModuleNotFoundError: No module named 'pydantic'</pre>

python312Packages.eth-keys
<pre>  File "/nix/store/dm4fl983hky9lxj9bw3l7i0jnb4j408m-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/fg2pd65q1lrjnq7x7mzlz34zn8gfkf39-python3.12-eth-keys-0.7.0/lib/python3.12/site-packages/eth_keys/__init__.py", line 5, in <module>
    from .main import (
  File "/nix/store/fg2pd65q1lrjnq7x7mzlz34zn8gfkf39-python3.12-eth-keys-0.7.0/lib/python3.12/site-packages/eth_keys/main.py", line 1, in <module>
    from eth_utils import (
  File "/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
  File "/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
  File "/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
ModuleNotFoundError: No module named 'pydantic'</pre>

python312Packages.hexbytes
<pre>==================================== ERRORS ====================================
_________________ ERROR collecting tests/core/test_hexbytes.py _________________
ImportError while importing test module '/nix/build/nix-build-python3.12-hexbytes-1.3.1.drv-81124-2380519146/source/tests/core/test_hexbytes.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/dm4fl983hky9lxj9bw3l7i0jnb4j408m-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/core/test_hexbytes.py:4: in <module>
    from eth_utils import (
/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/core/test_hexbytes.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 2.44s ========================</pre>

python312Packages.py-ecc
<pre>    from eth_utils import (
/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/bls/ciphersuites/test_g2_basic.py
ERROR tests/bls/ciphersuites/test_g2_message_augmentation.py
ERROR tests/bls/ciphersuites/test_g2_pop.py
ERROR tests/bls/test_expand_message_xmd.py
ERROR tests/bls/test_g2_core.py
ERROR tests/bls/test_g2_primatives.py
ERROR tests/bls/test_hash_to_curve.py
ERROR tests/bls/test_hkdf.py
ERROR tests/bls/test_point_compression.py
!!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 33 deselected, 9 errors in 0.78s =======================</pre>

python312Packages.rlp
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/smz3gf1advjdbrdsscxwv9p3xl4fpm6p-python3.12-rlp-4.1.0/lib/python3.12/site-packages/rlp/__init__.py", line 5, in <module>
    from . import (
  File "/nix/store/smz3gf1advjdbrdsscxwv9p3xl4fpm6p-python3.12-rlp-4.1.0/lib/python3.12/site-packages/rlp/sedes/__init__.py", line 4, in <module>
    from .big_endian_int import (
  File "/nix/store/smz3gf1advjdbrdsscxwv9p3xl4fpm6p-python3.12-rlp-4.1.0/lib/python3.12/site-packages/rlp/sedes/big_endian_int.py", line 1, in <module>
    from eth_utils import (
  File "/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
  File "/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
  File "/nix/store/58n3fxsy4pzx9n6ngnvsvqggbk7wxx0v-python3.12-eth-utils-5.3.0/lib/python3.12/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
ModuleNotFoundError: No module named 'pydantic'</pre>

python313Packages.eth-abi
<pre>    from eth_abi.decoding import (
    ...<2 lines>...
    )
  File "/nix/store/4kyhc3ywvjgv8vrsfvfxfpi6h6yr1rs2-python3.13-eth-abi-5.2.0/lib/python3.13/site-packages/eth_abi/decoding.py", line 9, in <module>
    from eth_utils import (
    ...<3 lines>...
    )
  File "/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
    ...<8 lines>...
    )
  File "/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
        CamelModel,
    )
  File "/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
    ...<2 lines>...
    )
ModuleNotFoundError: No module named 'pydantic'</pre>

python313Packages.eth-keys
<pre>    from .main import (
    ...<2 lines>...
    )
  File "/nix/store/hqpbffhxsx077fi103ka6wshdp94zap7-python3.13-eth-keys-0.7.0/lib/python3.13/site-packages/eth_keys/main.py", line 1, in <module>
    from eth_utils import (
        ValidationError,
    )
  File "/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
    ...<8 lines>...
    )
  File "/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
        CamelModel,
    )
  File "/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
    ...<2 lines>...
    )
ModuleNotFoundError: No module named 'pydantic'</pre>

python313Packages.hexbytes
<pre>==================================== ERRORS ====================================
_________________ ERROR collecting tests/core/test_hexbytes.py _________________
ImportError while importing test module '/nix/build/nix-build-python3.13-hexbytes-1.3.1.drv-81124-2380519151/source/tests/core/test_hexbytes.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/core/test_hexbytes.py:4: in <module>
    from eth_utils import (
/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/core/test_hexbytes.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.90s ========================</pre>

python313Packages.py-ecc
<pre>    from eth_utils import (
/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py:36: in <module>
    from .applicators import (
/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py:18: in <module>
    from .pydantic import (
/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py:7: in <module>
    from pydantic import (
E   ModuleNotFoundError: No module named 'pydantic'
=========================== short test summary info ============================
ERROR tests/bls/ciphersuites/test_g2_basic.py
ERROR tests/bls/ciphersuites/test_g2_message_augmentation.py
ERROR tests/bls/ciphersuites/test_g2_pop.py
ERROR tests/bls/test_expand_message_xmd.py
ERROR tests/bls/test_g2_core.py
ERROR tests/bls/test_g2_primatives.py
ERROR tests/bls/test_hash_to_curve.py
ERROR tests/bls/test_hkdf.py
ERROR tests/bls/test_point_compression.py
!!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 33 deselected, 9 errors in 0.71s =======================</pre>

python313Packages.rlp
<pre>    from .big_endian_int import (
    ...<2 lines>...
    )
  File "/nix/store/5r9aikskriddvqc01qr1niqafg65bnvg-python3.13-rlp-4.1.0/lib/python3.13/site-packages/rlp/sedes/big_endian_int.py", line 1, in <module>
    from eth_utils import (
    ...<2 lines>...
    )
  File "/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/__init__.py", line 36, in <module>
    from .applicators import (
    ...<8 lines>...
    )
  File "/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/applicators.py", line 18, in <module>
    from .pydantic import (
        CamelModel,
    )
  File "/nix/store/292fvj8804fhyzrsf25fiyymj471cx77-python3.13-eth-utils-5.3.0/lib/python3.13/site-packages/eth_utils/pydantic.py", line 7, in <module>
    from pydantic import (
    ...<2 lines>...
    )
ModuleNotFoundError: No module named 'pydantic'</pre>
