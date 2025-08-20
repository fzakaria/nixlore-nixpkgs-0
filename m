From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simsimd: 6.5.0 -> 6.5.1
Date: Wed, 20 Aug 2025 21:42:57 +0000
Message-ID: <435159.c3208172287@nixpkgs.nixlore.dev>
In-Reply-To: <435159@nixpkgs.nixlore.dev>
References: <435159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435159#issuecomment-3208172287
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435159`

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/17109991943

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 18 packages built:

- immich-machine-learning
- immich-machine-learning.dist
- python312Packages.albucore
- python312Packages.albucore.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.simsimd
- python312Packages.simsimd.dist
- python313Packages.albucore
- python313Packages.albucore.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.simsimd
- python313Packages.simsimd.dist

---
### `aarch64-linux` (sandbox = true)

  :x: 18 packages failed to build:

- immich-machine-learning
- immich-machine-learning.dist
- python312Packages.albucore
- python312Packages.albucore.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.simsimd
- python312Packages.simsimd.dist
- python313Packages.albucore
- python313Packages.albucore.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.simsimd
- python313Packages.simsimd.dist

---

Error logs: `aarch64-linux`

python312Packages.simsimd
<pre>FAILED scripts/test.py::test_intersect[neon_f16-10-100-uint16-4-5] - AssertionError: Missing [7] from [  0   7  13  15  18  19  22  37  47  51  ...
FAILED scripts/test.py::test_intersect[neon_bf16-10-10-uint16-2-5] - AssertionError: Missing [16] from [ 0  3 11 16 19] and [ 4 15 16 18]
FAILED scripts/test.py::test_intersect[neon_bf16-10-100-uint16-5-5] - AssertionError: Missing [14] from [  0   1   2  14  15  25  26  27  38  40 ...
FAILED scripts/test.py::test_intersect[neon_i8-10-100-uint16-2-5] - AssertionError: Missing [] from [  0   3   7  10  12  17  20  21  23  27  2...
FAILED scripts/test.py::test_intersect[neon_i8-10-1000-uint16-4-5] - AssertionError: Missing [4] from [   0    4    6   23   26   29   31   37  ...
FAILED scripts/test.py::test_intersect[neon_i8-10-1000-uint16-5-5] - AssertionError: Missing [10] from [   0    2    5    6   10   11   14   15 ...
FAILED scripts/test.py::test_intersect[neon_i8-10-1000-uint32-1-5] - AssertionError: Missing [] from [   0    9   16   23   26   27   28   39   ...
FAILED scripts/test.py::test_intersect[sve-10-10-uint16-4-5] - AssertionError: Missing [ 6 14] from [ 0  4  6  8 11 14 15] and [ 1  5  6  ...
FAILED scripts/test.py::test_intersect[sve_f16-10-10-uint16-4-5] - AssertionError: Missing [5] from [ 0  1  5 10 13 14] and [ 5  7  8 15 16 18...
FAILED scripts/test.py::test_intersect[sve_f16-10-10-uint32-5-5] - AssertionError: Missing [] from [ 0 11] and [2 6]
FAILED scripts/test.py::test_intersect[sve_f16-10-100-uint16-4-5] - AssertionError: Missing [9] from [  0   9  13  14  15  18  20  23  26  27  ...
FAILED scripts/test.py::test_intersect[sve_f16-10-100-uint32-3-5] - AssertionError: Missing [] from [  0   2   3  17  18  23  26  31  36  42  4...
FAILED scripts/test.py::test_intersect[sve_f16-10-1000-uint16-5-5] - AssertionError: Missing [8] from [   0    4    6    8   12   14   20   29  ...
FAILED scripts/test.py::test_intersect[sve_f16-10-1000-uint32-5-5] - AssertionError: Missing [] from [   0   18   27   32   67   82   85   96  1...
FAILED scripts/test.py::test_intersect[sve_bf16-10-10-uint16-4-5] - AssertionError: Missing [] from [0] and [ 2 14]
FAILED scripts/test.py::test_intersect[sve_bf16-10-100-uint16-2-5] - AssertionError: Missing [8] from [  0   8  16  32  36  38  42  43  45  47  ...
FAILED scripts/test.py::test_intersect[sve_bf16-10-100-uint16-4-5] - AssertionError: Missing [3] from [  0   3   4   7  10  13  15  21  23  27  ...
FAILED scripts/test.py::test_intersect[sve_bf16-10-1000-uint16-4-5] - AssertionError: Missing [] from [   0    2    9   26   27   52   53   74   ...
FAILED scripts/test.py::test_intersect[sve_i8-10-10-uint16-3-5] - AssertionError: Missing [] from [ 0  5  8 11 13 17 18] and [ 2  6 12 15 19]
================ 25 failed, 6249 passed, 3117 skipped in 12.00s ================</pre>

python313Packages.simsimd
<pre>FAILED scripts/test.py::test_intersect[sve-10-10-uint16-2-5] - AssertionError: Missing [ 9 10 18] from [ 0  2  8  9 10 16 18 19] and [ 7  ...
FAILED scripts/test.py::test_intersect[sve-10-10-uint32-3-5] - AssertionError: Missing [] from [ 0 12 15] and [2]
FAILED scripts/test.py::test_intersect[sve-10-100-uint16-3-5] - AssertionError: Missing [3] from [  0   3   6   8   9  13  16  18  19  20  ...
FAILED scripts/test.py::test_intersect[sve-10-100-uint16-4-5] - AssertionError: Missing [12] from [  0  12  13  14  24  26  29  31  34  35 ...
FAILED scripts/test.py::test_intersect[sve-10-100-uint16-5-5] - AssertionError: Missing [ 1  6 13 19] from [  0   1   2   4   5   6   7   9...
FAILED scripts/test.py::test_intersect[sve-10-1000-uint32-1-5] - AssertionError: Missing [] from [   0    1    2   11   29   31   35   44   ...
FAILED scripts/test.py::test_intersect[sve-10-1000-uint32-3-5] - AssertionError: Missing [] from [   0    1    5   16   21   27   32   50   ...
FAILED scripts/test.py::test_intersect[sve_f16-10-10-uint16-4-5] - AssertionError: Missing [] from [ 0  7 10 14 15 19] and [11 12]
FAILED scripts/test.py::test_intersect[sve_f16-10-10-uint16-5-5] - AssertionError: Missing [19] from [ 0  5  8 19] and [19]
FAILED scripts/test.py::test_intersect[sve_f16-10-100-uint16-1-5] - AssertionError: Missing [13] from [  0   7   8  12  13  14  18  21  23  28 ...
FAILED scripts/test.py::test_intersect[sve_f16-10-100-uint16-4-5] - AssertionError: Missing [] from [  0   1   3  12  14  15  20  22  24  27  3...
FAILED scripts/test.py::test_intersect[sve_f16-100-10-uint16-5-5] - AssertionError: Missing [] from [ 0  4  8  9 13 14] and [ 10 121 153 156 194]
FAILED scripts/test.py::test_intersect[sve_f16-1000-10-uint16-1-5] - AssertionError: Missing [15] from [ 0  1  2  7 13 15 17 19] and [ 15 404 83...
FAILED scripts/test.py::test_intersect[sve_bf16-10-100-uint16-1-5] - AssertionError: Missing [ 3 10 15] from [  0   1   2   3   4   8   9  10  1...
FAILED scripts/test.py::test_intersect[sve_bf16-10-1000-uint16-5-5] - AssertionError: Missing [] from [   0    7   14   15   20   22   23   27   ...
FAILED scripts/test.py::test_intersect[sve_i8-10-10-uint16-1-5] - AssertionError: Missing [15] from [ 0  4  5 14 15 19] and [ 2 10 15 16 18]
FAILED scripts/test.py::test_intersect[sve_i8-10-10-uint16-2-5] - AssertionError: Missing [] from [ 0  3 18] and [9]
FAILED scripts/test.py::test_intersect[sve_i8-10-1000-uint16-1-5] - AssertionError: Missing [13] from [   0    2    9   11   13   17   19   20 ...
FAILED scripts/test.py::test_intersect[sve_i8-10-1000-uint32-4-5] - AssertionError: Missing [] from [   0    6   10   11   14   18   20   21   ...
================ 34 failed, 6240 passed, 3117 skipped in 11.70s ================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- python312Packages.albucore
- python312Packages.albucore.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.simsimd
- python312Packages.simsimd.dist
- python313Packages.albucore
- python313Packages.albucore.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.simsimd
- python313Packages.simsimd.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- python312Packages.albucore
- python312Packages.albucore.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.simsimd
- python312Packages.simsimd.dist
- python313Packages.albucore
- python313Packages.albucore.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.simsimd
- python313Packages.simsimd.dist
