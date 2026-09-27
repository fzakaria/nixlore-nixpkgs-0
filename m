From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] fromager: temporarily serialize tests
Date: Sun, 27 Sep 2026 22:03:18 +0000
Message-ID: <567668.c5860236939@nixpkgs.nixlore.dev>
In-Reply-To: <567668@nixpkgs.nixlore.dev>
References: <567668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567668#issuecomment-5860236939
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567668`
Commit: `1b4a71cff9edfb660f8c299a2f649e84e6690e9e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fromager

---
### `aarch64-linux`

  :x: 1 package failed to build:

- fromager

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- fromager

---

fromager
<pre>Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fromager
Running phase: pytestCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestCheckPhase&quot;}
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/test_wheels.py -k not\ \(test_get_build_backend_dependencies\)\ and\ not\ \(test_get_build_sdist_dependencies\) --numprocesses=0
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --numprocesses=0
  inifile: /build/source/pyproject.toml
  rootdir: /build/source
</pre>

---

fromager
<pre>Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fromager
Running phase: pytestCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestCheckPhase&quot;}
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/test_wheels.py -k not\ \(test_get_build_backend_dependencies\)\ and\ not\ \(test_get_build_sdist_dependencies\)\ and\ not\ \(test_add_constraint_conflict\) --numprocesses=0
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --numprocesses=0
  inifile: /build/source/pyproject.toml
  rootdir: /build/source
</pre>

---

fromager
<pre>Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fromager
Running phase: pytestCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestCheckPhase&quot;}
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/test_wheels.py -k not\ \(test_get_build_backend_dependencies\)\ and\ not\ \(test_get_build_sdist_dependencies\) --numprocesses=0
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --numprocesses=0
  inifile: /nix/var/nix/builds/nix-66965-1366733123/source/pyproject.toml
  rootdir: /nix/var/nix/builds/nix-66965-1366733123/source
</pre>
