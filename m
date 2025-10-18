From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radian: 0.6.13 -> 0.6.15
Date: Sat, 18 Oct 2025 19:44:59 +0000
Message-ID: <453126.c3418766421@nixpkgs.nixlore.dev>
In-Reply-To: <453126@nixpkgs.nixlore.dev>
References: <453126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453126#issuecomment-3418766421
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453126`
Commit: [`4beb01a9cb7f3f5c65d0afa950d7a19d31b47118`](https://github.com/NixOS/nixpkgs/commit/4beb01a9cb7f3f5c65d0afa950d7a19d31b47118) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4beb01a9cb7f3f5c65d0afa950d7a19d31b47118..pull/453126/head))
Merge: [`45ee21f6899bde4e8d00f171f9089eb7ecb5892e`](https://github.com/NixOS/nixpkgs/commit/45ee21f6899bde4e8d00f171f9089eb7ecb5892e)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18619620399

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- radian
- radian.dist
- vscode-extensions.reditorsupport.r

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- radian
- radian.dist
- vscode-extensions.reditorsupport.r

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- radian
- radian.dist
- vscode-extensions.reditorsupport.r

---

Error logs: `x86_64-darwin`

radian
<pre>
self = &lt;tests.terminal.Var object at 0x10abe0910&gt;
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
=================== 2 failed, 13 passed in 148.10s (0:02:28) ===================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- radian
- radian.dist
- vscode-extensions.reditorsupport.r
