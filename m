From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pypy: fix installPhase
Date: Tue, 16 Sep 2025 05:12:58 +0000
Message-ID: <442224.c3295310890@nixpkgs.nixlore.dev>
In-Reply-To: <442224@nixpkgs.nixlore.dev>
References: <442224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442224#issuecomment-3295310890
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442224`
Commit: [`2a7c18f88858fa5bc4674a445b1a174066bdd89c`](https://github.com/NixOS/nixpkgs/commit/2a7c18f88858fa5bc4674a445b1a174066bdd89c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a7c18f88858fa5bc4674a445b1a174066bdd89c..pull/442224/head))
Merge: [`b273007267e0cc7b47a9401df5972b7e97ff945f`](https://github.com/NixOS/nixpkgs/commit/b273007267e0cc7b47a9401df5972b7e97ff945f)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/17749976130

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- cvs2svn
- cvs2svn.dist
- fbpanel
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310
- tests.writers.simple.pypy3NoLibs

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 6 packages built:

- cvs2svn
- cvs2svn.dist
- fbpanel
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- pypy3 (pypy311)
- pypy310
- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 3 packages built:

- cvs2svn
- cvs2svn.dist
- pypy (pypy2, pypy27)

---

Error logs: `x86_64-darwin`

pypy3
<pre>/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/__pycache__:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/ctypes_config_cache:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/cffi-1.18.0.dev0.dist-info:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/_tkinter:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/_tkinter/__pycache__:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/hpy-0.9.1.dev61+g79fb330d.dist-info:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/_hashlib:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/_hashlib/__pycache__:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/_ssl:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/_ssl/__pycache__:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/_ctypes:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/_ctypes/__pycache__:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/_blake2:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/_blake2/impl:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/_blake2/__pycache__:
/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/lib_pypy/pypy_tools:
dyld[36693]: Library not loaded: @rpath/libpypy3.11-c.dylib
  Referenced from: &lt;3E1FB7FF-2A0B-30C5-BDBE-D78E720DDB70&gt; /nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/bin/pypy3.11
  Reason: tried: &#x27;/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/bin/libpypy3.11-c.dylib&#x27; (no such file), &#x27;/nix/store/qc126qbp5rhy1ibq330jvdgw385vxnmh-pypy3.11-7.3.19/bin/libpypy3.11-c.dylib&#x27; (no such file), &#x27;/usr/local/lib/libpypy3.11-c.dylib&#x27; (no such file), &#x27;/usr/lib/libpypy3.11-c.dylib&#x27; (no such file, not in dyld cache)
/nix/store/bih3vjig4if6jy5i92m4wzqkqvrixnxq-stdenv-darwin/setup: line 1786: 36693 Abort trap: 6              $out/bin/pypy3 -m sysconfig --generate-posix-vars HOST_GNU_TYPE &quot;$(/nix/store/8r12hvxnxdxizzm0h96sbjmywrg5yqcf-autoconf-2.72/share/autoconf/build-aux/config.guess)&quot;</pre>

pypy310
<pre>/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/__pycache__:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/ctypes_config_cache:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/cffi-1.18.0.dev0.dist-info:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/_tkinter:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/_tkinter/__pycache__:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/_hashlib:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/_hashlib/__pycache__:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/_ssl:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/_ssl/__pycache__:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/_ctypes:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/_ctypes/__pycache__:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/_blake2:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/_blake2/impl:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/_blake2/__pycache__:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/hpy-0.9.0.dist-info:
/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/lib_pypy/pypy_tools:
dyld[36629]: Library not loaded: @rpath/libpypy3.10-c.dylib
  Referenced from: &lt;B1AB05E5-99BE-384E-8E05-09ECB9EC0DD5&gt; /nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/bin/pypy3.10
  Reason: tried: &#x27;/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/bin/libpypy3.10-c.dylib&#x27; (no such file), &#x27;/nix/store/iz3fm8giiv2kgvi6pbi56whqnclsf9gi-pypy3.10-7.3.19/bin/libpypy3.10-c.dylib&#x27; (no such file), &#x27;/usr/local/lib/libpypy3.10-c.dylib&#x27; (no such file), &#x27;/usr/lib/libpypy3.10-c.dylib&#x27; (no such file, not in dyld cache)
/nix/store/bih3vjig4if6jy5i92m4wzqkqvrixnxq-stdenv-darwin/setup: line 1786: 36629 Abort trap: 6              $out/bin/pypy3 -m sysconfig --generate-posix-vars HOST_GNU_TYPE &quot;$(/nix/store/8r12hvxnxdxizzm0h96sbjmywrg5yqcf-autoconf-2.72/share/autoconf/build-aux/config.guess)&quot;</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- pypy3 (pypy311)
- pypy310
- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 3 packages built:

- cvs2svn
- cvs2svn.dist
- pypy (pypy2, pypy27)

---

Error logs: `aarch64-darwin`

pypy3
<pre>/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/__pycache__:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/ctypes_config_cache:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/cffi-1.18.0.dev0.dist-info:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/_tkinter:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/_tkinter/__pycache__:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/hpy-0.9.1.dev61+g79fb330d.dist-info:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/_hashlib:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/_hashlib/__pycache__:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/_ssl:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/_ssl/__pycache__:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/_ctypes:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/_ctypes/__pycache__:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/_blake2:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/_blake2/impl:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/_blake2/__pycache__:
/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/lib_pypy/pypy_tools:
dyld[40720]: Library not loaded: @rpath/libpypy3.11-c.dylib
  Referenced from: &lt;16AA02B1-2A84-3755-A0AE-D5154127BD01&gt; /nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/bin/pypy3.11
  Reason: tried: &#x27;/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/bin/libpypy3.11-c.dylib&#x27; (no such file), &#x27;/nix/store/1ikf04vndbkyqn390abvppps20lgzgp5-pypy3.11-7.3.19/bin/libpypy3.11-c.dylib&#x27; (no such file), &#x27;/usr/local/lib/libpypy3.11-c.dylib&#x27; (no such file), &#x27;/usr/lib/libpypy3.11-c.dylib&#x27; (no such file, not in dyld cache)
/nix/store/pgrkqlci4gld1kp0qdhjzp1zazxblj2b-stdenv-darwin/setup: line 1786: 40720 Abort trap: 6              $out/bin/pypy3 -m sysconfig --generate-posix-vars HOST_GNU_TYPE &quot;$(/nix/store/njq245nshh1hl008ac7binv7h0cq700l-autoconf-2.72/share/autoconf/build-aux/config.guess)&quot;</pre>

pypy310
<pre>/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/__pycache__:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/ctypes_config_cache:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/cffi-1.18.0.dev0.dist-info:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/_tkinter:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/_tkinter/__pycache__:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/_hashlib:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/_hashlib/__pycache__:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/_ssl:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/_ssl/__pycache__:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/_ctypes:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/_ctypes/__pycache__:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/_blake2:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/_blake2/impl:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/_blake2/__pycache__:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/hpy-0.9.0.dist-info:
/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/lib_pypy/pypy_tools:
dyld[39155]: Library not loaded: @rpath/libpypy3.10-c.dylib
  Referenced from: &lt;5745516C-841A-3F13-A973-01A308E4DB28&gt; /nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/bin/pypy3.10
  Reason: tried: &#x27;/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/bin/libpypy3.10-c.dylib&#x27; (no such file), &#x27;/nix/store/aaphi9cgy8j67s33g4lnkwb8xhcj1pay-pypy3.10-7.3.19/bin/libpypy3.10-c.dylib&#x27; (no such file), &#x27;/usr/local/lib/libpypy3.10-c.dylib&#x27; (no such file), &#x27;/usr/lib/libpypy3.10-c.dylib&#x27; (no such file, not in dyld cache)
/nix/store/pgrkqlci4gld1kp0qdhjzp1zazxblj2b-stdenv-darwin/setup: line 1786: 39155 Abort trap: 6              $out/bin/pypy3 -m sysconfig --generate-posix-vars HOST_GNU_TYPE &quot;$(/nix/store/njq245nshh1hl008ac7binv7h0cq700l-autoconf-2.72/share/autoconf/build-aux/config.guess)&quot;</pre>
