From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Test] python3Packages.fenics-{basix/dolfinx}: hardening enable glibcxxassertions
Date: Sat, 24 Jan 2026 11:54:20 +0000
Message-ID: <483329.c3794525645@nixpkgs.nixlore.dev>
In-Reply-To: <483329@nixpkgs.nixlore.dev>
References: <483329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483329#issuecomment-3794525645
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483329 -p python313Packages.fenics-dolfinx`
Commit: [`a67203fd50fa59b1bc2eb24ca1978e37fdcf1a7f`](https://github.com/NixOS/nixpkgs/commit/a67203fd50fa59b1bc2eb24ca1978e37fdcf1a7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a67203fd50fa59b1bc2eb24ca1978e37fdcf1a7f..pull/483329/head))
Merge: [`8d65315f64e04ed7ce05f6e2bb3a9091e9535f67`](https://github.com/NixOS/nixpkgs/commit/8d65315f64e04ed7ce05f6e2bb3a9091e9535f67)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/21314500628

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist (python313Packages.fenics-dolfinx.dist.dist)

---

Error logs: `x86_64-linux`

python313Packages.fenics-dolfinx
<pre>[localhost:01027] [12] /nix/store/mspk8fr6959mg949kvz9s6f1g6k8dkxa-python3.13-fenics-dolfinx-0.10.0.post5/lib/python3.13/site-packages/dolfinx/cpp.cpython-313-x86_64-linux-gnu.so(+0x1e10e4) [0x7fffcc7e10e4]
[localhost:01027] [13] /nix/store/mspk8fr6959mg949kvz9s6f1g6k8dkxa-python3.13-fenics-dolfinx-0.10.0.post5/lib/python3.13/site-packages/dolfinx/cpp.cpython-313-x86_64-linux-gnu.so(+0x2568b1) [0x7fffcc8568b1]
[localhost:01027] [14] /nix/store/mspk8fr6959mg949kvz9s6f1g6k8dkxa-python3.13-fenics-dolfinx-0.10.0.post5/lib/python3.13/site-packages/dolfinx/cpp.cpython-313-x86_64-linux-gnu.so(+0x56aa53) [0x7fffccb6aa53]
[localhost:01027] [15] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(PyObject_Vectorcall+0x5a) [0x7ffff798980a]
[localhost:01027] [16] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x9975) [0x7ffff7bde6c5]
[localhost:01027] [17] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(+0x2763eb) [0x7ffff7a763eb]
[localhost:01027] [18] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(+0x141c38) [0x7ffff7941c38]
[localhost:01027] [19] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x8e4) [0x7ffff7bd5634]
[localhost:01027] [20] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(+0x18865e) [0x7ffff798865e]
[localhost:01027] [21] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(+0x18a114) [0x7ffff798a114]
[localhost:01027] [22] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(_PyObject_MakeTpCall+0x1a2) [0x7ffff7988402]
[localhost:01027] [23] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x36be) [0x7ffff7bd840e]
[localhost:01027] [24] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(+0x18865e) [0x7ffff798865e]
[localhost:01027] [25] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(+0x18a114) [0x7ffff798a114]
[localhost:01027] [26] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(PyObject_Call+0x6a) [0x7ffff7a5e29a]
[localhost:01027] [27] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x8e4) [0x7ffff7bd5634]
[localhost:01027] [28] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(+0x18865e) [0x7ffff798865e]
[localhost:01027] [29] /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/libpython3.13.so.1.0(+0x18a114) [0x7ffff798a114]
[localhost:01027] *** End of error message ***
/nix/store/zai16nq3b9wphaz278l3kavw81gvf9m2-pytest-check-hook/nix-support/setup-hook: line 23:  1027 Aborted                    (core dumped) /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
