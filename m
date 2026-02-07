From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llguidance: 1.4.0 -> 1.5.0
Date: Sat, 07 Feb 2026 10:22:06 +0000
Message-ID: <487873.c3864104018@nixpkgs.nixlore.dev>
In-Reply-To: <487873@nixpkgs.nixlore.dev>
References: <487873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487873#issuecomment-3864104018
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487873`
Commit: `1d3b3890ef91b975c180f43364d044cffaf50656`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.guidance
- python314Packages.guidance.dist
- python314Packages.llguidance
- python314Packages.llguidance.dist

  :white_check_mark: 12 packages built:

- python313Packages.guidance
- python313Packages.guidance.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.llguidance
- python313Packages.llguidance.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- vllm
- vllm.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.guidance
- python314Packages.guidance.dist
- python314Packages.llguidance
- python314Packages.llguidance.dist

  :white_check_mark: 4 packages built:

- python313Packages.guidance
- python313Packages.guidance.dist
- python313Packages.llguidance
- python313Packages.llguidance.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python314Packages.guidance
- python314Packages.guidance.dist
- python314Packages.llguidance
- python314Packages.llguidance.dist

  :white_check_mark: 4 packages built:

- python313Packages.guidance
- python313Packages.guidance.dist
- python313Packages.llguidance
- python313Packages.llguidance.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python314Packages.guidance
- python314Packages.guidance.dist
- python314Packages.llguidance
- python314Packages.llguidance.dist

  :white_check_mark: 4 packages built:

- python313Packages.guidance
- python313Packages.guidance.dist
- python313Packages.llguidance
- python313Packages.llguidance.dist

---

Error logs: `x86_64-linux`

python314Packages.llguidance
<pre>configfile: pyproject.toml
plugins: hypothesis-6.145.1
collecting ...
collecting 0 items / 1 error
collected 18 items / 1 error / 2 deselected / 16 selected

==================================== ERRORS ====================================
_____________ ERROR collecting python/torch_tests/test_bitmask.py ______________
python/torch_tests/test_bitmask.py:12: in &lt;module&gt;
    import llguidance.torch
/nix/store/a6yrxvab7nfq8w3ymwg46qc7zm6nxzc7-python3.14-llguidance-1.5.0/lib/python3.14/site-packages/llguidance/torch.py:19: in &lt;module&gt;
    @torch.compile(dynamic=True)  # faster than dynamic=False and jit.script
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/2l7qdzianqv1plk5qkfzqxk4mdyikfji-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/__init__.py:2590: in compile
    raise RuntimeError(&quot;torch.compile is not supported on Python 3.14+&quot;)
E   RuntimeError: torch.compile is not supported on Python 3.14+
=========================== short test summary info ============================
ERROR python/torch_tests/test_bitmask.py - RuntimeError: torch.compile is not supported on Python 3.14+
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 deselected, 1 error in 0.93s ========================</pre>

---

Error logs: `aarch64-linux`

python314Packages.llguidance
<pre>collected 18 items / 1 error / 2 deselected / 16 selected

==================================== ERRORS ====================================
_____________ ERROR collecting python/torch_tests/test_bitmask.py ______________
python/torch_tests/test_bitmask.py:12: in &lt;module&gt;
    import llguidance.torch
/nix/store/k6ibb3b255zcd08s9nmpmqnl25vxch8j-python3.14-llguidance-1.5.0/lib/python3.14/site-packages/llguidance/torch.py:19: in &lt;module&gt;
    @torch.compile(dynamic=True)  # faster than dynamic=False and jit.script
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/5qcgw32qjnwx8nm91g5c1yw311425k69-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/__init__.py:2590: in compile
    raise RuntimeError(&quot;torch.compile is not supported on Python 3.14+&quot;)
E   RuntimeError: torch.compile is not supported on Python 3.14+
------------------------------- Captured stderr --------------------------------
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
=========================== short test summary info ============================
ERROR python/torch_tests/test_bitmask.py - RuntimeError: torch.compile is not supported on Python 3.14+
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 deselected, 1 error in 2.46s ========================</pre>

---

Error logs: `x86_64-darwin`

python314Packages.llguidance
<pre>platform darwin -- Python 3.14.2, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-11573-3239804999/source
configfile: pyproject.toml
plugins: hypothesis-6.145.1
collected 18 items / 1 error / 2 deselected / 16 selected

==================================== ERRORS ====================================
_____________ ERROR collecting python/torch_tests/test_bitmask.py ______________
python/torch_tests/test_bitmask.py:12: in &lt;module&gt;
    import llguidance.torch
/nix/store/xgsjxdqqdyddl5lnmzmsy6scpnh6icx9-python3.14-llguidance-1.5.0/lib/python3.14/site-packages/llguidance/torch.py:19: in &lt;module&gt;
    @torch.compile(dynamic=True)  # faster than dynamic=False and jit.script
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nhihmmr0ckn4s6maxjwsf8lbxi50rl4p-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/__init__.py:2590: in compile
    raise RuntimeError(&quot;torch.compile is not supported on Python 3.14+&quot;)
E   RuntimeError: torch.compile is not supported on Python 3.14+
=========================== short test summary info ============================
ERROR python/torch_tests/test_bitmask.py - RuntimeError: torch.compile is not supported on Python 3.14+
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 deselected, 1 error in 1.31s ========================</pre>

---

Error logs: `aarch64-darwin`

python314Packages.llguidance
<pre>platform darwin -- Python 3.14.2, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-73676-950514648/source
configfile: pyproject.toml
plugins: hypothesis-6.145.1
collected 18 items / 1 error / 2 deselected / 16 selected

==================================== ERRORS ====================================
_____________ ERROR collecting python/torch_tests/test_bitmask.py ______________
python/torch_tests/test_bitmask.py:12: in &lt;module&gt;
    import llguidance.torch
/nix/store/9za5kqvwxx1mq50driiha3ff98jwf6h4-python3.14-llguidance-1.5.0/lib/python3.14/site-packages/llguidance/torch.py:19: in &lt;module&gt;
    @torch.compile(dynamic=True)  # faster than dynamic=False and jit.script
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/7qx8fbzbm89cbp1zf64fx1lnlg69nkay-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/__init__.py:2590: in compile
    raise RuntimeError(&quot;torch.compile is not supported on Python 3.14+&quot;)
E   RuntimeError: torch.compile is not supported on Python 3.14+
=========================== short test summary info ============================
ERROR python/torch_tests/test_bitmask.py - RuntimeError: torch.compile is not supported on Python 3.14+
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 deselected, 1 error in 0.96s ========================</pre>
