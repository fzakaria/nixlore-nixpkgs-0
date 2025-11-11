From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: fix darwin tests
Date: Tue, 11 Nov 2025 00:24:59 +0000
Message-ID: <460474.c3514461113@nixpkgs.nixlore.dev>
In-Reply-To: <460474@nixpkgs.nixlore.dev>
References: <460474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460474#issuecomment-3514461113
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460474`
Commit: [`04dcb19b1bb86def14fe5aa72000a29c8b56260a`](https://github.com/NixOS/nixpkgs/commit/04dcb19b1bb86def14fe5aa72000a29c8b56260a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04dcb19b1bb86def14fe5aa72000a29c8b56260a..pull/460474/head))
Merge: [`a349190f1e88b09ca5a5b36affae76b7bf42af2a`](https://github.com/NixOS/nixpkgs/commit/a349190f1e88b09ca5a5b36affae76b7bf42af2a)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/19246081223

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python312Packages.regina
- regina-normal (python313Packages.regina)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python312Packages.regina
- regina-normal (python313Packages.regina)

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.regina
- regina-normal (python313Packages.regina)

---

Error logs: `x86_64-darwin`

python312Packages.regina
<pre>The full output file(s) produced by Regina are in the directory:
    /nix/build/nix-6881-3165352434/regina.SdB

    Start 4: python-basic
2/6 Test #3: python-test ......................   Passed  190.00 sec
    Start 5: python-sub
3/6 Test #5: python-sub .......................   Passed    5.26 sec
    Start 6: python-callback
4/6 Test #6: python-callback ..................   Passed    4.37 sec
5/6 Test #4: python-basic .....................   Passed  150.83 sec
6/6 Test #1: cpp-test .........................   Passed  634.24 sec

83% tests passed, 1 tests failed out of 6

Total Test time (real) = 634.31 sec

The following tests FAILED:
	  2 - utils-test (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

regina-normal
<pre>        -    Twisted S³ x~ S¹
        +    Twisted S?? x~ S??

         5 non-matches.
         --------------------
        ...

One or more tests failed.
Please see the list above for details.

The full output file(s) produced by Regina are in the directory:
    /nix/build/nix-6881-3165352433/regina.2B6

    Start 4: python-basic
2/6 Test #3: python-test ......................   Passed  191.69 sec
    Start 5: python-sub
3/6 Test #5: python-sub .......................   Passed    5.27 sec
    Start 6: python-callback
4/6 Test #6: python-callback ..................   Passed    3.95 sec
5/6 Test #4: python-basic .....................   Passed  150.79 sec</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.regina
- regina-normal (python313Packages.regina)

---

Error logs: `aarch64-darwin`

python312Packages.regina
<pre>The full output file(s) produced by Regina are in the directory:
    /nix/build/nix-9232-1916259229/regina.je7

    Start 4: python-basic
2/6 Test #3: python-test ......................   Passed   32.84 sec
    Start 5: python-sub
3/6 Test #5: python-sub .......................   Passed    2.17 sec
    Start 6: python-callback
4/6 Test #6: python-callback ..................   Passed    1.58 sec
5/6 Test #4: python-basic .....................   Passed   36.87 sec
6/6 Test #1: cpp-test .........................   Passed  250.11 sec

83% tests passed, 1 tests failed out of 6

Total Test time (real) = 250.14 sec

The following tests FAILED:
	  2 - utils-test (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

regina-normal
<pre>The full output file(s) produced by Regina are in the directory:
    /nix/build/nix-9232-1916259228/regina.J2U

    Start 4: python-basic
2/6 Test #3: python-test ......................   Passed   33.94 sec
    Start 5: python-sub
3/6 Test #5: python-sub .......................   Passed    2.12 sec
    Start 6: python-callback
4/6 Test #6: python-callback ..................   Passed    1.59 sec
5/6 Test #4: python-basic .....................   Passed   37.41 sec
6/6 Test #1: cpp-test .........................   Passed  247.19 sec

83% tests passed, 1 tests failed out of 6

Total Test time (real) = 247.23 sec

The following tests FAILED:
	  2 - utils-test (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>
