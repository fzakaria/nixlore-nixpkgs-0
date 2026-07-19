From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.albucore: 0.0.24 -> 0.2.4; python3Packages.albumentations: drop; python3Packages.albumentationx: init at 2.3.3; python3Packages.insightface: cleanup
Date: Sun, 19 Jul 2026 09:26:11 +0000
Message-ID: <543270.c5015196995@nixpkgs.nixlore.dev>
In-Reply-To: <543270@nixpkgs.nixlore.dev>
References: <543270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543270#issuecomment-5015196995
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543270`
Commit: `9d6048756a944f388be1fab228aad0b9557ea518`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.albucore
- python313Packages.albumentationsx
- python314Packages.albucore
- python314Packages.albumentationsx

  :white_check_mark: 3 packages built:

- immich-machine-learning
- python313Packages.insightface
- python314Packages.insightface

---

python313Packages.albucore
<pre>=========================== short test summary info ============================
FAILED tests/test_normalize_per_image.py::test_normalize_consistency_across_shapes[uint8-image] - AssertionError:
Not equal to tolerance rtol=1e-05, atol=1e-05
Normalization inconsistent between single image and volume for image
Mismatched elements: 12288 / 12288 (100%)
First 5 mismatches are at indices:
 [0, 0, 0]: -0.343720942735672 (ACTUAL), -20.0 (DESIRED)
 [0, 0, 1]: 1.2508255243301392 (ACTUAL), 20.0 (DESIRED)
 [0, 0, 2]: 1.318390965461731 (ACTUAL), 20.0 (DESIRED)
 [0, 1, 0]: -0.43831267952919006 (ACTUAL), -20.0 (DESIRED)
 [0, 1, 1]: 0.6967881321907043 (ACTUAL), 20.0 (DESIRED)
Max absolute difference among violations: 19.994106
Max relative difference among violations: 0.9997053
 ACTUAL: array([[[-0.343721,  1.250826,  1.318391],
        [-0.438313,  0.696788, -0.897758],
        [ 1.440009,  1.021103, -0.478852],...
 DESIRED: array([[[-20.,  20.,  20.],
        [-20.,  20., -20.],
        [ 20.,  20., -20.],...
======================== 1 failed, 1703 passed in 7.38s ========================</pre>

python314Packages.albucore
<pre>=========================== short test summary info ============================
FAILED tests/test_normalize_per_image.py::test_normalize_consistency_across_shapes[uint8-image] - AssertionError:
Not equal to tolerance rtol=1e-05, atol=1e-05
Normalization inconsistent between single image and volume for image
Mismatched elements: 12288 / 12288 (100%)
First 5 mismatches are at indices:
 [0, 0, 0]: -0.343720942735672 (ACTUAL), -20.0 (DESIRED)
 [0, 0, 1]: 1.2508255243301392 (ACTUAL), 20.0 (DESIRED)
 [0, 0, 2]: 1.318390965461731 (ACTUAL), 20.0 (DESIRED)
 [0, 1, 0]: -0.43831267952919006 (ACTUAL), -20.0 (DESIRED)
 [0, 1, 1]: 0.6967881321907043 (ACTUAL), 20.0 (DESIRED)
Max absolute difference among violations: 19.994106
Max relative difference among violations: 0.9997053
 ACTUAL: array([[[-0.343721,  1.250826,  1.318391],
        [-0.438313,  0.696788, -0.897758],
        [ 1.440009,  1.021103, -0.478852],...
 DESIRED: array([[[-20.,  20.,  20.],
        [-20.,  20., -20.],
        [ 20.,  20., -20.],...
======================== 1 failed, 1703 passed in 7.53s ========================</pre>
