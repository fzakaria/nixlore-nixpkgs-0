From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: add pyprojectVersionPatchHook
Date: Sun, 26 Jul 2026 16:20:35 +0000
Message-ID: <545442.c5084328899@nixpkgs.nixlore.dev>
In-Reply-To: <545442@nixpkgs.nixlore.dev>
References: <545442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545442#issuecomment-5084328899
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545442 --checkout commit`
Commit: `e6ad6415696460b7be5053b3301ceac82bd3ed86`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- exo
- python314Packages.tinygrad

  :white_check_mark: 3 packages built:

- python313Packages.gguf
- python313Packages.tinygrad
- python314Packages.gguf

---

python314Packages.tinygrad
<pre>=========================== short test summary info ============================
FAILED test/backend/test_multitensor.py::TestMultiTensor::test_allreduce_naive_jit - AssertionError:
Arrays are not almost equal to 5 decimals

Mismatched elements: 16384 / 65536 (25%)
First 5 mismatches are at indices:
 [0, 0]: 1.6930469274520874 (ACTUAL), 2.5882954597473145 (DESIRED)
 [0, 1]: 2.783102035522461 (ACTUAL), 1.3220510482788086 (DESIRED)
 [0, 2]: 1.1511008739471436 (ACTUAL), 1.6767096519470215 (DESIRED)
 [0, 3]: 2.420217514038086 (ACTUAL), 1.925419807434082 (DESIRED)
 [0, 4]: 2.269190788269043 (ACTUAL), 1.451894760131836 (DESIRED)
Max absolute difference among violations: 3.577046
Max relative difference among violations: 7.1957946
 ACTUAL: array([[1.69305, 2.7831 , 1.1511 , ..., 2.05807, 2.22342, 1.54205],
       [2.01468, 1.75102, 1.45297, ..., 1.92561, 3.01226, 2.88809],
       [1.76177, 2.18215, 2.11178, ..., 2.72699, 0.80522, 2.00014],...
 DESIRED: array([[2.5883 , 1.32205, 1.67671, ..., 2.88098, 1.27254, 2.23564],
       [1.28576, 2.56914, 1.79642, ..., 2.23858, 2.10413, 0.57299],
       [2.45751, 2.95422, 1.29703, ..., 1.57754, 2.57396, 1.54429],...
= 1 failed, 4288 passed, 710 skipped, 36 xfailed, 24 warnings in 360.75s (0:06:00) =</pre>
