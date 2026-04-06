From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: migrate to by-name
Date: Mon, 06 Apr 2026 10:15:48 +0000
Message-ID: <506355.c4191644278@nixpkgs.nixlore.dev>
In-Reply-To: <506355@nixpkgs.nixlore.dev>
References: <506355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506355#issuecomment-4191644278
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506355`
Commit: [`0fb4a6fee47c30b68285fd54d63f9dad7086a9f7`](https://github.com/NixOS/nixpkgs/commit/0fb4a6fee47c30b68285fd54d63f9dad7086a9f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fb4a6fee47c30b68285fd54d63f9dad7086a9f7..pull/506355/head))
Merge: [`a2a96541ac37caebbe3008ad9017f197efcf1b2d`](https://github.com/NixOS/nixpkgs/commit/a2a96541ac37caebbe3008ad9017f197efcf1b2d)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/24027870278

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

self = &lt;test_plugin_load.TestLoadHelperFunctions object at 0xffffe3bc3250&gt;

    def test_phys_core_returns_int(self):
        &quot;&quot;&quot;Test that phys_core returns an integer.&quot;&quot;&quot;
        cores = phys_core()
&gt;       assert isinstance(cores, int)
E       assert False
E        +  where False = isinstance(None, int)

tests/test_plugin_load.py:235: AssertionError
=========================== short test summary info ============================
FAILED tests/test_plugin_load.py::TestLoadHelperFunctions::test_phys_core_returns_int - assert False
===== 1 failed, 521 passed, 14 skipped, 13 deselected in 67.32s (0:01:07) ======</pre>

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
