From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytensor: 2.31.7 -> 2.32.0
Date: Mon, 28 Jul 2025 13:20:12 +0000
Message-ID: <428940.c3127215564@nixpkgs.nixlore.dev>
In-Reply-To: <428940@nixpkgs.nixlore.dev>
References: <428940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428940#issuecomment-3127215564
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428940`
Commit: `095e03abeaf5247c00c8ffbe17b2d1706f7ee10c`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist

  :white_check_mark: 2 packages built:

- python312Packages.pytensor
- python312Packages.pytensor.dist

---

Error logs: `x86_64-linux`

python312Packages.pymc
<pre>  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/4yhrlxpc0i9k1qm2f58kbawkfjwr6aj6-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/__init__.py", line 50, in <module>
    from pymc import _version, gp, ode, sampling
  File "/nix/store/4yhrlxpc0i9k1qm2f58kbawkfjwr6aj6-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/gp/__init__.py", line 17, in <module>
    from pymc.gp import cov, mean, util
  File "/nix/store/4yhrlxpc0i9k1qm2f58kbawkfjwr6aj6-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/gp/util.py", line 25, in <module>
    from pymc.model.core import modelcontext
  File "/nix/store/4yhrlxpc0i9k1qm2f58kbawkfjwr6aj6-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/model/__init__.py", line 17, in <module>
    from pymc.model.core import *
  File "/nix/store/4yhrlxpc0i9k1qm2f58kbawkfjwr6aj6-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/model/core.py", line 53, in <module>
    from pymc.initial_point import PointType, make_initial_point_fn
  File "/nix/store/4yhrlxpc0i9k1qm2f58kbawkfjwr6aj6-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/initial_point.py", line 30, in <module>
    from pymc.logprob.transforms import Transform
  File "/nix/store/4yhrlxpc0i9k1qm2f58kbawkfjwr6aj6-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/logprob/__init__.py", line 52, in <module>
    import pymc.logprob.linalg
  File "/nix/store/4yhrlxpc0i9k1qm2f58kbawkfjwr6aj6-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/logprob/linalg.py", line 17, in <module>
    from pytensor.tensor.math import _matrix_matrix_matmul
ImportError: cannot import name '_matrix_matrix_matmul' from 'pytensor.tensor.math' (/nix/store/b66faaa013h5qlsba4vhd343na5ablm5-python3.12-pytensor-2.32.0/lib/python3.12/site-packages/pytensor/tensor/math.py)</pre>
