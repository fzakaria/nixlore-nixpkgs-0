From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tinygrad: disable tests that fail on all platforms, adopt
Date: Fri, 06 Nov 2026 19:10:44 +0000
Message-ID: <584110.c6693188288@nixpkgs.nixlore.dev>
In-Reply-To: <584110@nixpkgs.nixlore.dev>
References: <584110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584110#issuecomment-6693188288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584110`
Commit: `60a5e65bb5ab8b0197abbe6746145cd76052e5c9`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python314Packages.tinygrad
- python313Packages.tinygrad

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python313Packages.tinygrad
- python314Packages.tinygrad

---
### `aarch64-darwin`

  ✅ 2 packages built:

- python313Packages.tinygrad
- python314Packages.tinygrad

---

python313Packages.tinygrad
<pre>=========================== short test summary info ============================
FAILED test/backend/test_ops.py::TestOps::test_simple_padding_conv1d - Exception: forward pass failed shape (6, 6, 9):
Not equal to tolerance rtol=0.001, atol=1e-06

Mismatched elements: 324 / 324 (100%)
First 5 mismatches are at indices:
 [0, 0, 0]: 3.8910717964172363 (ACTUAL), 3.812070846557617 (DESIRED)
 [0, 0, 1]: -2.9670894145965576 (ACTUAL), -2.0861942768096924 (DESIRED)
 [0, 0, 2]: -1.4036494493484497 (ACTUAL), -2.6286849975585938 (DESIRED)
 [0, 0, 3]: -3.9883716106414795 (ACTUAL), -3.167144298553467 (DESIRED)
 [0, 0, 4]: 0.5142692923545837 (ACTUAL), 0.5828641057014465 (DESIRED)
Max absolute difference among violations: 8.635005
Max relative difference among violations: 55.527218
 ACTUAL: array([[[  3.891072,  -2.967089,  -1.403649,  -3.988372,   0.514269,
          -0.538314,   0.986271,   3.285102,  -0.532571],
        [ -2.863073,   6.235785,  -2.55719 ,   3.417988, -10.870591,...
 DESIRED: array([[[ 3.812071, -2.086194, -2.628685, -3.167144,  0.582864,
          1.535031, -0.157989,  3.75958 ,  0.719081],
        [-4.865556,  0.752764, -1.456572,  8.276337, -5.861932,...
====== 1 failed, 4451 passed, 774 skipped, 33 xfailed in 87.45s (0:01:27) ======</pre>

python314Packages.tinygrad
<pre>=========================== short test summary info ============================
FAILED test/backend/test_ops.py::TestOps::test_simple_padding_conv1d - Exception: forward pass failed shape (6, 6, 9):
Not equal to tolerance rtol=0.001, atol=1e-06

Mismatched elements: 324 / 324 (100%)
First 5 mismatches are at indices:
 [0, 0, 0]: 3.8910717964172363 (ACTUAL), 3.812070846557617 (DESIRED)
 [0, 0, 1]: -2.9670894145965576 (ACTUAL), -2.0861942768096924 (DESIRED)
 [0, 0, 2]: -1.4036494493484497 (ACTUAL), -2.6286849975585938 (DESIRED)
 [0, 0, 3]: -3.9883716106414795 (ACTUAL), -3.167144298553467 (DESIRED)
 [0, 0, 4]: 0.5142692923545837 (ACTUAL), 0.5828641057014465 (DESIRED)
Max absolute difference among violations: 8.635005
Max relative difference among violations: 55.527218
 ACTUAL: array([[[  3.891072,  -2.967089,  -1.403649,  -3.988372,   0.514269,
          -0.538314,   0.986271,   3.285102,  -0.532571],
        [ -2.863073,   6.235785,  -2.55719 ,   3.417988, -10.870591,...
 DESIRED: array([[[ 3.812071, -2.086194, -2.628685, -3.167144,  0.582864,
          1.535031, -0.157989,  3.75958 ,  0.719081],
        [-4.865556,  0.752764, -1.456572,  8.276337, -5.861932,...
====== 1 failed, 4451 passed, 774 skipped, 33 xfailed in 91.44s (0:01:31) ======</pre>
