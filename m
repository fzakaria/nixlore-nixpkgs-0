From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ihm: 2.8 -> 2.10
Date: Tue, 21 Apr 2026 04:07:43 +0000
Message-ID: <484987.c4285856291@nixpkgs.nixlore.dev>
In-Reply-To: <484987@nixpkgs.nixlore.dev>
References: <484987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484987#issuecomment-4285856291
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484987`
Commit: `50c68203df17ec070d36c0008ffecd807339662a`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.modelcif
- python313Packages.modelcif.dist
- python314Packages.modelcif
- python314Packages.modelcif.dist

  :white_check_mark: 4 packages built:

- python313Packages.ihm
- python313Packages.ihm.dist
- python314Packages.ihm
- python314Packages.ihm.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.modelcif
- python313Packages.modelcif.dist
- python314Packages.modelcif
- python314Packages.modelcif.dist

  :white_check_mark: 4 packages built:

- python313Packages.ihm
- python313Packages.ihm.dist
- python314Packages.ihm
- python314Packages.ihm.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python313Packages.modelcif
- python313Packages.modelcif.dist
- python314Packages.modelcif
- python314Packages.modelcif.dist

  :white_check_mark: 4 packages built:

- python313Packages.ihm
- python313Packages.ihm.dist
- python314Packages.ihm
- python314Packages.ihm.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.modelcif
- python313Packages.modelcif.dist
- python314Packages.modelcif
- python314Packages.modelcif.dist

  :white_check_mark: 4 packages built:

- python313Packages.ihm
- python313Packages.ihm.dist
- python314Packages.ihm
- python314Packages.ihm.dist

---

Error logs: `x86_64-linux`

python313Packages.modelcif
<pre>                   &#x27;&#x27;.join(&#x27;*&#x27; if matchseq(a, b) else &#x27; &#x27;
                           for (a, b) in zip(refseq, entseq))))
E           ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0x7ffff596bb60&gt; does not match entity canonical sequence (after mutations) for &lt;ihm.Entity(None)&gt; - you may need to adjust Alignment.db_begin,db_end (3-9), Alignment.entity_begin,entity_end (1-4), or add to Alignment.seq_dif:
E           Reference: LW-P
E           Entity:    LWPT
E           Match:     ***

/nix/store/df49hmwk3k6p9cy0hrsl00d4xfg52nmz-python3.13-ihm-2.10/lib/python3.13/site-packages/ihm/dumper.py:679: ValueError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_dumper.py::Tests::test_struct_ref - ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0...
=========== 1 failed, 120 passed, 3 deselected, 2 warnings in 0.69s ============
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.modelcif
<pre>                   &#x27;&#x27;.join(&#x27;*&#x27; if matchseq(a, b) else &#x27; &#x27;
                           for (a, b) in zip(refseq, entseq))))
E           ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0x7ffff5494980&gt; does not match entity canonical sequence (after mutations) for &lt;ihm.Entity(None)&gt; - you may need to adjust Alignment.db_begin,db_end (3-9), Alignment.entity_begin,entity_end (1-4), or add to Alignment.seq_dif:
E           Reference: LW-P
E           Entity:    LWPT
E           Match:     ***

/nix/store/dcc7wli3g2kiin8b0m4jvh5f09pzdbal-python3.14-ihm-2.10/lib/python3.14/site-packages/ihm/dumper.py:679: ValueError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_dumper.py::Tests::test_struct_ref - ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0...
=========== 1 failed, 120 passed, 3 deselected, 2 warnings in 0.71s ============
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---

Error logs: `aarch64-linux`

python313Packages.modelcif
<pre>                   &#x27;&#x27;.join(&#x27;*&#x27; if matchseq(a, b) else &#x27; &#x27;
                           for (a, b) in zip(refseq, entseq))))
E           ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0xfffff52ffb60&gt; does not match entity canonical sequence (after mutations) for &lt;ihm.Entity(None)&gt; - you may need to adjust Alignment.db_begin,db_end (3-9), Alignment.entity_begin,entity_end (1-4), or add to Alignment.seq_dif:
E           Reference: LW-P
E           Entity:    LWPT
E           Match:     ***

/nix/store/zwbj7mkwr76nfm8swly9wjb47n6sdrwr-python3.13-ihm-2.10/lib/python3.13/site-packages/ihm/dumper.py:679: ValueError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_dumper.py::Tests::test_struct_ref - ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0...
=========== 1 failed, 120 passed, 3 deselected, 2 warnings in 2.11s ============
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.modelcif
<pre>                   &#x27;&#x27;.join(&#x27;*&#x27; if matchseq(a, b) else &#x27; &#x27;
                           for (a, b) in zip(refseq, entseq))))
E           ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0xfffff4f58980&gt; does not match entity canonical sequence (after mutations) for &lt;ihm.Entity(None)&gt; - you may need to adjust Alignment.db_begin,db_end (3-9), Alignment.entity_begin,entity_end (1-4), or add to Alignment.seq_dif:
E           Reference: LW-P
E           Entity:    LWPT
E           Match:     ***

/nix/store/pydiwr934sl746l4qilwm906n90dsib5-python3.14-ihm-2.10/lib/python3.14/site-packages/ihm/dumper.py:679: ValueError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_dumper.py::Tests::test_struct_ref - ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0...
=========== 1 failed, 120 passed, 3 deselected, 2 warnings in 2.24s ============
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---

Error logs: `x86_64-darwin`

python313Packages.modelcif
<pre>                   &#x27;&#x27;.join(&#x27;*&#x27; if matchseq(a, b) else &#x27; &#x27;
                           for (a, b) in zip(refseq, entseq))))
E           ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0x11070f770&gt; does not match entity canonical sequence (after mutations) for &lt;ihm.Entity(None)&gt; - you may need to adjust Alignment.db_begin,db_end (3-9), Alignment.entity_begin,entity_end (1-4), or add to Alignment.seq_dif:
E           Reference: LW-P
E           Entity:    LWPT
E           Match:     ***

/nix/store/6054hqvb0d3ygklac8kylhkq4q9whmqr-python3.13-ihm-2.10/lib/python3.13/site-packages/ihm/dumper.py:679: ValueError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_dumper.py::Tests::test_struct_ref - ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0...
=========== 1 failed, 120 passed, 3 deselected, 2 warnings in 2.44s ============
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.modelcif
<pre>                   &#x27;&#x27;.join(&#x27;*&#x27; if matchseq(a, b) else &#x27; &#x27;
                           for (a, b) in zip(refseq, entseq))))
E           ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0x10ddec830&gt; does not match entity canonical sequence (after mutations) for &lt;ihm.Entity(None)&gt; - you may need to adjust Alignment.db_begin,db_end (3-9), Alignment.entity_begin,entity_end (1-4), or add to Alignment.seq_dif:
E           Reference: LW-P
E           Entity:    LWPT
E           Match:     ***

/nix/store/hfdk4f5s1kkm8zkrspzjlisa666x9nq2-python3.14-ihm-2.10/lib/python3.14/site-packages/ihm/dumper.py:679: ValueError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_dumper.py::Tests::test_struct_ref - ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0...
=========== 1 failed, 120 passed, 3 deselected, 2 warnings in 2.34s ============
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---

Error logs: `aarch64-darwin`

python313Packages.modelcif
<pre>                   &#x27;&#x27;.join(&#x27;*&#x27; if matchseq(a, b) else &#x27; &#x27;
                           for (a, b) in zip(refseq, entseq))))
E           ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0x102b2bb60&gt; does not match entity canonical sequence (after mutations) for &lt;ihm.Entity(None)&gt; - you may need to adjust Alignment.db_begin,db_end (3-9), Alignment.entity_begin,entity_end (1-4), or add to Alignment.seq_dif:
E           Reference: LW-P
E           Entity:    LWPT
E           Match:     ***

/nix/store/hlg61ng2nfpgv2s12pbkldpz5csj8ml7-python3.13-ihm-2.10/lib/python3.13/site-packages/ihm/dumper.py:679: ValueError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_dumper.py::Tests::test_struct_ref - ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0...
=========== 1 failed, 120 passed, 3 deselected, 2 warnings in 1.54s ============
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.modelcif
<pre>                   &#x27;&#x27;.join(&#x27;*&#x27; if matchseq(a, b) else &#x27; &#x27;
                           for (a, b) in zip(refseq, entseq))))
E           ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0x104230830&gt; does not match entity canonical sequence (after mutations) for &lt;ihm.Entity(None)&gt; - you may need to adjust Alignment.db_begin,db_end (3-9), Alignment.entity_begin,entity_end (1-4), or add to Alignment.seq_dif:
E           Reference: LW-P
E           Entity:    LWPT
E           Match:     ***

/nix/store/4bidknia1x5qc5j7aagikla7rmpj94wb-python3.14-ihm-2.10/lib/python3.14/site-packages/ihm/dumper.py:679: ValueError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_dumper.py::Tests::test_struct_ref - ValueError: Reference sequence from &lt;modelcif.reference.UniProt object at 0...
=========== 1 failed, 120 passed, 3 deselected, 2 warnings in 1.44s ============
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
