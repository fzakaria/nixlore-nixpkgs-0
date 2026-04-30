From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyscale: init at 0.3.2
Date: Thu, 30 Apr 2026 19:32:31 +0000
Message-ID: <514647.c4355586968@nixpkgs.nixlore.dev>
In-Reply-To: <514647@nixpkgs.nixlore.dev>
References: <514647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514647#issuecomment-4355586968
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514647`
Commit: [`b6957ac0d8633ac461821e8cdd3605995e0897fc`](https://github.com/NixOS/nixpkgs/commit/b6957ac0d8633ac461821e8cdd3605995e0897fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6957ac0d8633ac461821e8cdd3605995e0897fc..pull/514647/head))
Merge: [`911fdc188770858c112316155c9d640a5e7f3382`](https://github.com/NixOS/nixpkgs/commit/911fdc188770858c112316155c9d640a5e7f3382)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/25185005781

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.cyscale
- python313Packages.cyscale.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist

---

Error logs: `x86_64-linux`

python313Packages.cyscale
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/test_type_registry.py:21: in &lt;module&gt;
    from scalecodec.types import Extrinsic
scalecodec/__init__.py:2: in &lt;module&gt;
    from .types import *
E   ModuleNotFoundError: No module named &#x27;scalecodec.types&#x27;
=========================== short test summary info ============================
ERROR test/test_extrinsic_payload.py
ERROR test/test_legacy_events.py
ERROR test/test_metadata.py
ERROR test/test_runtime_call.py
ERROR test/test_runtime_configuration.py
ERROR test/test_scale_info.py
ERROR test/test_scale_types.py
ERROR test/test_scalebytes.py
ERROR test/test_ss58.py
ERROR test/test_type_encoding.py
ERROR test/test_type_registry.py
!!!!!!!!!!!!!!!!!!! Interrupted: 11 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 11 errors in 0.27s ==============================</pre>

python314Packages.cyscale
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/test_type_registry.py:21: in &lt;module&gt;
    from scalecodec.types import Extrinsic
scalecodec/__init__.py:2: in &lt;module&gt;
    from .types import *
E   ModuleNotFoundError: No module named &#x27;scalecodec.types&#x27;
=========================== short test summary info ============================
ERROR test/test_extrinsic_payload.py
ERROR test/test_legacy_events.py
ERROR test/test_metadata.py
ERROR test/test_runtime_call.py
ERROR test/test_runtime_configuration.py
ERROR test/test_scale_info.py
ERROR test/test_scale_types.py
ERROR test/test_scalebytes.py
ERROR test/test_ss58.py
ERROR test/test_type_encoding.py
ERROR test/test_type_registry.py
!!!!!!!!!!!!!!!!!!! Interrupted: 11 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 11 errors in 0.33s ==============================</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.cyscale
- python313Packages.cyscale.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist

---

Error logs: `aarch64-linux`

python313Packages.cyscale
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/test_type_registry.py:21: in &lt;module&gt;
    from scalecodec.types import Extrinsic
scalecodec/__init__.py:2: in &lt;module&gt;
    from .types import *
E   ModuleNotFoundError: No module named &#x27;scalecodec.types&#x27;
=========================== short test summary info ============================
ERROR test/test_extrinsic_payload.py
ERROR test/test_legacy_events.py
ERROR test/test_metadata.py
ERROR test/test_runtime_call.py
ERROR test/test_runtime_configuration.py
ERROR test/test_scale_info.py
ERROR test/test_scale_types.py
ERROR test/test_scalebytes.py
ERROR test/test_ss58.py
ERROR test/test_type_encoding.py
ERROR test/test_type_registry.py
!!!!!!!!!!!!!!!!!!! Interrupted: 11 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 11 errors in 0.26s ==============================</pre>

python314Packages.cyscale
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/test_type_registry.py:21: in &lt;module&gt;
    from scalecodec.types import Extrinsic
scalecodec/__init__.py:2: in &lt;module&gt;
    from .types import *
E   ModuleNotFoundError: No module named &#x27;scalecodec.types&#x27;
=========================== short test summary info ============================
ERROR test/test_extrinsic_payload.py
ERROR test/test_legacy_events.py
ERROR test/test_metadata.py
ERROR test/test_runtime_call.py
ERROR test/test_runtime_configuration.py
ERROR test/test_scale_info.py
ERROR test/test_scale_types.py
ERROR test/test_scalebytes.py
ERROR test/test_ss58.py
ERROR test/test_type_encoding.py
ERROR test/test_type_registry.py
!!!!!!!!!!!!!!!!!!! Interrupted: 11 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 11 errors in 0.29s ==============================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.cyscale
- python313Packages.cyscale.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist

---

Error logs: `x86_64-darwin`

python313Packages.cyscale
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/test_type_registry.py:21: in &lt;module&gt;
    from scalecodec.types import Extrinsic
scalecodec/__init__.py:2: in &lt;module&gt;
    from .types import *
E   ModuleNotFoundError: No module named &#x27;scalecodec.types&#x27;
=========================== short test summary info ============================
ERROR test/test_extrinsic_payload.py
ERROR test/test_legacy_events.py
ERROR test/test_metadata.py
ERROR test/test_runtime_call.py
ERROR test/test_runtime_configuration.py
ERROR test/test_scale_info.py
ERROR test/test_scale_types.py
ERROR test/test_scalebytes.py
ERROR test/test_ss58.py
ERROR test/test_type_encoding.py
ERROR test/test_type_registry.py
!!!!!!!!!!!!!!!!!!! Interrupted: 11 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 11 errors in 0.79s ==============================</pre>

python314Packages.cyscale
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/test_type_registry.py:21: in &lt;module&gt;
    from scalecodec.types import Extrinsic
scalecodec/__init__.py:2: in &lt;module&gt;
    from .types import *
E   ModuleNotFoundError: No module named &#x27;scalecodec.types&#x27;
=========================== short test summary info ============================
ERROR test/test_extrinsic_payload.py
ERROR test/test_legacy_events.py
ERROR test/test_metadata.py
ERROR test/test_runtime_call.py
ERROR test/test_runtime_configuration.py
ERROR test/test_scale_info.py
ERROR test/test_scale_types.py
ERROR test/test_scalebytes.py
ERROR test/test_ss58.py
ERROR test/test_type_encoding.py
ERROR test/test_type_registry.py
!!!!!!!!!!!!!!!!!!! Interrupted: 11 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 11 errors in 0.80s ==============================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.cyscale
- python313Packages.cyscale.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist

---

Error logs: `aarch64-darwin`

python313Packages.cyscale
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/test_type_registry.py:21: in &lt;module&gt;
    from scalecodec.types import Extrinsic
scalecodec/__init__.py:2: in &lt;module&gt;
    from .types import *
E   ModuleNotFoundError: No module named &#x27;scalecodec.types&#x27;
=========================== short test summary info ============================
ERROR test/test_extrinsic_payload.py
ERROR test/test_legacy_events.py
ERROR test/test_metadata.py
ERROR test/test_runtime_call.py
ERROR test/test_runtime_configuration.py
ERROR test/test_scale_info.py
ERROR test/test_scale_types.py
ERROR test/test_scalebytes.py
ERROR test/test_ss58.py
ERROR test/test_type_encoding.py
ERROR test/test_type_registry.py
!!!!!!!!!!!!!!!!!!! Interrupted: 11 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 11 errors in 0.26s ==============================</pre>

python314Packages.cyscale
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/test_type_registry.py:21: in &lt;module&gt;
    from scalecodec.types import Extrinsic
scalecodec/__init__.py:2: in &lt;module&gt;
    from .types import *
E   ModuleNotFoundError: No module named &#x27;scalecodec.types&#x27;
=========================== short test summary info ============================
ERROR test/test_extrinsic_payload.py
ERROR test/test_legacy_events.py
ERROR test/test_metadata.py
ERROR test/test_runtime_call.py
ERROR test/test_runtime_configuration.py
ERROR test/test_scale_info.py
ERROR test/test_scale_types.py
ERROR test/test_scalebytes.py
ERROR test/test_ss58.py
ERROR test/test_type_encoding.py
ERROR test/test_type_registry.py
!!!!!!!!!!!!!!!!!!! Interrupted: 11 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 11 errors in 0.34s ==============================</pre>
