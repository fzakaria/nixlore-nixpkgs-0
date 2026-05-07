From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-substrate-interface: init at 2.0.4
Date: Thu, 07 May 2026 00:58:12 +0000
Message-ID: <514648.c4393297184@nixpkgs.nixlore.dev>
In-Reply-To: <514648@nixpkgs.nixlore.dev>
References: <514648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514648#issuecomment-4393297184
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514648`
Commit: [`8acac8184a8624493adc075f5cee417293a8f39d`](https://github.com/NixOS/nixpkgs/commit/8acac8184a8624493adc075f5cee417293a8f39d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8acac8184a8624493adc075f5cee417293a8f39d..pull/514648/head))
Merge: [`c96ea062ad533014ef7bef4556b6023253bb03b5`](https://github.com/NixOS/nixpkgs/commit/c96ea062ad533014ef7bef4556b6023253bb03b5)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/25469616900

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.async-substrate-interface
- python313Packages.async-substrate-interface.dist
- python313Packages.cyscale
- python313Packages.cyscale.dist
- python314Packages.async-substrate-interface
- python314Packages.async-substrate-interface.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.async-substrate-interface
- python313Packages.async-substrate-interface.dist
- python313Packages.cyscale
- python313Packages.cyscale.dist
- python314Packages.async-substrate-interface
- python314Packages.async-substrate-interface.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.async-substrate-interface
- python314Packages.async-substrate-interface.dist

  :white_check_mark: 6 packages built:

- python313Packages.async-substrate-interface
- python313Packages.async-substrate-interface.dist
- python313Packages.cyscale
- python313Packages.cyscale.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist

---

Error logs: `x86_64-darwin`

python314Packages.async-substrate-interface
<pre>=================================== FAILURES ===================================
_________________________ test_runtime_cache_from_disk _________________________

    @pytest.mark.asyncio
    async def test_runtime_cache_from_disk():
        test_db_location = &quot;/tmp/async-substrate-interface-test-cache&quot;
        fake_chain = &quot;ws://fake.com&quot;
        fake_block = 1
        fake_hash = &quot;0xignore&quot;
        new_fake_block = 2
        new_fake_hash = &quot;0xnewfakehash&quot;

        if os.path.exists(test_db_location):
&gt;           os.remove(test_db_location)
E           PermissionError: [Errno 13] Permission denied: &#x27;/tmp/async-substrate-interface-test-cache&#x27;

tests/unit_tests/test_types.py:55: PermissionError
=========================== short test summary info ============================
FAILED tests/unit_tests/test_types.py::test_runtime_cache_from_disk - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/async-substrate-interf...
========================= 1 failed, 58 passed in 0.99s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.async-substrate-interface
- python314Packages.async-substrate-interface.dist

  :white_check_mark: 6 packages built:

- python313Packages.async-substrate-interface
- python313Packages.async-substrate-interface.dist
- python313Packages.cyscale
- python313Packages.cyscale.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist

---

Error logs: `aarch64-darwin`

python314Packages.async-substrate-interface
<pre>=================================== FAILURES ===================================
_________________________ test_runtime_cache_from_disk _________________________

    @pytest.mark.asyncio
    async def test_runtime_cache_from_disk():
        test_db_location = &quot;/tmp/async-substrate-interface-test-cache&quot;
        fake_chain = &quot;ws://fake.com&quot;
        fake_block = 1
        fake_hash = &quot;0xignore&quot;
        new_fake_block = 2
        new_fake_hash = &quot;0xnewfakehash&quot;

        if os.path.exists(test_db_location):
&gt;           os.remove(test_db_location)
E           PermissionError: [Errno 13] Permission denied: &#x27;/tmp/async-substrate-interface-test-cache&#x27;

tests/unit_tests/test_types.py:55: PermissionError
=========================== short test summary info ============================
FAILED tests/unit_tests/test_types.py::test_runtime_cache_from_disk - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/async-substrate-interf...
========================= 1 failed, 58 passed in 0.85s =========================</pre>
