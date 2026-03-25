From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glances: 4.5.0.5 -> 4.5.2
Date: Wed, 25 Mar 2026 07:19:42 +0000
Message-ID: <503276.c4124328212@nixpkgs.nixlore.dev>
In-Reply-To: <503276@nixpkgs.nixlore.dev>
References: <503276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503276#issuecomment-4124328212
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503276`
Commit: [`5633be819b3662d500d7f1eb2e2b60df34f23f95`](https://github.com/NixOS/nixpkgs/commit/5633be819b3662d500d7f1eb2e2b60df34f23f95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5633be819b3662d500d7f1eb2e2b60df34f23f95..pull/503276/head))
Merge: [`61773e84cbc55adbe7d25df7db9ee165e522e75b`](https://github.com/NixOS/nixpkgs/commit/61773e84cbc55adbe7d25df7db9ee165e522e75b)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/23529342412

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- glances
- glances.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- glances
- glances.dist

---

Error logs: `aarch64-linux`

glances
<pre>tests/test_plugin_sensors.py ..................................          [ 93%]
tests/test_restful.py ....................                               [ 97%]
tests/test_xmlrpc.py ...............                                     [100%]

=================================== FAILURES ===================================
______________ TestLoadHelperFunctions.test_phys_core_returns_int ______________

self = &lt;test_plugin_load.TestLoadHelperFunctions object at 0xffffebb66210&gt;

    def test_phys_core_returns_int(self):
        &quot;&quot;&quot;Test that phys_core returns an integer.&quot;&quot;&quot;
        cores = phys_core()
&gt;       assert isinstance(cores, int)
E       assert False
E        +  where False = isinstance(None, int)

tests/test_plugin_load.py:235: AssertionError
=========================== short test summary info ============================
FAILED tests/test_plugin_load.py::TestLoadHelperFunctions::test_phys_core_returns_int - assert False
========== 1 failed, 521 passed, 14 skipped, 13 deselected in 57.99s ===========</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- glances
- glances.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- glances
- glances.dist
