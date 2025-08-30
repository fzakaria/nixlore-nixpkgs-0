From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-go-template: init
Date: Sat, 30 Aug 2025 01:21:58 +0000
Message-ID: <436157.c3238827772@nixpkgs.nixlore.dev>
In-Reply-To: <436157@nixpkgs.nixlore.dev>
References: <436157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436157#issuecomment-3238827772
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436157`
Commit: [`4887333133bd15a4b9fc3b4f05ea8f86ba07ed60`](https://github.com/NixOS/nixpkgs/commit/4887333133bd15a4b9fc3b4f05ea8f86ba07ed60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4887333133bd15a4b9fc3b4f05ea8f86ba07ed60..pull/436157/head))
Merge: [`8dbdbfe90893e1685d2c82504ea086ae93dabc2d`](https://github.com/NixOS/nixpkgs/commit/8dbdbfe90893e1685d2c82504ea086ae93dabc2d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17337447606

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.tree-sitter-grammars.tree-sitter-go-template
- python312Packages.tree-sitter-grammars.tree-sitter-go-template.dist
- python313Packages.tree-sitter-grammars.tree-sitter-go-template
- python313Packages.tree-sitter-grammars.tree-sitter-go-template.dist

  :white_check_mark: 2 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-go-template

---

Error logs: `x86_64-linux`

python312Packages.tree-sitter-grammars.tree-sitter-go-template
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tree_sitter_go_template
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/4ack3s8scp6i77r6k8s7jgc19prdypab-python3.12-python-tree-sitter-go-template-0.25.6/lib/python3.12/site-packages/tree_sitter_go_template/__init__.py&quot;, line 16, in &lt;module&gt;
    from ._binding import language
ImportError: /nix/store/4ack3s8scp6i77r6k8s7jgc19prdypab-python3.12-python-tree-sitter-go-template-0.25.6/lib/python3.12/site-packages/tree_sitter_go_template/_binding.cpython-312-x86_64-linux-gnu.so: undefined symbol: tree_sitter_go_template</pre>

python313Packages.tree-sitter-grammars.tree-sitter-go-template
<pre>Check whether the following modules can be imported: tree_sitter_go_template
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/6mad4xbdfgnrrr2b8biwfmjcknsq5flw-python3.13-python-tree-sitter-go-template-0.25.6/lib/python3.13/site-packages/tree_sitter_go_template/__init__.py&quot;, line 16, in &lt;module&gt;
    from ._binding import language
ImportError: /nix/store/6mad4xbdfgnrrr2b8biwfmjcknsq5flw-python3.13-python-tree-sitter-go-template-0.25.6/lib/python3.13/site-packages/tree_sitter_go_template/_binding.cpython-313-x86_64-linux-gnu.so: undefined symbol: tree_sitter_go_template</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.tree-sitter-grammars.tree-sitter-go-template
- python312Packages.tree-sitter-grammars.tree-sitter-go-template.dist
- python313Packages.tree-sitter-grammars.tree-sitter-go-template
- python313Packages.tree-sitter-grammars.tree-sitter-go-template.dist

  :white_check_mark: 2 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-go-template

---

Error logs: `aarch64-linux`

python312Packages.tree-sitter-grammars.tree-sitter-go-template
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tree_sitter_go_template
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/vm5l3cmfnf85s7sfkamspn6sigi93spj-python3.12-python-tree-sitter-go-template-0.25.6/lib/python3.12/site-packages/tree_sitter_go_template/__init__.py&quot;, line 16, in &lt;module&gt;
    from ._binding import language
ImportError: /nix/store/vm5l3cmfnf85s7sfkamspn6sigi93spj-python3.12-python-tree-sitter-go-template-0.25.6/lib/python3.12/site-packages/tree_sitter_go_template/_binding.cpython-312-aarch64-linux-gnu.so: undefined symbol: tree_sitter_go_template</pre>

python313Packages.tree-sitter-grammars.tree-sitter-go-template
<pre>Check whether the following modules can be imported: tree_sitter_go_template
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/sihvd9rmpzy214b7ih1ggr28kwj5c5mn-python3.13-python-tree-sitter-go-template-0.25.6/lib/python3.13/site-packages/tree_sitter_go_template/__init__.py&quot;, line 16, in &lt;module&gt;
    from ._binding import language
ImportError: /nix/store/sihvd9rmpzy214b7ih1ggr28kwj5c5mn-python3.13-python-tree-sitter-go-template-0.25.6/lib/python3.13/site-packages/tree_sitter_go_template/_binding.cpython-313-aarch64-linux-gnu.so: undefined symbol: tree_sitter_go_template</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.tree-sitter-grammars.tree-sitter-go-template
- python312Packages.tree-sitter-grammars.tree-sitter-go-template.dist
- python313Packages.tree-sitter-grammars.tree-sitter-go-template
- python313Packages.tree-sitter-grammars.tree-sitter-go-template.dist

  :white_check_mark: 2 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-go-template

---

Error logs: `x86_64-darwin`

python312Packages.tree-sitter-grammars.tree-sitter-go-template
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tree_sitter_go_template
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/xb3siyaqnb0icxdjrh6frh9r8xa0wr7g-python3-3.12.11/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/spkafv68xfzcn10zbccnkm7lkq17fzan-python3.12-python-tree-sitter-go-template-0.25.6/lib/python3.12/site-packages/tree_sitter_go_template/__init__.py&quot;, line 16, in &lt;module&gt;
    from ._binding import language
ImportError: dlopen(/nix/store/spkafv68xfzcn10zbccnkm7lkq17fzan-python3.12-python-tree-sitter-go-template-0.25.6/lib/python3.12/site-packages/tree_sitter_go_template/_binding.cpython-312-darwin.so, 0x0002): symbol not found in flat namespace &#x27;_tree_sitter_go_template&#x27;</pre>

python313Packages.tree-sitter-grammars.tree-sitter-go-template
<pre>Check whether the following modules can be imported: tree_sitter_go_template
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/1kjbjpsv8gj1q5dbdyg80rp0xajv9hl9-python3.13-python-tree-sitter-go-template-0.25.6/lib/python3.13/site-packages/tree_sitter_go_template/__init__.py&quot;, line 16, in &lt;module&gt;
    from ._binding import language
ImportError: dlopen(/nix/store/1kjbjpsv8gj1q5dbdyg80rp0xajv9hl9-python3.13-python-tree-sitter-go-template-0.25.6/lib/python3.13/site-packages/tree_sitter_go_template/_binding.cpython-313-darwin.so, 0x0002): symbol not found in flat namespace &#x27;_tree_sitter_go_template&#x27;</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.tree-sitter-grammars.tree-sitter-go-template
- python312Packages.tree-sitter-grammars.tree-sitter-go-template.dist
- python313Packages.tree-sitter-grammars.tree-sitter-go-template
- python313Packages.tree-sitter-grammars.tree-sitter-go-template.dist

  :white_check_mark: 2 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-go-template

---

Error logs: `aarch64-darwin`

python312Packages.tree-sitter-grammars.tree-sitter-go-template
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tree_sitter_go_template
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/20hxvskgrfgm7i7nh6vdamk5kbrgb5vz-python3.12-python-tree-sitter-go-template-0.25.6/lib/python3.12/site-packages/tree_sitter_go_template/__init__.py&quot;, line 16, in &lt;module&gt;
    from ._binding import language
ImportError: dlopen(/nix/store/20hxvskgrfgm7i7nh6vdamk5kbrgb5vz-python3.12-python-tree-sitter-go-template-0.25.6/lib/python3.12/site-packages/tree_sitter_go_template/_binding.cpython-312-darwin.so, 0x0002): symbol not found in flat namespace &#x27;_tree_sitter_go_template&#x27;</pre>

python313Packages.tree-sitter-grammars.tree-sitter-go-template
<pre>Check whether the following modules can be imported: tree_sitter_go_template
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/2r5h85lnh5ya3dvni6c5cnyx7yrnr411-python3.13-python-tree-sitter-go-template-0.25.6/lib/python3.13/site-packages/tree_sitter_go_template/__init__.py&quot;, line 16, in &lt;module&gt;
    from ._binding import language
ImportError: dlopen(/nix/store/2r5h85lnh5ya3dvni6c5cnyx7yrnr411-python3.13-python-tree-sitter-go-template-0.25.6/lib/python3.13/site-packages/tree_sitter_go_template/_binding.cpython-313-darwin.so, 0x0002): symbol not found in flat namespace &#x27;_tree_sitter_go_template&#x27;</pre>
