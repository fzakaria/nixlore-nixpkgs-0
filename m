From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] radian: 0.6.13 -> 0.6.15
Date: Sun, 09 Nov 2025 02:10:59 +0000
Message-ID: <459936.c3507324869@nixpkgs.nixlore.dev>
In-Reply-To: <459936@nixpkgs.nixlore.dev>
References: <459936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459936#issuecomment-3507324869
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459936`
Commit: [`67d29bde9136a28d52eefb195a9622e60e47f286`](https://github.com/NixOS/nixpkgs/commit/67d29bde9136a28d52eefb195a9622e60e47f286) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67d29bde9136a28d52eefb195a9622e60e47f286..pull/459936/head))
Merge: [`b4773636cddf5c1078fd8550215bd08de72a6583`](https://github.com/NixOS/nixpkgs/commit/b4773636cddf5c1078fd8550215bd08de72a6583)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19201762464

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python312Packages.radian
- python312Packages.radian.dist
- python313Packages.radian
- python313Packages.radian.dist
- vscode-extensions.reditorsupport.r

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python312Packages.radian
- python312Packages.radian.dist
- python313Packages.radian
- python313Packages.radian.dist
- vscode-extensions.reditorsupport.r

---
### `x86_64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- python312Packages.radian
- python312Packages.radian.dist
- python313Packages.radian
- python313Packages.radian.dist
- vscode-extensions.reditorsupport.r

---

Error logs: `x86_64-darwin`

python312Packages.radian
<pre>
self = &lt;tests.terminal.Var object at 0x10f5223f0&gt;
op = &lt;method &#x27;startswith&#x27; of &#x27;str&#x27; objects&gt;, operand = &#x27;r$&gt;&#x27;, timeout = 5

    def _assert(self, op, operand, timeout=5):
        t = time.time()
        while time.time() - t &lt; timeout:
            value = self.getter()
            if op(value, operand):
                break
            time.sleep(0.05)
        else:
&gt;           raise Exception(&quot;value is {}&quot;.format(value))
E           Exception: value is

tests/terminal.py:88: Exception
=========================== short test summary info ============================
FAILED tests/test_aaa.py::test_aaa - Exception: value is
FAILED tests/test_readline.py::test_readline - Exception: value is
=================== 2 failed, 13 passed in 201.51s (0:03:21) ===================</pre>

python313Packages.radian
<pre>
self = &lt;tests.terminal.Var object at 0x10b4b16d0&gt;
op = &lt;method &#x27;startswith&#x27; of &#x27;str&#x27; objects&gt;, operand = &#x27;r$&gt;&#x27;, timeout = 5

    def _assert(self, op, operand, timeout=5):
        t = time.time()
        while time.time() - t &lt; timeout:
            value = self.getter()
            if op(value, operand):
                break
            time.sleep(0.05)
        else:
&gt;           raise Exception(&quot;value is {}&quot;.format(value))
E           Exception: value is

tests/terminal.py:88: Exception
=========================== short test summary info ============================
FAILED tests/test_aaa.py::test_aaa - Exception: value is
FAILED tests/test_readline.py::test_readline - Exception: value is
=================== 2 failed, 13 passed in 203.01s (0:03:23) ===================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- python312Packages.radian
- python312Packages.radian.dist
- python313Packages.radian
- python313Packages.radian.dist
- vscode-extensions.reditorsupport.r
