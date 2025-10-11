From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-vipaccess: fix build
Date: Sat, 11 Oct 2025 22:28:20 +0000
Message-ID: <448410.c3393704012@nixpkgs.nixlore.dev>
In-Reply-To: <448410@nixpkgs.nixlore.dev>
References: <448410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448410#issuecomment-3393704012
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448410`
Commit: `ad110d2cb37ade3d3463cb9b386701ca0e6f924d`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.python-vipaccess
- python312Packages.python-vipaccess.dist
- python313Packages.python-vipaccess
- python313Packages.python-vipaccess.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.python-vipaccess
- python312Packages.python-vipaccess.dist
- python313Packages.python-vipaccess
- python313Packages.python-vipaccess.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.python-vipaccess
- python312Packages.python-vipaccess.dist
- python313Packages.python-vipaccess
- python313Packages.python-vipaccess.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.python-vipaccess
- python312Packages.python-vipaccess.dist
- python313Packages.python-vipaccess
- python313Packages.python-vipaccess.dist

---

Error logs: `x86_64-linux`

python312Packages.python-vipaccess
<pre>source root is python-vipaccess-0.14.2
setting SOURCE_DATE_EPOCH to timestamp 1707717855 of file &quot;python-vipaccess-0.14.2/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing setuptoolsBuildPhase
setup.py build flags: &#x27;&#x27;
Traceback (most recent call last):
  File &quot;/build/python-vipaccess-0.14.2/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
  File &quot;setup.py&quot;, line 9, in &lt;module&gt;
    with open(version_py, &#x27;r&#x27;) as fh:
         ^^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: &#x27;vipaccess/version.py&#x27;</pre>

python313Packages.python-vipaccess
<pre>setting SOURCE_DATE_EPOCH to timestamp 1707717855 of file &quot;python-vipaccess-0.14.2/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing setuptoolsBuildPhase
setup.py build flags: &#x27;&#x27;
Traceback (most recent call last):
  File &quot;/build/python-vipaccess-0.14.2/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 9, in &lt;module&gt;
    with open(version_py, &#x27;r&#x27;) as fh:
         ~~~~^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: &#x27;vipaccess/version.py&#x27;</pre>

---

Error logs: `aarch64-linux`

python312Packages.python-vipaccess
<pre>Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/sb9frhma1f35xi9rprfjlv1m735r45j4-python-vipaccess-0.14.2.tar.gz
source root is python-vipaccess-0.14.2
setting SOURCE_DATE_EPOCH to timestamp 1707717855 of file &quot;python-vipaccess-0.14.2/setup.cfg&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
setup.py build flags: &#x27;&#x27;
Traceback (most recent call last):
  File &quot;/build/python-vipaccess-0.14.2/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
  File &quot;setup.py&quot;, line 9, in &lt;module&gt;
    with open(version_py, &#x27;r&#x27;) as fh:
         ^^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: &#x27;vipaccess/version.py&#x27;</pre>

python313Packages.python-vipaccess
<pre>Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/sb9frhma1f35xi9rprfjlv1m735r45j4-python-vipaccess-0.14.2.tar.gz
source root is python-vipaccess-0.14.2
setting SOURCE_DATE_EPOCH to timestamp 1707717855 of file &quot;python-vipaccess-0.14.2/setup.cfg&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
setup.py build flags: &#x27;&#x27;
Traceback (most recent call last):
  File &quot;/build/python-vipaccess-0.14.2/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 9, in &lt;module&gt;
    with open(version_py, &#x27;r&#x27;) as fh:
         ~~~~^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: &#x27;vipaccess/version.py&#x27;</pre>

---

Error logs: `x86_64-darwin`

python312Packages.python-vipaccess
<pre>Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/sb9frhma1f35xi9rprfjlv1m735r45j4-python-vipaccess-0.14.2.tar.gz
source root is python-vipaccess-0.14.2
setting SOURCE_DATE_EPOCH to timestamp 1707717855 of file &quot;python-vipaccess-0.14.2/setup.cfg&quot;
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
setup.py build flags: &#x27;&#x27;
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-88163-144881478/python-vipaccess-0.14.2/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
  File &quot;setup.py&quot;, line 9, in &lt;module&gt;
    with open(version_py, &#x27;r&#x27;) as fh:
         ^^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: &#x27;vipaccess/version.py&#x27;</pre>

python313Packages.python-vipaccess
<pre>Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/sb9frhma1f35xi9rprfjlv1m735r45j4-python-vipaccess-0.14.2.tar.gz
source root is python-vipaccess-0.14.2
setting SOURCE_DATE_EPOCH to timestamp 1707717855 of file &quot;python-vipaccess-0.14.2/setup.cfg&quot;
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
setup.py build flags: &#x27;&#x27;
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-88318-4056056264/python-vipaccess-0.14.2/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 9, in &lt;module&gt;
    with open(version_py, &#x27;r&#x27;) as fh:
         ~~~~^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: &#x27;vipaccess/version.py&#x27;</pre>

---

Error logs: `aarch64-darwin`

python312Packages.python-vipaccess
<pre>Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/sb9frhma1f35xi9rprfjlv1m735r45j4-python-vipaccess-0.14.2.tar.gz
source root is python-vipaccess-0.14.2
setting SOURCE_DATE_EPOCH to timestamp 1707717855 of file &quot;python-vipaccess-0.14.2/setup.cfg&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
setup.py build flags: &#x27;&#x27;
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-88077-1516926010/python-vipaccess-0.14.2/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
  File &quot;setup.py&quot;, line 9, in &lt;module&gt;
    with open(version_py, &#x27;r&#x27;) as fh:
         ^^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: &#x27;vipaccess/version.py&#x27;</pre>

python313Packages.python-vipaccess
<pre>Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/sb9frhma1f35xi9rprfjlv1m735r45j4-python-vipaccess-0.14.2.tar.gz
source root is python-vipaccess-0.14.2
setting SOURCE_DATE_EPOCH to timestamp 1707717855 of file &quot;python-vipaccess-0.14.2/setup.cfg&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
setup.py build flags: &#x27;&#x27;
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-88241-661429507/python-vipaccess-0.14.2/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 9, in &lt;module&gt;
    with open(version_py, &#x27;r&#x27;) as fh:
         ~~~~^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: &#x27;vipaccess/version.py&#x27;</pre>
