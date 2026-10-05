From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 05 Oct 2026 11:28:43 +0000
Message-ID: <569784.c5993527225@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-5993527225
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569784`
Commit: `81ac7cd24fac9495dacd5838a6934a3bc5cdeb79`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- headroom
- python314Packages.headroom-ai
- python313Packages.headroom-ai

---

Error logs: `x86_64-linux`

headroom
<pre>E   FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/headroom/dashboard/templates/dashboard.html&#x27;
______ ERROR collecting tests/test_integrations/test_litellm_callback.py _______
tests/test_integrations/test_litellm_callback.py:29: in &lt;module&gt;
    HeadroomCallback = _import_callback()
                       ^^^^^^^^^^^^^^^^^^
tests/test_integrations/test_litellm_callback.py:25: in _import_callback
    spec.loader.exec_module(mod)  # type: ignore[union-attr]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
&lt;frozen importlib._bootstrap_external&gt;:755: in exec_module
    ???
&lt;frozen importlib._bootstrap_external&gt;:892: in get_code
    ???
&lt;frozen importlib._bootstrap_external&gt;:950: in get_data
    ???
E   FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/headroom/integrations/litellm_callback.py&#x27;
=========================== short test summary info ============================
ERROR tests/test_dashboard_accessibility.py - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/head...
ERROR tests/test_integrations/test_litellm_callback.py - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/head...
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
================= 5 skipped, 44 deselected, 2 errors in 49.72s =================</pre>

python314Packages.headroom-ai
<pre>E   FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/headroom/dashboard/templates/dashboard.html&#x27;
______ ERROR collecting tests/test_integrations/test_litellm_callback.py _______
tests/test_integrations/test_litellm_callback.py:29: in &lt;module&gt;
    HeadroomCallback = _import_callback()
                       ^^^^^^^^^^^^^^^^^^
tests/test_integrations/test_litellm_callback.py:25: in _import_callback
    spec.loader.exec_module(mod)  # type: ignore[union-attr]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
&lt;frozen importlib._bootstrap_external&gt;:755: in exec_module
    ???
&lt;frozen importlib._bootstrap_external&gt;:892: in get_code
    ???
&lt;frozen importlib._bootstrap_external&gt;:950: in get_data
    ???
E   FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/headroom/integrations/litellm_callback.py&#x27;
=========================== short test summary info ============================
ERROR tests/test_dashboard_accessibility.py - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/head...
ERROR tests/test_integrations/test_litellm_callback.py - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/head...
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
================= 5 skipped, 44 deselected, 2 errors in 51.21s =================</pre>

python313Packages.headroom-ai
<pre>E   FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/headroom/dashboard/templates/dashboard.html&#x27;
______ ERROR collecting tests/test_integrations/test_litellm_callback.py _______
tests/test_integrations/test_litellm_callback.py:29: in &lt;module&gt;
    HeadroomCallback = _import_callback()
                       ^^^^^^^^^^^^^^^^^^
tests/test_integrations/test_litellm_callback.py:25: in _import_callback
    spec.loader.exec_module(mod)  # type: ignore[union-attr]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
&lt;frozen importlib._bootstrap_external&gt;:1019: in exec_module
    ???
&lt;frozen importlib._bootstrap_external&gt;:1156: in get_code
    ???
&lt;frozen importlib._bootstrap_external&gt;:1214: in get_data
    ???
E   FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/headroom/integrations/litellm_callback.py&#x27;
=========================== short test summary info ============================
ERROR tests/test_dashboard_accessibility.py - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/head...
ERROR tests/test_integrations/test_litellm_callback.py - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/head...
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
================= 5 skipped, 44 deselected, 2 errors in 53.26s =================</pre>
