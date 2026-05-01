From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adslib: 0-unstable-2021-11-07 -> 0-unstable-2026-04-27
Date: Fri, 01 May 2026 03:48:48 +0000
Message-ID: <515286.c4357699543@nixpkgs.nixlore.dev>
In-Reply-To: <515286@nixpkgs.nixlore.dev>
References: <515286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515286#issuecomment-4357699543
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515286`
Commit: [`5b622770c92c20a139c2eda17cae03b4899cace7`](https://github.com/NixOS/nixpkgs/commit/5b622770c92c20a139c2eda17cae03b4899cace7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b622770c92c20a139c2eda17cae03b4899cace7..pull/515286/head))
Merge: [`3d710e78c6008327bd8e2aeea575dd9a1a1d01a8`](https://github.com/NixOS/nixpkgs/commit/3d710e78c6008327bd8e2aeea575dd9a1a1d01a8)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/25201174392

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.pyads
- python313Packages.pyads.dist

  :white_check_mark: 3 packages built:

- adslib
- python314Packages.pyads
- python314Packages.pyads.dist

---

Error logs: `x86_64-linux`

python313Packages.pyads
<pre>============================= test session starts ==============================
platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: tox.ini
testpaths: tests
collecting ...
collected 113 items

tests/test_ads.py ........                                               [  7%]
tests/test_connection_class.py ......................................... [ 43%]
..........................                                               [ 66%]
tests/test_filetimes.py .                                                [ 67%]
tests/test_plc_ams.py .                                                  [ 68%]
tests/test_plc_route.py ..                                               [ 69%]
tests/test_symbol.py .............................                       [ 95%]
tests/test_testserver.py ...                                             [ 98%]
tests/test_utils.py ..                                                   [100%]

============================= 113 passed in 13.12s =============================
/nix/store/ksw33i9lj8wfm42da4qnmhrq0iaggfvd-pytest-check-hook/nix-support/setup-hook: line 23:   217 Segmentation fault         (core dumped) /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- adslib
- python313Packages.pyads
- python313Packages.pyads.dist
- python314Packages.pyads
- python314Packages.pyads.dist
