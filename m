From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] angr-management: 9.2.154 -> 10.0.4
Date: Fri, 21 Aug 2026 07:43:09 +0000
Message-ID: <554851.c5366817211@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851#issuecomment-5366817211
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554851`
Commit: `7ae6ed3c38b097df6637f97e4f70e8230a0e5b5c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python314Packages.binsync

  :white_check_mark: 26 packages built:

- angr-management
- python313Packages.angr
- python313Packages.angr-data
- python313Packages.angrcli
- python313Packages.angrop
- python313Packages.archinfo
- python313Packages.binsync
- python313Packages.claripy
- python313Packages.cle
- python313Packages.declib
- python313Packages.pypcode
- python313Packages.pyqodeng
- python313Packages.pyvex
- python313Packages.pyxdia
- python314Packages.angr
- python314Packages.angr-data
- python314Packages.angrcli
- python314Packages.angrop
- python314Packages.archinfo
- python314Packages.claripy
- python314Packages.cle
- python314Packages.declib
- python314Packages.pypcode
- python314Packages.pyqodeng
- python314Packages.pyvex
- python314Packages.pyxdia

---

python314Packages.binsync
<pre>  Binary file &quot;/nix/store/8q50d307ya13na19xhyhsscaqabj0jy1-shiboken6-6.11.1/lib/libshiboken6.abi3.so.6.11&quot;, at +0x1913d [0x7ffff5ef213d]
  Binary file &quot;/nix/store/8q50d307ya13na19xhyhsscaqabj0jy1-shiboken6-6.11.1/lib/libshiboken6.abi3.so.6.11&quot;, at +0x14dde [0x7ffff5eeddde]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _Py_Dealloc+0x87 [0x7ffff799bfa7]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x15086a [0x7ffff795086a]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _Py_Dealloc+0x87 [0x7ffff799bfa7]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at PyObject_ClearManagedDict+0xed [0x7ffff797cbfd]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x1d3258 [0x7ffff79d3258]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _Py_Dealloc+0x87 [0x7ffff799bfa7]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x17e193 [0x7ffff797e193]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyObject_GenericSetAttrWithDict+0x417 [0x7ffff7998907]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at PyObject_SetAttr+0x6a [0x7ffff7990dca]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x8a3c [0x7ffff7ab49bc]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x2be0a7 [0x7ffff7abe0a7]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x10e8ee [0x7ffff790e8ee]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x1ee94e [0x7ffff79ee94e]
  Binary file &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at PyObject_Call+0x65 [0x7ffff7910f35]
  &lt;truncated rest of calls&gt;

Extension modules: shiboken6.Shiboken, PySide6.QtCore, PySide6.QtGui, PySide6.QtWidgets, PySide6.QtTest, markupsafe._speedups, charset_normalizer.md, charset_normalizer.cd, requests.packages.charset_normalizer.md, requests.packages.chardet.md, requests.packages.charset_normalizer.cd, requests.packages.chardet.cd, msgpack._cmsgpack, regex._regex, psutil._psutil_linux (total: 15)
/nix/store/9593xkp0zsybpzd4njx00h3bj8g19sa6-pytest-check-hook/nix-support/setup-hook: line 23:   445 Aborted                    (core dumped) /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
