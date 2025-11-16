From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fromager: 0.68.1 -> 0.71.0
Date: Sun, 16 Nov 2025 23:00:09 +0000
Message-ID: <460289.c3539450189@nixpkgs.nixlore.dev>
In-Reply-To: <460289@nixpkgs.nixlore.dev>
References: <460289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460289#issuecomment-3539450189
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460289`
Commit: `ea48300579fa1990abae419e20187b60f1c43cf8`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fromager
- fromager.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- fromager
- fromager.dist

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- fromager
- fromager.dist

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- fromager
- fromager.dist

---

Error logs: `aarch64-linux`

fromager
<pre>        # Different, but equivalent markers should raise KeyError
&gt;       with pytest.raises(KeyError):
             ^^^^^^^^^^^^^^^^^^^^^^^
E       Failed: DID NOT RAISE &lt;class &#x27;KeyError&#x27;&gt;

tests/test_constraints.py:60: Failed
------------------------------ Captured log call -------------------------------
DEBUG    fromager.constraints:constraints.py:38 adding constraint foo&lt;=1.1
DEBUG    fromager.constraints:constraints.py:38 adding constraint flit_core==2.0rc3
DEBUG    fromager.requirements_file:requirements_file.py:77 bar: bar==1.0; python_version &gt;= &quot;3.11&quot; and platform_machine == &quot;x86_64&quot; -- marker evaluates false with extras=None and default_env={&#x27;implementation_name&#x27;: &#x27;cpython&#x27;, &#x27;implementation_version&#x27;: &#x27;3.13.9&#x27;, &#x27;os_name&#x27;: &#x27;posix&#x27;, &#x27;platform_machine&#x27;: &#x27;aarch64&#x27;, &#x27;platform_release&#x27;: &#x27;6.12.58&#x27;, &#x27;platform_system&#x27;: &#x27;Linux&#x27;, &#x27;platform_version&#x27;: &#x27;#1-NixOS SMP Thu Nov 13 20:34:41 UTC 2025&#x27;, &#x27;python_full_version&#x27;: &#x27;3.13.9&#x27;, &#x27;platform_python_implementation&#x27;: &#x27;CPython&#x27;, &#x27;python_version&#x27;: &#x27;3.13&#x27;, &#x27;sys_platform&#x27;: &#x27;linux&#x27;}
DEBUG    fromager.constraints:constraints.py:30 Constraint bar==1.0; python_version &gt;= &quot;3.11&quot; and platform_machine == &quot;x86_64&quot; does not match environment
DEBUG    fromager.requirements_file:requirements_file.py:77 bar: bar==1.1; platform_machine == &quot;x86_64&quot; and python_version &gt;= &quot;3.11&quot; -- marker evaluates false with extras=None and default_env={&#x27;implementation_name&#x27;: &#x27;cpython&#x27;, &#x27;implementation_version&#x27;: &#x27;3.13.9&#x27;, &#x27;os_name&#x27;: &#x27;posix&#x27;, &#x27;platform_machine&#x27;: &#x27;aarch64&#x27;, &#x27;platform_release&#x27;: &#x27;6.12.58&#x27;, &#x27;platform_system&#x27;: &#x27;Linux&#x27;, &#x27;platform_version&#x27;: &#x27;#1-NixOS SMP Thu Nov 13 20:34:41 UTC 2025&#x27;, &#x27;python_full_version&#x27;: &#x27;3.13.9&#x27;, &#x27;platform_python_implementation&#x27;: &#x27;CPython&#x27;, &#x27;python_version&#x27;: &#x27;3.13&#x27;, &#x27;sys_platform&#x27;: &#x27;linux&#x27;}
DEBUG    fromager.constraints:constraints.py:30 Constraint bar==1.1; platform_machine == &quot;x86_64&quot; and python_version &gt;= &quot;3.11&quot; does not match environment
DEBUG    fromager.requirements_file:requirements_file.py:77 bar: bar==1.0; python_version &gt;= &quot;3.11&quot; and platform_machine == &quot;arm64&quot; -- marker evaluates false with extras=None and default_env={&#x27;implementation_name&#x27;: &#x27;cpython&#x27;, &#x27;implementation_version&#x27;: &#x27;3.13.9&#x27;, &#x27;os_name&#x27;: &#x27;posix&#x27;, &#x27;platform_machine&#x27;: &#x27;aarch64&#x27;, &#x27;platform_release&#x27;: &#x27;6.12.58&#x27;, &#x27;platform_system&#x27;: &#x27;Linux&#x27;, &#x27;platform_version&#x27;: &#x27;#1-NixOS SMP Thu Nov 13 20:34:41 UTC 2025&#x27;, &#x27;python_full_version&#x27;: &#x27;3.13.9&#x27;, &#x27;platform_python_implementation&#x27;: &#x27;CPython&#x27;, &#x27;python_version&#x27;: &#x27;3.13&#x27;, &#x27;sys_platform&#x27;: &#x27;linux&#x27;}
DEBUG    fromager.constraints:constraints.py:30 Constraint bar==1.0; python_version &gt;= &quot;3.11&quot; and platform_machine == &quot;arm64&quot; does not match environment
DEBUG    fromager.requirements_file:requirements_file.py:77 bar: bar==1.1; platform_machine == &quot;arm64&quot; and python_version &gt;= &quot;3.11&quot; -- marker evaluates false with extras=None and default_env={&#x27;implementation_name&#x27;: &#x27;cpython&#x27;, &#x27;implementation_version&#x27;: &#x27;3.13.9&#x27;, &#x27;os_name&#x27;: &#x27;posix&#x27;, &#x27;platform_machine&#x27;: &#x27;aarch64&#x27;, &#x27;platform_release&#x27;: &#x27;6.12.58&#x27;, &#x27;platform_system&#x27;: &#x27;Linux&#x27;, &#x27;platform_version&#x27;: &#x27;#1-NixOS SMP Thu Nov 13 20:34:41 UTC 2025&#x27;, &#x27;python_full_version&#x27;: &#x27;3.13.9&#x27;, &#x27;platform_python_implementation&#x27;: &#x27;CPython&#x27;, &#x27;python_version&#x27;: &#x27;3.13&#x27;, &#x27;sys_platform&#x27;: &#x27;linux&#x27;}
DEBUG    fromager.constraints:constraints.py:30 Constraint bar==1.1; platform_machine == &quot;arm64&quot; and python_version &gt;= &quot;3.11&quot; does not match environment
=========================== short test summary info ============================
FAILED tests/test_constraints.py::test_add_constraint_conflict - Failed: DID NOT RAISE &lt;class &#x27;KeyError&#x27;&gt;
============ 1 failed, 288 passed, 1 skipped, 4 deselected in 3.76s ============</pre>
