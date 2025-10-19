From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: fix build issue related to cmake 4.
Date: Sun, 19 Oct 2025 09:24:05 +0000
Message-ID: <453473.c3419508615@nixpkgs.nixlore.dev>
In-Reply-To: <453473@nixpkgs.nixlore.dev>
References: <453473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453473#issuecomment-3419508615
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453473`
Commit: [`985946b91261a5acd0cbe1ab7fab963e9b611645`](https://github.com/NixOS/nixpkgs/commit/985946b91261a5acd0cbe1ab7fab963e9b611645) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/985946b91261a5acd0cbe1ab7fab963e9b611645..pull/453473/head))
Merge: [`95bd56d3d35b4bdfd4b126e219d6b5f979b81599`](https://github.com/NixOS/nixpkgs/commit/95bd56d3d35b4bdfd4b126e219d6b5f979b81599)

Logs: https://github.com/andrewzah/nixpkgs-review-gha/actions/runs/18628331207

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python312Packages.galario

  :white_check_mark: 1 package built:

- galario

---

Error logs: `x86_64-linux`

python312Packages.galario
<pre>    from scipy.integrate import trapezoid, quadrature
E   ImportError: cannot import name &#x27;quadrature&#x27; from &#x27;scipy.integrate&#x27; (/nix/store/l06c2lyamcmgq5ndk5s70jdgzla1dy56-python3.12-scipy-1.16.1/lib/python3.12/site-packages/scipy/integrate/__init__.py)
=========================== short test summary info ============================
ERROR ../python_package/tests/test_galario.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.99s ===============================

67% tests passed, 1 tests failed out of 3

Label Time Summary:
pytest    =   1.53 sec*proc (1 test)
python    =   1.53 sec*proc (1 test)

Total Test time (real) =   1.53 sec

The following tests FAILED:
	  3 - galario (Failed)                                  pytest python
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python312Packages.galario

  :white_check_mark: 1 package built:

- galario

---

Error logs: `aarch64-linux`

python312Packages.galario
<pre>    from scipy.integrate import trapezoid, quadrature
E   ImportError: cannot import name &#x27;quadrature&#x27; from &#x27;scipy.integrate&#x27; (/nix/store/l5s10a40larx5x3zdg11p37rc1p7w3f6-python3.12-scipy-1.16.1/lib/python3.12/site-packages/scipy/integrate/__init__.py)
=========================== short test summary info ============================
ERROR ../python_package/tests/test_galario.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.81s ===============================

67% tests passed, 1 tests failed out of 3

Label Time Summary:
pytest    =   1.23 sec*proc (1 test)
python    =   1.23 sec*proc (1 test)

Total Test time (real) =   1.23 sec

The following tests FAILED:
	  3 - galario (Failed)                                  pytest python
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python312Packages.galario

  :white_check_mark: 1 package built:

- galario

---

Error logs: `x86_64-darwin`

python312Packages.galario
<pre>    from scipy.integrate import trapezoid, quadrature
E   ImportError: cannot import name &#x27;quadrature&#x27; from &#x27;scipy.integrate&#x27; (/nix/store/azsncx1p73rnmxagfj4p3vg6b776kijg-python3.12-scipy-1.16.1/lib/python3.12/site-packages/scipy/integrate/__init__.py)
=========================== short test summary info ============================
ERROR ../python_package/tests/test_galario.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
============================== 1 error in 33.40s ===============================

67% tests passed, 1 tests failed out of 3

Label Time Summary:
pytest    =  37.43 sec*proc (1 test)
python    =  37.43 sec*proc (1 test)

Total Test time (real) =  37.45 sec

The following tests FAILED:
	  3 - galario (Failed)                                  pytest python
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python312Packages.galario

  :white_check_mark: 1 package built:

- galario

---

Error logs: `aarch64-darwin`

python312Packages.galario
<pre>    from scipy.integrate import trapezoid, quadrature
E   ImportError: cannot import name &#x27;quadrature&#x27; from &#x27;scipy.integrate&#x27; (/nix/store/69kmcz5wg71s13h59r4xccxkh94s9nhi-python3.12-scipy-1.16.1/lib/python3.12/site-packages/scipy/integrate/__init__.py)
=========================== short test summary info ============================
ERROR ../python_package/tests/test_galario.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.34s ===============================

67% tests passed, 1 tests failed out of 3

Label Time Summary:
pytest    =   2.49 sec*proc (1 test)
python    =   2.49 sec*proc (1 test)

Total Test time (real) =   2.49 sec

The following tests FAILED:
	  3 - galario (Failed)                                  pytest python
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
