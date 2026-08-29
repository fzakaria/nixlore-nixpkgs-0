From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.numpy-typing-compat: 20251206.2.4 -> 20260602.2.5, modernize
Date: Sat, 29 Aug 2026 10:34:54 +0000
Message-ID: <556908.c5461828813@nixpkgs.nixlore.dev>
In-Reply-To: <556908@nixpkgs.nixlore.dev>
References: <556908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556908#issuecomment-5461828813
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556908`
Commit: `359ed20ba351d464d923d6544daa3d1e341c8a74`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.optype
- python313Packages.scipy-stubs
- python314Packages.optype
- python314Packages.scipy-stubs

  :white_check_mark: 2 packages built:

- python313Packages.numpy-typing-compat
- python314Packages.numpy-typing-compat

---

python313Packages.optype
<pre>ERROR optype/numpy/_ufunc.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR optype/numpy/compat.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR optype/numpy/ctypeslib.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR optype/numpy/random.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_any_array.py
ERROR tests/numpy/test_any_array.py
ERROR tests/numpy/test_any_dtype.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_any_dtype.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_array.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_array.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_ctypes.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_ctypes.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_is.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_is.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_scalar.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_scalar.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_ufunc.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_ufunc.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
!!!!!!!!!!!!!!!!!!! Interrupted: 29 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 29 errors in 0.68s ==============================</pre>

python314Packages.optype
<pre>ERROR optype/numpy/_ufunc.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR optype/numpy/compat.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR optype/numpy/ctypeslib.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR optype/numpy/random.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_any_array.py
ERROR tests/numpy/test_any_array.py
ERROR tests/numpy/test_any_dtype.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_any_dtype.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_array.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_array.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_ctypes.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_ctypes.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_is.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_is.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_scalar.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_scalar.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_ufunc.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
ERROR tests/numpy/test_ufunc.py - AttributeError: module &#x27;numpy_typing_compat&#x27; has no attribute &#x27;ulong&#x27;
!!!!!!!!!!!!!!!!!!! Interrupted: 29 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 29 errors in 0.76s ==============================</pre>
