From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.construct-typing: 0.7.0 -> 0.8.1
Date: Sun, 16 Aug 2026 16:26:42 +0000
Message-ID: <544775.c5308441149@nixpkgs.nixlore.dev>
In-Reply-To: <544775@nixpkgs.nixlore.dev>
References: <544775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544775#issuecomment-5308441149
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544775`
Commit: `498f070ce9ccf955cf5907fe3da87c2bf07a7d52`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.eq3btsmart
- python314Packages.eq3btsmart
- tests.home-assistant-components.eq3btsmart

  :white_check_mark: 2 packages built:

- python313Packages.construct-typing
- python314Packages.construct-typing

---

python313Packages.eq3btsmart
<pre>  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/mwzhsc9rbrm6sz3as98r7sjl98wwhbrb-python3.13-eq3btsmart-2.4.2/lib/python3.13/site-packages/eq3btsmart/__init__.py&quot;, line 14, in &lt;module&gt;
    from eq3btsmart.models import *
  File &quot;/nix/store/mwzhsc9rbrm6sz3as98r7sjl98wwhbrb-python3.13-eq3btsmart-2.4.2/lib/python3.13/site-packages/eq3btsmart/models.py&quot;, line 10, in &lt;module&gt;
    from eq3btsmart._structures import (
    ...&lt;5 lines&gt;...
    )
  File &quot;/nix/store/mwzhsc9rbrm6sz3as98r7sjl98wwhbrb-python3.13-eq3btsmart-2.4.2/lib/python3.13/site-packages/eq3btsmart/_structures.py&quot;, line 50, in &lt;module&gt;
    class _DeviceDataStruct(_Eq3Struct):
    ...&lt;7 lines&gt;...
        unknown_3: int = csfield(Int8ub)
  File &quot;/nix/store/mwzhsc9rbrm6sz3as98r7sjl98wwhbrb-python3.13-eq3btsmart-2.4.2/lib/python3.13/site-packages/eq3btsmart/_structures.py&quot;, line 53, in _DeviceDataStruct
    cmd: int = csfield(Const(_Eq3Command.ID_RETURN, Int8ub))
               ~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hzxb0aw0cls3wmzgxdz5zimvgnpk3xnv-python3.13-construct-typing-0.8.1/lib/python3.13/site-packages/construct_typed/dataclass_struct.py&quot;, line 58, in csfield
    raise DataclassFieldError(
        &quot;Fields that can build from None, should be used with ``csfield_noinit()``, ``csfield_default()`` or ``csfield_const()``.&quot;
    )
construct_typed.dataclass_struct.DataclassFieldError: Fields that can build from None, should be used with ``csfield_noinit()``, ``csfield_default()`` or ``csfield_const()``.</pre>

python314Packages.eq3btsmart
<pre>  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/cdyiqicbr2ak9s1q5hqz153dl783plfm-python3.14-eq3btsmart-2.4.2/lib/python3.14/site-packages/eq3btsmart/__init__.py&quot;, line 14, in &lt;module&gt;
    from eq3btsmart.models import *
  File &quot;/nix/store/cdyiqicbr2ak9s1q5hqz153dl783plfm-python3.14-eq3btsmart-2.4.2/lib/python3.14/site-packages/eq3btsmart/models.py&quot;, line 10, in &lt;module&gt;
    from eq3btsmart._structures import (
    ...&lt;5 lines&gt;...
    )
  File &quot;/nix/store/cdyiqicbr2ak9s1q5hqz153dl783plfm-python3.14-eq3btsmart-2.4.2/lib/python3.14/site-packages/eq3btsmart/_structures.py&quot;, line 50, in &lt;module&gt;
    class _DeviceDataStruct(_Eq3Struct):
    ...&lt;7 lines&gt;...
        unknown_3: int = csfield(Int8ub)
  File &quot;/nix/store/cdyiqicbr2ak9s1q5hqz153dl783plfm-python3.14-eq3btsmart-2.4.2/lib/python3.14/site-packages/eq3btsmart/_structures.py&quot;, line 53, in _DeviceDataStruct
    cmd: int = csfield(Const(_Eq3Command.ID_RETURN, Int8ub))
               ~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/34fl4q1zdxy0rsykp96gmmpxzsgiiiha-python3.14-construct-typing-0.8.1/lib/python3.14/site-packages/construct_typed/dataclass_struct.py&quot;, line 58, in csfield
    raise DataclassFieldError(
        &quot;Fields that can build from None, should be used with ``csfield_noinit()``, ``csfield_default()`` or ``csfield_const()``.&quot;
    )
construct_typed.dataclass_struct.DataclassFieldError: Fields that can build from None, should be used with ``csfield_noinit()``, ``csfield_default()`` or ``csfield_const()``.</pre>
