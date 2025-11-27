From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clu: init at 0.0.12
Date: Thu, 27 Nov 2025 22:05:16 +0000
Message-ID: <465743.c3587386401@nixpkgs.nixlore.dev>
In-Reply-To: <465743@nixpkgs.nixlore.dev>
References: <465743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465743#issuecomment-3587386401
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465743`
Commit: `cb002546c540d1e4c8ef304c5ef023b89b4caa64`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.clu
- python313Packages.clu.dist

  :white_check_mark: 2 packages built:

- python312Packages.clu
- python312Packages.clu.dist

---

Error logs: `x86_64-linux`

python313Packages.clu
<pre>    new_node = getattr(to, cls)()

clu/metrics_test.py::MetricsTest::test_loss_std
  /nix/store/h1nv6gkfigqqriz0r2ybyq79xxrwxm8p-python3.13-jax-0.8.1/lib/python3.13/site-packages/jax/_src/linear_util.py:421: DeprecationWarning: Passing arguments &#x27;a&#x27;, &#x27;a_min&#x27; or &#x27;a_max&#x27; to jax.numpy.clip is deprecated. Please use &#x27;arr&#x27;, &#x27;min&#x27; or &#x27;max&#x27; respectively instead.
    ans = _fun(*args, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED clu/periodic_actions_test.py::PeriodicCallbackTest::test_async_execution - AssertionError: Lists differ: [0, 2, 1, 3] != [0, 1, 2, 3]

First differing element 1:
2
1

- [0, 2, 1, 3]
?        ---

+ [0, 1, 2, 3]
?     +++
==== 1 failed, 328 passed, 11 skipped, 1 deselected, 517 warnings in 11.66s ====</pre>

flaky test, passed second time
