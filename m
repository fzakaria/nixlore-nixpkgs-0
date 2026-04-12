From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.md-toc: add atheris
Date: Sun, 12 Apr 2026 23:18:16 +0000
Message-ID: <509412.c4232958688@nixpkgs.nixlore.dev>
In-Reply-To: <509412@nixpkgs.nixlore.dev>
References: <509412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509412#issuecomment-4232958688
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509412`
Commit: `d383aa090ec8c0c38810d9afdb3317c78759ce4c`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.atheris
- python314Packages.atheris.dist
- python314Packages.md-toc
- python314Packages.md-toc.dist

  :white_check_mark: 4 packages built:

- python313Packages.atheris
- python313Packages.atheris.dist
- python313Packages.md-toc
- python313Packages.md-toc.dist

---

Error logs: `x86_64-linux`

python314Packages.atheris
<pre>  File &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/7hni136yx9rfis3kl9ygzlw7xa9khby5-python3.14-atheris-3.0.0/lib/python3.14/site-packages/atheris/__init__.py&quot;, line 23, in &lt;module&gt;
    from .import_hook import instrument_imports
  File &quot;/nix/store/7hni136yx9rfis3kl9ygzlw7xa9khby5-python3.14-atheris-3.0.0/lib/python3.14/site-packages/atheris/import_hook.py&quot;, line 37, in &lt;module&gt;
    from .instrument_bytecode import patch_code
  File &quot;/nix/store/7hni136yx9rfis3kl9ygzlw7xa9khby5-python3.14-atheris-3.0.0/lib/python3.14/site-packages/atheris/instrument_bytecode.py&quot;, line 28, in &lt;module&gt;
    from .version_dependent import args_terminator_after_callable
  File &quot;/nix/store/7hni136yx9rfis3kl9ygzlw7xa9khby5-python3.14-atheris-3.0.0/lib/python3.14/site-packages/atheris/version_dependent.py&quot;, line 38, in &lt;module&gt;
    raise RuntimeError(
    ...&lt;3 lines&gt;...
    )
RuntimeError: You are fuzzing on an unsupported python version: 3.14. Only 3.6 - 3.12 are supported by atheris 2.0. Use atheris 1.0 for older python versions.</pre>
