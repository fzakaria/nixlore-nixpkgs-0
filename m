From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sparklines: Switch to pyproject and switch license GPLv3+ -> MIT
Date: Thu, 28 Aug 2025 18:29:20 +0000
Message-ID: <437984.c3234530908@nixpkgs.nixlore.dev>
In-Reply-To: <437984@nixpkgs.nixlore.dev>
References: <437984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437984#issuecomment-3234530908
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437984`
Commit: [`eb83b55d5d7d221a5ec29d437e7f77de6b60ebe5`](https://github.com/NixOS/nixpkgs/commit/eb83b55d5d7d221a5ec29d437e7f77de6b60ebe5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb83b55d5d7d221a5ec29d437e7f77de6b60ebe5..pull/437984/head))
Merge: [`aa79400a7ee0f3e7372eafdc4947b2bf33c6148f`](https://github.com/NixOS/nixpkgs/commit/aa79400a7ee0f3e7372eafdc4947b2bf33c6148f)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/17304390297

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437984-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/g6dqrhrfyly09fmijk2fngq68s31pxl8-python3.12-sparklines-0.7.0 \
  /nix/store/fsaljjx17djcamh9mqx1yp8fb3b63is4-python3.12-sparklines-0.7.0-dist \
  /nix/store/d0wnnbc07lw3yi526jfydnvli4j9z8ga-python3.13-sparklines-0.7.0 \
  /nix/store/yfbnlbhrh2107g3x6jsvg722qz6acy7h-python3.13-sparklines-0.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437984-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/0rnbwbbf5fgrwpf75pfdvahp22l3gkkh-python3.12-sparklines-0.7.0 \
  /nix/store/y4lfmanxgwdakxf9341pqhbfr1gfxzcz-python3.12-sparklines-0.7.0-dist \
  /nix/store/5ld6r75p0chlqfcgq0nyrdd6q9zkjxgj-python3.13-sparklines-0.7.0 \
  /nix/store/pv3g624dzs00j3mrv1q6dx65axqh35d2-python3.13-sparklines-0.7.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-437984-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/xlhcrljf34pa9sqmxs4c1zj2dnc30v9n-python3.13-sparklines-0.7.0 \
  /nix/store/ibm8isg93s2ha8iwv4cywnrzfzi7k1p0-python3.13-sparklines-0.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-437984-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/k9rbnb5w8w0y2abxarjy3gin0c27zya2-python3.12-sparklines-0.7.0 \
  /nix/store/8zcvksc0z60b2wnwjssbvhcdpp41f867-python3.12-sparklines-0.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.sparklines
- python312Packages.sparklines.dist
- python313Packages.sparklines
- python313Packages.sparklines.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.sparklines
- python312Packages.sparklines.dist
- python313Packages.sparklines
- python313Packages.sparklines.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.sparklines
- python312Packages.sparklines.dist

  :white_check_mark: 2 packages built:

- python313Packages.sparklines
- python313Packages.sparklines.dist

---

Error logs: `x86_64-darwin`

python312Packages.sparklines
<pre>
tests/test_sparkline.py ....................F.                           [100%]

=================================== FAILURES ===================================
____________________________ test_demo_consistency _____________________________

    def test_demo_consistency() -&gt; None:
        toplevel = os.path.abspath(os.path.join(os.path.dirname(__file__), &quot;..&quot;))
        with open(os.path.join(toplevel, &quot;tests&quot;, &quot;demo-output&quot;)) as stream:
            exp = stream.read()
        res = demo([])

&gt;       with open(&quot;/tmp/blah&quot;, &quot;w&quot;) as stream:
             ^^^^^^^^^^^^^^^^^^^^^^
E       PermissionError: [Errno 13] Permission denied: &#x27;/tmp/blah&#x27;

tests/test_sparkline.py:216: PermissionError
=========================== short test summary info ============================
FAILED tests/test_sparkline.py::test_demo_consistency - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/blah&#x27;
========================= 1 failed, 21 passed in 0.24s =========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.sparklines
- python313Packages.sparklines.dist

  :white_check_mark: 2 packages built:

- python312Packages.sparklines
- python312Packages.sparklines.dist

---

Error logs: `aarch64-darwin`

python313Packages.sparklines
<pre>
tests/test_sparkline.py ....................F.                           [100%]

=================================== FAILURES ===================================
____________________________ test_demo_consistency _____________________________

    def test_demo_consistency() -&gt; None:
        toplevel = os.path.abspath(os.path.join(os.path.dirname(__file__), &quot;..&quot;))
        with open(os.path.join(toplevel, &quot;tests&quot;, &quot;demo-output&quot;)) as stream:
            exp = stream.read()
        res = demo([])

&gt;       with open(&quot;/tmp/blah&quot;, &quot;w&quot;) as stream:
             ^^^^^^^^^^^^^^^^^^^^^^
E       PermissionError: [Errno 13] Permission denied: &#x27;/tmp/blah&#x27;

tests/test_sparkline.py:216: PermissionError
=========================== short test summary info ============================
FAILED tests/test_sparkline.py::test_demo_consistency - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/blah&#x27;
========================= 1 failed, 21 passed in 0.10s =========================</pre>
