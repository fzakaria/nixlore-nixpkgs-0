From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvips: 3.0.0 -> 3.1.1
Date: Mon, 22 Dec 2025 22:42:55 +0000
Message-ID: <469839.c3684439840@nixpkgs.nixlore.dev>
In-Reply-To: <469839@nixpkgs.nixlore.dev>
References: <469839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469839#issuecomment-3684439840
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469839`
Commit: [`b012de68337630109ef4b299f114fd5123d9753f`](https://github.com/NixOS/nixpkgs/commit/b012de68337630109ef4b299f114fd5123d9753f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b012de68337630109ef4b299f114fd5123d9753f..pull/469839/head))
Merge: [`a3701acb5b3a789bab6c887797abda69f50c7dcc`](https://github.com/NixOS/nixpkgs/commit/a3701acb5b3a789bab6c887797abda69f50c7dcc)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/20445554852

---
### `x86_64-linux`

  :white_check_mark: 30 packages built:

- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.scooby
- python313Packages.scooby.dist

---
### `aarch64-linux`

  :x: 30 packages failed to build:

- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.scooby
- python313Packages.scooby.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 30 packages failed to build:

- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.scooby
- python313Packages.scooby.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 14 packages failed to build:

- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist

  :white_check_mark: 16 packages built:

- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.scooby
- python313Packages.scooby.dist

---

Error logs: `aarch64-darwin`

python312Packages.pyvips
<pre>
        def posteval_cb(image, progress):
            nonlocal seen_posteval
            seen_posteval = True

        image = pyvips.Image.black(1, 100000)
        image.set_progress(True)
        image.signal_connect(&#x27;preeval&#x27;, preeval_cb)
        image.signal_connect(&#x27;eval&#x27;, eval_cb)
        image.signal_connect(&#x27;posteval&#x27;, posteval_cb)
        image.avg()

        assert seen_preeval
&gt;       assert seen_eval
E       assert False

tests/test_progress.py:34: AssertionError
=========================== short test summary info ============================
FAILED tests/test_progress.py::TestProgress::test_progress - assert False
=================== 1 failed, 46 passed, 7 skipped in 1.33s ====================</pre>
