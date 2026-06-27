From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-lxml: 2026.01.01 -> 2026.02.16, add dependency
Date: Sat, 27 Jun 2026 21:46:11 +0000
Message-ID: <507572.c4822084133@nixpkgs.nixlore.dev>
In-Reply-To: <507572@nixpkgs.nixlore.dev>
References: <507572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507572#issuecomment-4822084133
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507572`
Commit: `d81ddfc608fab5d061982a514393a7f505a2a71e`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- iocsearcher (python313Packages.iocsearcher)
- python313Packages.docx2python
- python313Packages.types-lxml
- python314Packages.docx2python
- python314Packages.iocsearcher
- python314Packages.types-lxml

  :white_check_mark: 2 packages built:

- python313Packages.pytest-revealtype-injector
- python314Packages.pytest-revealtype-injector

---

python313Packages.types-lxml
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: lxml-stubs
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_start_arg_bad_1\)\ and\ not\ \(test_stop_arg_bad_1\)\ and\ not\ \(test_index_arg_bad_1\) --revealtype-mypy-config=tests/mypy.ini
============================= test session starts ==============================
platform linux -- Python 3.13.13, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.151.10, pook-2.1.6, revealtype-injector-0.9.0, typeguard-4.4.4
collecting ...
collecting 403 items
collected 633 items / 3 deselected / 630 selected

============================ 3 deselected in 6.00s =============================
! _pytest.outcomes.Exit: (TypeCheckerError) &quot;test_errorlog.py&quot; line 410, violating &quot;reportArgumentType&quot; rule: basedpyright error with exit code 1: Argument of type &quot;Any | None&quot; cannot be assigned to parameter &quot;log_entry&quot; of type &quot;_LogEntry&quot; in function &quot;receive&quot;
  Type &quot;Any | None&quot; is not assignable to type &quot;_LogEntry&quot;
    &quot;None&quot; is not assignable to &quot;_LogEntry&quot; !</pre>

python314Packages.types-lxml
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: lxml-stubs
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_start_arg_bad_1\)\ and\ not\ \(test_stop_arg_bad_1\)\ and\ not\ \(test_index_arg_bad_1\) --revealtype-mypy-config=tests/mypy.ini
============================= test session starts ==============================
platform linux -- Python 3.14.4, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.151.10, pook-2.1.6, revealtype-injector-0.9.0, typeguard-4.4.4
collecting ...
collecting 380 items
collected 633 items / 3 deselected / 630 selected

============================ 3 deselected in 5.63s =============================
! _pytest.outcomes.Exit: (TypeCheckerError) &quot;test_errorlog.py&quot; line 410, violating &quot;reportArgumentType&quot; rule: basedpyright error with exit code 1: Argument of type &quot;Any | None&quot; cannot be assigned to parameter &quot;log_entry&quot; of type &quot;_LogEntry&quot; in function &quot;receive&quot;
  Type &quot;Any | None&quot; is not assignable to type &quot;_LogEntry&quot;
    &quot;None&quot; is not assignable to &quot;_LogEntry&quot; !</pre>
