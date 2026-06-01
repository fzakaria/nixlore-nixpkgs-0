From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ale-py: fix darwin build
Date: Mon, 01 Jun 2026 11:17:09 +0000
Message-ID: <526693.c4592057361@nixpkgs.nixlore.dev>
In-Reply-To: <526693@nixpkgs.nixlore.dev>
References: <526693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526693#issuecomment-4592057361
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526693`
Commit: `58ac9d7088344b5b090e73f9afcc5e08cbb8821c`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.stable-baselines3
- python314Packages.stable-baselines3

  :white_check_mark: 2 packages built:

- python313Packages.ale-py
- python314Packages.ale-py

---

python313Packages.stable-baselines3
<pre>tests/test_vec_envs.py::test_subproc_start_method
tests/test_vec_envs.py::test_vec_seeding[SubprocVecEnv]
tests/test_vec_envs.py::test_vec_seeding[SubprocVecEnv]
tests/test_vec_envs.py::test_vec_seeding[SubprocVecEnv]
  /nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=24182) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/test_vec_normalize.py::test_discrete_obs
tests/test_vec_normalize.py::test_discrete_obs
  /nix/store/g831fvyn9ph7zbn1igybbgmirzm8jjxc-python3.13-gymnasium-1.3.0/lib/python3.13/site-packages/gymnasium/envs/registration.py:513: DeprecationWarning: WARN: The environment CliffWalking-v0 is out of date. You should consider upgrading to version `v1`.
    logger.deprecation(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_logger.py::test_report_figure_to_tensorboard - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[stdout] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[log] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[json] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[csv] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
= 5 failed, 637 passed, 19 skipped, 38 deselected, 9 warnings in 104.96s (0:01:44) =</pre>

python314Packages.stable-baselines3
<pre>tests/test_vec_envs.py::test_subproc_start_method
tests/test_vec_envs.py::test_vec_seeding[SubprocVecEnv]
tests/test_vec_envs.py::test_vec_seeding[SubprocVecEnv]
tests/test_vec_envs.py::test_vec_seeding[SubprocVecEnv]
  /nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=24189) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/test_vec_normalize.py::test_discrete_obs
tests/test_vec_normalize.py::test_discrete_obs
  /nix/store/q9dnhbzwfs0y2wmwc171ql1s7fqkgv9y-python3.14-gymnasium-1.3.0/lib/python3.14/site-packages/gymnasium/envs/registration.py:513: DeprecationWarning: WARN: The environment CliffWalking-v0 is out of date. You should consider upgrading to version `v1`.
    logger.deprecation(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_logger.py::test_report_figure_to_tensorboard - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[stdout] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[log] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[json] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
FAILED tests/test_logger.py::test_unsupported_figure_format[csv] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
= 5 failed, 637 passed, 19 skipped, 38 deselected, 9 warnings in 104.35s (0:01:44) =</pre>
