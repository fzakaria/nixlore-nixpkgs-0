From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gilknocker: 0.4.2 -> 0.4.2-post3
Date: Mon, 12 Jan 2026 07:38:24 +0000
Message-ID: <478622.c3737232909@nixpkgs.nixlore.dev>
In-Reply-To: <478622@nixpkgs.nixlore.dev>
References: <478622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478622#issuecomment-3737232909
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478622`
Commit: [`316a482eadbddcd036452117fbd0ea52f55d36e5`](https://github.com/NixOS/nixpkgs/commit/316a482eadbddcd036452117fbd0ea52f55d36e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/316a482eadbddcd036452117fbd0ea52f55d36e5..pull/478622/head))
Merge: [`1c6ddacad2d746202213ae6b00d42fd7129da462`](https://github.com/NixOS/nixpkgs/commit/1c6ddacad2d746202213ae6b00d42fd7129da462)

Logs: https://github.com/daspk04/nixpkgs-review-gha/actions/runs/20910738060

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.gilknocker
- python314Packages.gilknocker.dist

  :white_check_mark: 4 packages built:

- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.gilknocker
- python313Packages.gilknocker.dist

---

Error logs: `x86_64-linux`

python314Packages.gilknocker
<pre>  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10af9e [0x7ffff790af9e]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x1ea507 [0x7ffff79ea507]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10b495 [0x7ffff790b495]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x7881 [0x7ffff7aad1c1]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x2b7a27 [0x7ffff7ab7a27]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10af9e [0x7ffff790af9e]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x1ea507 [0x7ffff79ea507]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xcb [0x7ffff79089bb]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x7163 [0x7ffff7aacaa3]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x2b7a27 [0x7ffff7ab7a27]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10af9e [0x7ffff790af9e]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x1ea507 [0x7ffff79ea507]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xcb [0x7ffff79089bb]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x6eeb [0x7ffff7aac82b]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x2b7a27 [0x7ffff7ab7a27]
  Binary file &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10af9e [0x7ffff790af9e]
  &lt;truncated rest of calls&gt;

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
/nix/store/vj0amx5yyrb2pa375l9yrrgiljgyyl88-pytest-check-hook/nix-support/setup-hook: line 23:   722 Segmentation fault         (core dumped) /nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.gilknocker
- python314Packages.gilknocker.dist

  :white_check_mark: 4 packages built:

- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.gilknocker
- python313Packages.gilknocker.dist

---

Error logs: `aarch64-linux`

python314Packages.gilknocker
<pre>  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10dfa8 [0xfffff794dfa8]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x202500 [0xfffff7a42500]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10e588 [0xfffff794e588]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x6810 [0xfffff7b15ab0]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x2e05cc [0xfffff7b205cc]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10dfa8 [0xfffff794dfa8]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x202500 [0xfffff7a42500]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xb8 [0xfffff794b738]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x630c [0xfffff7b155ac]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x2e05cc [0xfffff7b205cc]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10dfa8 [0xfffff794dfa8]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x202500 [0xfffff7a42500]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xb8 [0xfffff794b738]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x60f0 [0xfffff7b15390]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x2e05cc [0xfffff7b205cc]
  Binary file &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/libpython3.14.so.1.0&quot;, at +0x10dfa8 [0xfffff794dfa8]
  &lt;truncated rest of calls&gt;

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
/nix/store/hxxqyjc5a2ind18m0b598nivl1wkg0k0-pytest-check-hook/nix-support/setup-hook: line 23:   720 Segmentation fault         (core dumped) /nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.coiled
- python313Packages.coiled.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.gilknocker
- python314Packages.gilknocker.dist

  :white_check_mark: 2 packages built:

- python313Packages.gilknocker
- python313Packages.gilknocker.dist

---

Error logs: `x86_64-darwin`

python314Packages.gilknocker
<pre>  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10db3c70b]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at slot_tp_call+0x105 [0x10dbf1635]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_Call+0xb5 [0x10db3d4a5]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x41ce [0x10dcc754e]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10dcc3175]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10db3c70b]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at slot_tp_call+0x105 [0x10dbf1635]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x138 [0x10db3c988]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x55f8 [0x10dcc8978]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10dcc3175]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10db3c70b]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at slot_tp_call+0x105 [0x10dbf1635]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x138 [0x10db3c988]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x4e96 [0x10dcc8216]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10dcc3175]
  Binary file &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10db3c70b]
  &lt;truncated rest of calls&gt;

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
/nix/store/51djjqhlldykf75x1ixi98bxzgbsv4ia-pytest-check-hook/nix-support/setup-hook: line 23: 47696 Segmentation fault: 11     /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.gilknocker
- python314Packages.gilknocker.dist

  :white_check_mark: 4 packages built:

- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.gilknocker
- python313Packages.gilknocker.dist

---

Error logs: `aarch64-darwin`

python314Packages.gilknocker
<pre>  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xa0 [0x1012e3af0]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at slot_tp_call+0xd8 [0x1013a6a08]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_Call+0xc0 [0x1012e4ba8]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x374c [0x101477d2c]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x2d4 [0x101474364]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xa0 [0x1012e3af0]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at slot_tp_call+0xd8 [0x1013a6a08]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x168 [0x1012e3e0c]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x482c [0x101478e0c]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x2d4 [0x101474364]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xa0 [0x1012e3af0]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at slot_tp_call+0xd8 [0x1013a6a08]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x168 [0x1012e3e0c]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x41d8 [0x1014787b8]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x2d4 [0x101474364]
  Binary file &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xa0 [0x1012e3af0]
  &lt;truncated rest of calls&gt;

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
/nix/store/pc90iam7r2hvivzhk79sy8mm5xvxqw7k-pytest-check-hook/nix-support/setup-hook: line 23: 11428 Segmentation fault: 11     /nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
