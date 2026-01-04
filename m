From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.x-transformers: 2.11.24 -> 2.12.2
Date: Sun, 04 Jan 2026 17:39:55 +0000
Message-ID: <475477.c3708280921@nixpkgs.nixlore.dev>
In-Reply-To: <475477@nixpkgs.nixlore.dev>
References: <475477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475477#issuecomment-3708280921
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475477`
Commit: [`904f4f0ae7ca0939d36eaa0eab7e0faa51cafc63`](https://github.com/NixOS/nixpkgs/commit/904f4f0ae7ca0939d36eaa0eab7e0faa51cafc63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/904f4f0ae7ca0939d36eaa0eab7e0faa51cafc63..pull/475477/head))
Merge: [`df8c73be1bbf2e0fe948e48a22ba534060b2c693`](https://github.com/NixOS/nixpkgs/commit/df8c73be1bbf2e0fe948e48a22ba534060b2c693)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20695981206

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475477-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v0j8vbl3dpwyq3wjx4dss424n278pg1d-python3.13-x-transformers-2.12.2 \
  /nix/store/wfqcsvfvyihqcbwy5vs9yb86jv5iris6-python3.13-x-transformers-2.12.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475477-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6v370r794i3ighlpxqx2qs9yfwdp33jy-python3.13-x-transformers-2.12.2 \
  /nix/store/wkl7czfs7ccbwi7agh9y1mq2cywlm823-python3.13-x-transformers-2.12.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475477-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ivi4067p3hm2d42sir04qhflq79pl8d0-python3.13-x-transformers-2.12.2 \
  /nix/store/s5d3ak47d26z43af0jd05xak55w5apbs-python3.13-x-transformers-2.12.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475477-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yy8k0vf5sipgr6drqf6aw7y9q8s7gdci-python3.13-x-transformers-2.12.2 \
  /nix/store/pg35347qafk1mczisqq7gb8lvzvf9nyc-python3.13-x-transformers-2.12.2-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.x-transformers
- python314Packages.x-transformers.dist

  :white_check_mark: 2 packages built:

- python313Packages.x-transformers
- python313Packages.x-transformers.dist

---

Error logs: `x86_64-linux`

python314Packages.x-transformers
<pre>
        Example::

            @torch.compile(options={&quot;triton.cudagraphs&quot;: True}, fullgraph=True)
            def foo(x):
                return torch.sin(x) + torch.cos(x)

        &quot;&quot;&quot;
        import sysconfig

        _C._log_api_usage_once(&quot;torch.compile&quot;)
        if sys.version_info &gt;= (3, 14):
&gt;           raise RuntimeError(&quot;torch.compile is not supported on Python 3.14+&quot;)
E           RuntimeError: torch.compile is not supported on Python 3.14+

/nix/store/jp3dzvf16w4q3q4gnq639gqbjxzwcqhj-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/__init__.py:2590: RuntimeError
=========================== short test summary info ============================
FAILED tests/test_x_transformers.py::test_up[False] - RuntimeError: torch.compile is not supported on Python 3.14+
FAILED tests/test_x_transformers.py::test_up[True] - RuntimeError: torch.compile is not supported on Python 3.14+
================== 2 failed, 119 passed in 317.67s (0:05:17) ===================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.x-transformers
- python314Packages.x-transformers.dist

  :white_check_mark: 2 packages built:

- python313Packages.x-transformers
- python313Packages.x-transformers.dist

---

Error logs: `aarch64-linux`

python314Packages.x-transformers
<pre>
        Example::

            @torch.compile(options={&quot;triton.cudagraphs&quot;: True}, fullgraph=True)
            def foo(x):
                return torch.sin(x) + torch.cos(x)

        &quot;&quot;&quot;
        import sysconfig

        _C._log_api_usage_once(&quot;torch.compile&quot;)
        if sys.version_info &gt;= (3, 14):
&gt;           raise RuntimeError(&quot;torch.compile is not supported on Python 3.14+&quot;)
E           RuntimeError: torch.compile is not supported on Python 3.14+

/nix/store/ppcrlijsykdn4m49yd145q6sswpghg7m-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/__init__.py:2590: RuntimeError
=========================== short test summary info ============================
FAILED tests/test_x_transformers.py::test_up[False] - RuntimeError: torch.compile is not supported on Python 3.14+
FAILED tests/test_x_transformers.py::test_up[True] - RuntimeError: torch.compile is not supported on Python 3.14+
================== 2 failed, 119 passed in 666.60s (0:11:06) ===================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python314Packages.x-transformers
- python314Packages.x-transformers.dist

  :white_check_mark: 2 packages built:

- python313Packages.x-transformers
- python313Packages.x-transformers.dist

---

Error logs: `x86_64-darwin`

python314Packages.x-transformers
<pre>
        Example::

            @torch.compile(options={&quot;triton.cudagraphs&quot;: True}, fullgraph=True)
            def foo(x):
                return torch.sin(x) + torch.cos(x)

        &quot;&quot;&quot;
        import sysconfig

        _C._log_api_usage_once(&quot;torch.compile&quot;)
        if sys.version_info &gt;= (3, 14):
&gt;           raise RuntimeError(&quot;torch.compile is not supported on Python 3.14+&quot;)
E           RuntimeError: torch.compile is not supported on Python 3.14+

/nix/store/ara399sfav899gk70haibhp63kc92n5c-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/__init__.py:2590: RuntimeError
=========================== short test summary info ============================
FAILED tests/test_x_transformers.py::test_up[False] - RuntimeError: torch.compile is not supported on Python 3.14+
FAILED tests/test_x_transformers.py::test_up[True] - RuntimeError: torch.compile is not supported on Python 3.14+
================== 2 failed, 119 passed in 583.58s (0:09:43) ===================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python314Packages.x-transformers
- python314Packages.x-transformers.dist

  :white_check_mark: 2 packages built:

- python313Packages.x-transformers
- python313Packages.x-transformers.dist

---

Error logs: `aarch64-darwin`

python314Packages.x-transformers
<pre>
        Example::

            @torch.compile(options={&quot;triton.cudagraphs&quot;: True}, fullgraph=True)
            def foo(x):
                return torch.sin(x) + torch.cos(x)

        &quot;&quot;&quot;
        import sysconfig

        _C._log_api_usage_once(&quot;torch.compile&quot;)
        if sys.version_info &gt;= (3, 14):
&gt;           raise RuntimeError(&quot;torch.compile is not supported on Python 3.14+&quot;)
E           RuntimeError: torch.compile is not supported on Python 3.14+

/nix/store/h17yvi8qz45zakfscpb085fph0sqxw7l-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/__init__.py:2590: RuntimeError
=========================== short test summary info ============================
FAILED tests/test_x_transformers.py::test_up[False] - RuntimeError: torch.compile is not supported on Python 3.14+
FAILED tests/test_x_transformers.py::test_up[True] - RuntimeError: torch.compile is not supported on Python 3.14+
================== 2 failed, 119 passed in 997.13s (0:16:37) ===================</pre>
