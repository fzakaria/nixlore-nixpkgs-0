From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.solidpython2: skip example 18 with missing reference fixture
Date: Sat, 23 May 2026 14:11:38 +0000
Message-ID: <523370.c4525608824@nixpkgs.nixlore.dev>
In-Reply-To: <523370@nixpkgs.nixlore.dev>
References: <523370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523370#issuecomment-4525608824
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523370`
Commit: [`e60c75c0048eb389274615105c91ddefbeb76bf0`](https://github.com/NixOS/nixpkgs/commit/e60c75c0048eb389274615105c91ddefbeb76bf0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e60c75c0048eb389274615105c91ddefbeb76bf0..pull/523370/head))
Merge: [`6e2c22617e72bd1b5aa98f7aef54a27045fba99d`](https://github.com/NixOS/nixpkgs/commit/6e2c22617e72bd1b5aa98f7aef54a27045fba99d)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26334563129

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.solidpython2
- python313Packages.solidpython2.dist
- python314Packages.solidpython2
- python314Packages.solidpython2.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.solidpython2
- python313Packages.solidpython2.dist
- python314Packages.solidpython2
- python314Packages.solidpython2.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.solidpython2
- python313Packages.solidpython2.dist
- python314Packages.solidpython2
- python314Packages.solidpython2.dist

---

Error logs: `x86_64-darwin`

python313Packages.solidpython2
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/build/nix-3252-806238411/source/tests/examples_test.py&quot;, line 62, in test_examples
    subprocess.check_call(
    ~~~~~~~~~~~~~~~~~~~~~^
        [
        ^
    ...&lt;3 lines&gt;...
        ]
        ^
    )
    ^
  File &quot;/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;diff&#x27;, &#x27;/nix/store/vi9fyc950siq0i80cfpflgbh0lkvyg1v-source/tests/examples_scad/07-libs-bosl2.scad&#x27;, &#x27;/nix/build/nix-3252-806238411/source/tests/examples_scad/07-libs-bosl2.scad&#x27;]&#x27; returned non-zero exit status 1.

----------------------------------------------------------------------
Ran 1 test in 2.634s

FAILED (errors=1)</pre>

python314Packages.solidpython2
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/build/nix-3252-806238412/source/tests/examples_test.py&quot;, line 62, in test_examples
    subprocess.check_call(
    ~~~~~~~~~~~~~~~~~~~~~^
        [
        ^
    ...&lt;3 lines&gt;...
        ]
        ^
    )
    ^
  File &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/subprocess.py&quot;, line 420, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;diff&#x27;, &#x27;/nix/store/vi9fyc950siq0i80cfpflgbh0lkvyg1v-source/tests/examples_scad/07-libs-bosl2.scad&#x27;, &#x27;/nix/build/nix-3252-806238412/source/tests/examples_scad/07-libs-bosl2.scad&#x27;]&#x27; returned non-zero exit status 1.

----------------------------------------------------------------------
Ran 1 test in 2.617s

FAILED (errors=1)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.solidpython2
- python313Packages.solidpython2.dist
- python314Packages.solidpython2
- python314Packages.solidpython2.dist

---

Error logs: `aarch64-darwin`

python313Packages.solidpython2
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/build/nix-5766-2604916087/source/tests/examples_test.py&quot;, line 62, in test_examples
    subprocess.check_call(
    ~~~~~~~~~~~~~~~~~~~~~^
        [
        ^
    ...&lt;3 lines&gt;...
        ]
        ^
    )
    ^
  File &quot;/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;diff&#x27;, &#x27;/nix/store/vi9fyc950siq0i80cfpflgbh0lkvyg1v-source/tests/examples_scad/07-libs-bosl2.scad&#x27;, &#x27;/nix/build/nix-5766-2604916087/source/tests/examples_scad/07-libs-bosl2.scad&#x27;]&#x27; returned non-zero exit status 1.

----------------------------------------------------------------------
Ran 1 test in 1.655s

FAILED (errors=1)</pre>

python314Packages.solidpython2
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/build/nix-5766-2604916088/source/tests/examples_test.py&quot;, line 62, in test_examples
    subprocess.check_call(
    ~~~~~~~~~~~~~~~~~~~~~^
        [
        ^
    ...&lt;3 lines&gt;...
        ]
        ^
    )
    ^
  File &quot;/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/subprocess.py&quot;, line 420, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;diff&#x27;, &#x27;/nix/store/vi9fyc950siq0i80cfpflgbh0lkvyg1v-source/tests/examples_scad/07-libs-bosl2.scad&#x27;, &#x27;/nix/build/nix-5766-2604916088/source/tests/examples_scad/07-libs-bosl2.scad&#x27;]&#x27; returned non-zero exit status 1.

----------------------------------------------------------------------
Ran 1 test in 1.655s

FAILED (errors=1)</pre>
