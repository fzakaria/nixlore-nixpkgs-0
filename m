From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wgpu: 0.32.0 -> 0.33.0, python3Packages.rendercanvas: 2.7.2 -> 3.0.0
Date: Wed, 11 Nov 2026 22:45:39 +0000
Message-ID: <586942.c6808905473@nixpkgs.nixlore.dev>
In-Reply-To: <586942@nixpkgs.nixlore.dev>
References: <586942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586942#issuecomment-6808905473
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586942`
Commit: `1534d4666ba851cddaba49a9b5486522afcdbf92`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- python314Packages.rendercanvas

  ✅ 3 packages built:

- python313Packages.wgpu
- python313Packages.rendercanvas
- python314Packages.wgpu

---
### `aarch64-darwin`

  ✅ 4 packages built:

- python313Packages.rendercanvas
- python313Packages.wgpu
- python314Packages.rendercanvas
- python314Packages.wgpu

---

python314Packages.rendercanvas
<pre>
        sleep_time1 = times[1] - times[0]
&gt;       sleep_time2 = times[2] - times[1]
                      ^^^^^^^^
E       IndexError: list index out of range

tests/test_asyncadapter.py:65: IndexError
=============================== warnings summary ===============================
tests/test_backend_asyncio.py::test_backend_asyncio[backend_loop_deletion2]
tests/test_backend_raw.py::test_backend_raw[backend_loop_deletion2]
tests/test_backend_trio.py::test_backend_trio[backend_loop_deletion2]
  /build/source/tests/testutils_backends.py:45: RuntimeWarning: coroutine &#x27;backend_loop_deletion2.&lt;locals&gt;.foo&#x27; was never awaited
    gc.collect()
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_asyncadapter.py::test_event - IndexError: list index out of range
===== 1 failed, 115 passed, 13 skipped, 5 deselected, 3 warnings in 15.92s =====</pre>
