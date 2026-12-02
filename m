From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Wed, 02 Dec 2026 05:33:48 +0000
Message-ID: <589464.c7336062949@nixpkgs.nixlore.dev>
In-Reply-To: <589464@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#issuecomment-7336062949
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589464 --checkout commit --additional-package python3Packages.emerge.tests`
Commit: `77d1361ad1e7e0ff28911e887e46e99f1df0ed4b`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python3Packages.emerge.tests.full

  ✅ 2 tests built:

- python3Packages.emerge.tests.first-simulation
- python3Packages.emerge.tests.resonant-cavity

  ✅ 12 packages built:

- python313Packages.corvid-solver
- python313Packages.emcad
- python313Packages.emsutil
- python313Packages.scikit-umfpack
- python313Packages.sparta-solver
- python314Packages.corvid-solver
- python314Packages.emcad
- python313Packages.emerge
- python314Packages.emsutil
- python314Packages.scikit-umfpack
- python314Packages.sparta-solver
- python314Packages.emerge

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- python3Packages.emerge.tests.full

  ✅ 2 tests built:

- python3Packages.emerge.tests.first-simulation
- python3Packages.emerge.tests.resonant-cavity

  ✅ 12 packages built:

- python313Packages.corvid-solver
- python313Packages.emcad
- python313Packages.emsutil
- python313Packages.emerge
- python313Packages.sparta-solver
- python314Packages.corvid-solver
- python313Packages.scikit-umfpack
- python314Packages.emcad
- python314Packages.emsutil
- python314Packages.scikit-umfpack
- python314Packages.sparta-solver
- python314Packages.emerge

---
### `aarch64-darwin`

  ✅ 3 tests built:

- python3Packages.emerge.tests.first-simulation
- python3Packages.emerge.tests.resonant-cavity
- python3Packages.emerge.tests.full

  ✅ 14 packages built:

- python313Packages.corvid-solver
- python313Packages.emcad
- python313Packages.emerge-aasds
- python313Packages.emsutil
- python313Packages.scikit-umfpack
- python313Packages.sparta-solver
- python314Packages.corvid-solver
- python314Packages.emcad
- python313Packages.emerge
- python314Packages.emerge
- python314Packages.emsutil
- python314Packages.emerge-aasds
- python314Packages.scikit-umfpack
- python314Packages.sparta-solver

---

python3Packages.emerge.tests.full
<pre>tests/test_abc.py ...                                                    [  2%]
tests/test_amr.py ....                                                   [  4%]
tests/test_combine_ports.py ...                                          [  7%]
tests/test_conductor_limits.py .                                         [  7%]
tests/test_csc_submatrix.py ..                                           [  9%]
tests/test_degenerate_port_modes.py ....                                 [ 12%]
tests/test_demo1.py .                                                    [ 12%]
tests/test_demo10.py .                                                   [ 13%]
tests/test_demo11.py .                                                   [ 14%]
tests/test_demo2.py .                                                    [ 14%]
tests/test_demo3.py .                                                    [ 15%]
tests/test_demo3patch.py .                                               [ 16%]
tests/test_demo4.py .                                                    [ 17%]
tests/test_demo6.py .                                                    [ 17%]
tests/test_demo7.py .                                                    [ 18%]
tests/test_demo8.py .                                                    [ 19%]
tests/test_demo9.py .                                                    [ 19%]
tests/test_device.py ...........                                         [ 27%]
tests/test_farfield_ports.py ..                                          [ 29%]
tests/test_farfield_surfaces.py ./nix/store/lwvh1pyl4rwiksr80fh04p31nzya0q30-pytest-check-hook/nix-support/setup-hook: line 23:  1725 Killed                     /nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---

python3Packages.emerge.tests.full
<pre>tests/test_abc.py ...                                                    [  2%]
tests/test_amr.py ....                                                   [  4%]
tests/test_combine_ports.py ...                                          [  7%]
tests/test_conductor_limits.py .                                         [  7%]
tests/test_csc_submatrix.py ..                                           [  9%]
tests/test_degenerate_port_modes.py ....                                 [ 12%]
tests/test_demo1.py .                                                    [ 12%]
tests/test_demo10.py .                                                   [ 13%]
tests/test_demo11.py .                                                   [ 14%]
tests/test_demo2.py .                                                    [ 14%]
tests/test_demo3.py .                                                    [ 15%]
tests/test_demo3patch.py .                                               [ 16%]
tests/test_demo4.py .                                                    [ 17%]
tests/test_demo6.py .                                                    [ 17%]
tests/test_demo7.py .                                                    [ 18%]
tests/test_demo8.py .                                                    [ 19%]
tests/test_demo9.py .                                                    [ 19%]
tests/test_device.py ...........                                         [ 27%]
tests/test_farfield_ports.py ..                                          [ 29%]
tests/test_farfield_surfaces.py ./nix/store/kz7m6j4ss99yc6m3xpxxzjf3bc8hma03-pytest-check-hook/nix-support/setup-hook: line 23:  1728 Killed                     /nix/store/01kb7mraj8vbb2cyi8vg0l58swpxsk8m-python3-3.14.10/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
