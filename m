From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymc: 5.24.1 -> 5.25.0
Date: Wed, 23 Jul 2025 04:07:11 +0000
Message-ID: <427576.c3105607333@nixpkgs.nixlore.dev>
In-Reply-To: <427576@nixpkgs.nixlore.dev>
References: <427576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427576#issuecomment-3105607333
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427576`
Commit: `51e92b9701e923ebccce4df0caaee9ec2469effe`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.nutpie
- python312Packages.nutpie.dist

  :white_check_mark: 4 packages built:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.pymc
- python312Packages.pymc.dist

---

Error logs: `aarch64-linux`

python312Packages.nutpie
<pre>         0.54095067, 1.409945  , 1.22564135, 0.26496027, 0.1599943 ,
         0.42383589, 0.35015801, 0.38888445, 1.39506569, 0.72770102,
         1.80674255, 0.46638885, 1.6157389 , 1.6157389 , 0.42773956,
         0.21798299, 0.14578963, 1.0132065 , 1.0132065 , 1.19713289,
         0.39079146, 0.22368685, 0.14901917, 0.10386585, 0.1537675 ,
         0.12941973, 0.34637114, 0.81455337, 2.41042419, 0.42738952,
         0.32229096, 0.24891091, 0.85440412, 1.35372438, 1.35372438,
         2.0054608 , 0.04578806, 0.04156436, 0.07975505, 0.09130765,
         0.07094797, 0.00993872, 0.42144829, 0.55037687, 0.60938676,
         0.49048681, 2.6607037 , 0.32803965, 0.38599937, 0.49729386,
         1.67108574, 1.14327509, 1.14327509, 0.90306264, 0.90306264,
         0.90306264, 0.69126881, 2.00150821, 0.58767151, 0.79678972,
         1.35562904, 0.59847138, 0.68182582, 0.81829614, 1.14264835,
         0.11309381, 0.25086143, 0.28449118, 0.00420445, 0.00566936]), which will be an error in a future version of pytest.  Did you mean to use `assert` instead of `return`?
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_pymc.py::test_wait_timeout[numba-None] - Failed: Timeout (>20.0s) from pytest-timeout.
= 1 failed, 54 passed, 1 deselected, 2 xpassed, 7 warnings in 1266.81s (0:21:06) =</pre>
