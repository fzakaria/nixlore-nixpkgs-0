From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.cudnn-frontend: 1.16.0 -> 1.24.0
Date: Mon, 01 Jun 2026 13:40:46 +0000
Message-ID: <526689.c4593126937@nixpkgs.nixlore.dev>
In-Reply-To: <526689@nixpkgs.nixlore.dev>
References: <526689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526689#issuecomment-4593126937
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526689 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.nvidia-cudnn-frontend.gpuCheck`
Commit: `61174a9fd404279abfc5b086434618c0b93a4071`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python3Packages.nvidia-cudnn-frontend.gpuCheck

---

python3Packages.nvidia-cudnn-frontend.gpuCheck
<pre>    hook._maybe_apply_history(hookimpl)
/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py:580: in _maybe_apply_history
    res = self._hookexec(self.name, [method], kwargs, False)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py:120: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/python/conftest.py:61: in pytest_configure
    assert torch.cuda.is_available()
E   AssertionError: assert False
E    +  where False = &lt;function is_available at 0x7fff12fb0ea0&gt;()
E    +    where &lt;function is_available at 0x7fff12fb0ea0&gt; = &lt;module &#x27;torch.cuda&#x27; from &#x27;/nix/store/291svvk6bn3mfw0k57lp8d2plhdb1k46-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py&#x27;&gt;.is_available
E    +      where &lt;module &#x27;torch.cuda&#x27; from &#x27;/nix/store/291svvk6bn3mfw0k57lp8d2plhdb1k46-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py&#x27;&gt; = torch.cuda
=========================== short test summary info ============================
ERROR test/python - AssertionError: assert False
 +  where False = &lt;function is_available at 0x7fff12fb0ea0&gt;()
 +    where &lt;function is_available at 0x7fff12fb0ea0&gt; = &lt;module &#x27;torch.cuda&#x27; from &#x27;/nix/store/291svvk6bn3mfw0k57lp8d2plhdb1k46-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py&#x27;&gt;.is_available
 +      where &lt;module &#x27;torch.cuda&#x27; from &#x27;/nix/store/291svvk6bn3mfw0k57lp8d2plhdb1k46-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py&#x27;&gt; = torch.cuda
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.37s ===============================</pre>
