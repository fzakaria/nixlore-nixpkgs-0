From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Wed, 13 Aug 2025 06:38:43 +0000
Message-ID: <432872.c3182374093@nixpkgs.nixlore.dev>
In-Reply-To: <432872@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#issuecomment-3182374093
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432872`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16929501382

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- gamdl
- gamdl.dist
- python312Packages.pymp4
- python312Packages.pymp4.dist
- python312Packages.pywidevine
- python312Packages.pywidevine.dist
- python313Packages.pymp4
- python313Packages.pymp4.dist
- python313Packages.pywidevine
- python313Packages.pywidevine.dist

---

Error logs: `x86_64-linux`

python312Packages.pymp4
<pre>E   NameError: name 'String' is not defined
_____________________ ERROR collecting tests/test_util.py ______________________
tests/test_util.py:28: in <module>
    class BoxTests(unittest.TestCase):
tests/test_util.py:30: in BoxTests
    Container(type=b"a   ")(id=1),
E   TypeError: 'Container' object is not callable
_________________ ERROR collecting tests/test_webvtt_boxes.py __________________
tests/test_webvtt_boxes.py:6: in <module>
    from pymp4.parser import Box
/nix/store/ixf7d37d5f44yqq9z6b5cgc4gmbznbx8-python3.12-pymp4-1.4.0/lib/python3.12/site-packages/pymp4/parser.py:87: in <module>
    "major_brand" / String(4),
E   NameError: name 'String' is not defined
=========================== short test summary info ============================
ERROR tests/test_box.py - NameError: name 'String' is not defined
ERROR tests/test_dashboxes.py - NameError: name 'String' is not defined
ERROR tests/test_util.py - TypeError: 'Container' object is not callable
ERROR tests/test_webvtt_boxes.py - NameError: name 'String' is not defined
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.28s ===============================</pre>

python313Packages.pymp4
<pre>E   NameError: name 'String' is not defined
_____________________ ERROR collecting tests/test_util.py ______________________
tests/test_util.py:28: in <module>
    class BoxTests(unittest.TestCase):
tests/test_util.py:30: in BoxTests
    Container(type=b"a   ")(id=1),
E   TypeError: 'Container' object is not callable
_________________ ERROR collecting tests/test_webvtt_boxes.py __________________
tests/test_webvtt_boxes.py:6: in <module>
    from pymp4.parser import Box
/nix/store/6p3ksf61r5lg11dzjq9sjcax20g1cglv-python3.13-pymp4-1.4.0/lib/python3.13/site-packages/pymp4/parser.py:87: in <module>
    "major_brand" / String(4),
E   NameError: name 'String' is not defined
=========================== short test summary info ============================
ERROR tests/test_box.py - NameError: name 'String' is not defined
ERROR tests/test_dashboxes.py - NameError: name 'String' is not defined
ERROR tests/test_util.py - TypeError: 'Container' object is not callable
ERROR tests/test_webvtt_boxes.py - NameError: name 'String' is not defined
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.29s ===============================</pre>

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- gamdl
- gamdl.dist
- python312Packages.pymp4
- python312Packages.pymp4.dist
- python312Packages.pywidevine
- python312Packages.pywidevine.dist
- python313Packages.pymp4
- python313Packages.pymp4.dist
- python313Packages.pywidevine
- python313Packages.pywidevine.dist

---

Error logs: `aarch64-linux`

python312Packages.pymp4
<pre>E   NameError: name 'String' is not defined
_____________________ ERROR collecting tests/test_util.py ______________________
tests/test_util.py:28: in <module>
    class BoxTests(unittest.TestCase):
tests/test_util.py:30: in BoxTests
    Container(type=b"a   ")(id=1),
E   TypeError: 'Container' object is not callable
_________________ ERROR collecting tests/test_webvtt_boxes.py __________________
tests/test_webvtt_boxes.py:6: in <module>
    from pymp4.parser import Box
/nix/store/c4s9qf7plccbnb74qba36wv554xsfhc5-python3.12-pymp4-1.4.0/lib/python3.12/site-packages/pymp4/parser.py:87: in <module>
    "major_brand" / String(4),
E   NameError: name 'String' is not defined
=========================== short test summary info ============================
ERROR tests/test_box.py - NameError: name 'String' is not defined
ERROR tests/test_dashboxes.py - NameError: name 'String' is not defined
ERROR tests/test_util.py - TypeError: 'Container' object is not callable
ERROR tests/test_webvtt_boxes.py - NameError: name 'String' is not defined
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.13s ===============================</pre>

python313Packages.pymp4
<pre>E   NameError: name 'String' is not defined
_____________________ ERROR collecting tests/test_util.py ______________________
tests/test_util.py:28: in <module>
    class BoxTests(unittest.TestCase):
tests/test_util.py:30: in BoxTests
    Container(type=b"a   ")(id=1),
E   TypeError: 'Container' object is not callable
_________________ ERROR collecting tests/test_webvtt_boxes.py __________________
tests/test_webvtt_boxes.py:6: in <module>
    from pymp4.parser import Box
/nix/store/w7di7663idzpr8ry4rf1j1h0h4i0r1ip-python3.13-pymp4-1.4.0/lib/python3.13/site-packages/pymp4/parser.py:87: in <module>
    "major_brand" / String(4),
E   NameError: name 'String' is not defined
=========================== short test summary info ============================
ERROR tests/test_box.py - NameError: name 'String' is not defined
ERROR tests/test_dashboxes.py - NameError: name 'String' is not defined
ERROR tests/test_util.py - TypeError: 'Container' object is not callable
ERROR tests/test_webvtt_boxes.py - NameError: name 'String' is not defined
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.13s ===============================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- gamdl
- gamdl.dist
- python312Packages.pymp4
- python312Packages.pymp4.dist
- python312Packages.pywidevine
- python312Packages.pywidevine.dist
- python313Packages.pymp4
- python313Packages.pymp4.dist
- python313Packages.pywidevine
- python313Packages.pywidevine.dist

---

Error logs: `x86_64-darwin`

python312Packages.pymp4
<pre>E   NameError: name 'String' is not defined
_____________________ ERROR collecting tests/test_util.py ______________________
tests/test_util.py:28: in <module>
    class BoxTests(unittest.TestCase):
tests/test_util.py:30: in BoxTests
    Container(type=b"a   ")(id=1),
E   TypeError: 'Container' object is not callable
_________________ ERROR collecting tests/test_webvtt_boxes.py __________________
tests/test_webvtt_boxes.py:6: in <module>
    from pymp4.parser import Box
/nix/store/gadlnznb1x4hks5j8nk1yhhc5yhbvf36-python3.12-pymp4-1.4.0/lib/python3.12/site-packages/pymp4/parser.py:87: in <module>
    "major_brand" / String(4),
E   NameError: name 'String' is not defined
=========================== short test summary info ============================
ERROR tests/test_box.py - NameError: name 'String' is not defined
ERROR tests/test_dashboxes.py - NameError: name 'String' is not defined
ERROR tests/test_util.py - TypeError: 'Container' object is not callable
ERROR tests/test_webvtt_boxes.py - NameError: name 'String' is not defined
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.47s ===============================</pre>

python313Packages.pymp4
<pre>E   NameError: name 'String' is not defined
_____________________ ERROR collecting tests/test_util.py ______________________
tests/test_util.py:28: in <module>
    class BoxTests(unittest.TestCase):
tests/test_util.py:30: in BoxTests
    Container(type=b"a   ")(id=1),
E   TypeError: 'Container' object is not callable
_________________ ERROR collecting tests/test_webvtt_boxes.py __________________
tests/test_webvtt_boxes.py:6: in <module>
    from pymp4.parser import Box
/nix/store/k0qyg7m7nv2xbr5992rhsjg8m5canjx8-python3.13-pymp4-1.4.0/lib/python3.13/site-packages/pymp4/parser.py:87: in <module>
    "major_brand" / String(4),
E   NameError: name 'String' is not defined
=========================== short test summary info ============================
ERROR tests/test_box.py - NameError: name 'String' is not defined
ERROR tests/test_dashboxes.py - NameError: name 'String' is not defined
ERROR tests/test_util.py - TypeError: 'Container' object is not callable
ERROR tests/test_webvtt_boxes.py - NameError: name 'String' is not defined
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.42s ===============================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- gamdl
- gamdl.dist
- python312Packages.pymp4
- python312Packages.pymp4.dist
- python312Packages.pywidevine
- python312Packages.pywidevine.dist
- python313Packages.pymp4
- python313Packages.pymp4.dist
- python313Packages.pywidevine
- python313Packages.pywidevine.dist

---

Error logs: `aarch64-darwin`

python312Packages.pymp4
<pre>E   NameError: name 'String' is not defined
_____________________ ERROR collecting tests/test_util.py ______________________
tests/test_util.py:28: in <module>
    class BoxTests(unittest.TestCase):
tests/test_util.py:30: in BoxTests
    Container(type=b"a   ")(id=1),
E   TypeError: 'Container' object is not callable
_________________ ERROR collecting tests/test_webvtt_boxes.py __________________
tests/test_webvtt_boxes.py:6: in <module>
    from pymp4.parser import Box
/nix/store/fjcdyylc6rv5xkpw3sn2fcdj46rxrkd2-python3.12-pymp4-1.4.0/lib/python3.12/site-packages/pymp4/parser.py:87: in <module>
    "major_brand" / String(4),
E   NameError: name 'String' is not defined
=========================== short test summary info ============================
ERROR tests/test_box.py - NameError: name 'String' is not defined
ERROR tests/test_dashboxes.py - NameError: name 'String' is not defined
ERROR tests/test_util.py - TypeError: 'Container' object is not callable
ERROR tests/test_webvtt_boxes.py - NameError: name 'String' is not defined
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.12s ===============================</pre>

python313Packages.pymp4
<pre>E   NameError: name 'String' is not defined
_____________________ ERROR collecting tests/test_util.py ______________________
tests/test_util.py:28: in <module>
    class BoxTests(unittest.TestCase):
tests/test_util.py:30: in BoxTests
    Container(type=b"a   ")(id=1),
E   TypeError: 'Container' object is not callable
_________________ ERROR collecting tests/test_webvtt_boxes.py __________________
tests/test_webvtt_boxes.py:6: in <module>
    from pymp4.parser import Box
/nix/store/m855dihr4inqrmgaicisa0frm33bqiyn-python3.13-pymp4-1.4.0/lib/python3.13/site-packages/pymp4/parser.py:87: in <module>
    "major_brand" / String(4),
E   NameError: name 'String' is not defined
=========================== short test summary info ============================
ERROR tests/test_box.py - NameError: name 'String' is not defined
ERROR tests/test_dashboxes.py - NameError: name 'String' is not defined
ERROR tests/test_util.py - TypeError: 'Container' object is not callable
ERROR tests/test_webvtt_boxes.py - NameError: name 'String' is not defined
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.11s ===============================</pre>
