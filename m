From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.klayout: 0.30.4.post1 -> 0.30.5
Date: Thu, 29 Jan 2026 14:34:56 +0000
Message-ID: <482632.c3818079227@nixpkgs.nixlore.dev>
In-Reply-To: <482632@nixpkgs.nixlore.dev>
References: <482632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482632#issuecomment-3818079227
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#482632](https://github.com/NixOS/nixpkgs/pull/482632)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482632`
Commit: [`53d3e1f0f5965d851c0ce019b0d25636a19a25ff`](https://github.com/NixOS/nixpkgs/commit/53d3e1f0f5965d851c0ce019b0d25636a19a25ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53d3e1f0f5965d851c0ce019b0d25636a19a25ff..pull/482632/head))
Merge: [`b4d1066b3f587888132fdad9d4d738e4dba50b09`](https://github.com/NixOS/nixpkgs/commit/b4d1066b3f587888132fdad9d4d738e4dba50b09)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/21476738940

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- librelane
- librelane.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist

  :white_check_mark: 6 packages built:

- lctime
- lctime.dist
- python313Packages.klayout
- python313Packages.klayout.dist
- python314Packages.klayout
- python314Packages.klayout.dist

---

Error logs: `x86_64-linux`

python313Packages.kfactory
<pre>adding &#x27;kfactory/widgets/interactive.py&#x27;
adding &#x27;kfactory-2.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;kfactory-2.0.0.dist-info/METADATA&#x27;
adding &#x27;kfactory-2.0.0.dist-info/WHEEL&#x27;
adding &#x27;kfactory-2.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;kfactory-2.0.0.dist-info/top_level.txt&#x27;
adding &#x27;kfactory-2.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built kfactory-2.0.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/kfactory-2.0.0...OK
Repacking wheel as ./kfactory-2.0.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kfactory-2.0.0-py3-none-any.whl
  - typer&lt;0.20,&gt;=0.19.r20 not satisfied by version 0.21.0</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- librelane
- librelane.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist

  :white_check_mark: 6 packages built:

- lctime
- lctime.dist
- python313Packages.klayout
- python313Packages.klayout.dist
- python314Packages.klayout
- python314Packages.klayout.dist

---

Error logs: `aarch64-linux`

python313Packages.kfactory
<pre>adding &#x27;kfactory/widgets/interactive.py&#x27;
adding &#x27;kfactory-2.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;kfactory-2.0.0.dist-info/METADATA&#x27;
adding &#x27;kfactory-2.0.0.dist-info/WHEEL&#x27;
adding &#x27;kfactory-2.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;kfactory-2.0.0.dist-info/top_level.txt&#x27;
adding &#x27;kfactory-2.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built kfactory-2.0.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/kfactory-2.0.0...OK
Repacking wheel as ./kfactory-2.0.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kfactory-2.0.0-py3-none-any.whl
  - typer&lt;0.20,&gt;=0.19.r20 not satisfied by version 0.21.0</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- lctime
- lctime.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist
- python313Packages.klayout
- python313Packages.klayout.dist
- python314Packages.klayout
- python314Packages.klayout.dist

---

Error logs: `x86_64-darwin`

python313Packages.klayout
<pre>FileNotFoundError: [Errno 2] No such file or directory: &#x27;libpng-config&#x27;

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File &quot;/nix/build/nix-4303-1073440360/source/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 661, in &lt;module&gt;
    if not config.module(None, os.path.join(*p)):
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 392, in module
    extra_link_args=self.link_args(header, True),
                    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 566, in link_args
    if check_libpng():
       ~~~~~~~~~~~~^^
  File &quot;setup.py&quot;, line 152, in check_libpng
    raise RuntimeError(&quot;libpng missing. libpng-config is not available&quot;) from e
RuntimeError: libpng missing. libpng-config is not available</pre>

python314Packages.klayout
<pre>FileNotFoundError: [Errno 2] No such file or directory: &#x27;libpng-config&#x27;

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File &quot;/nix/build/nix-4303-1073440362/source/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 661, in &lt;module&gt;
    if not config.module(None, os.path.join(*p)):
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 392, in module
    extra_link_args=self.link_args(header, True),
                    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 566, in link_args
    if check_libpng():
       ~~~~~~~~~~~~^^
  File &quot;setup.py&quot;, line 152, in check_libpng
    raise RuntimeError(&quot;libpng missing. libpng-config is not available&quot;) from e
RuntimeError: libpng missing. libpng-config is not available</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- lctime
- lctime.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist
- python313Packages.klayout
- python313Packages.klayout.dist
- python314Packages.klayout
- python314Packages.klayout.dist

---

Error logs: `aarch64-darwin`

python313Packages.klayout
<pre>FileNotFoundError: [Errno 2] No such file or directory: &#x27;libpng-config&#x27;

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File &quot;/nix/build/nix-5113-1944186663/source/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 661, in &lt;module&gt;
    if not config.module(None, os.path.join(*p)):
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 392, in module
    extra_link_args=self.link_args(header, True),
                    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 566, in link_args
    if check_libpng():
       ~~~~~~~~~~~~^^
  File &quot;setup.py&quot;, line 152, in check_libpng
    raise RuntimeError(&quot;libpng missing. libpng-config is not available&quot;) from e
RuntimeError: libpng missing. libpng-config is not available</pre>

python314Packages.klayout
<pre>FileNotFoundError: [Errno 2] No such file or directory: &#x27;libpng-config&#x27;

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File &quot;/nix/build/nix-5113-1944186664/source/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 661, in &lt;module&gt;
    if not config.module(None, os.path.join(*p)):
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 392, in module
    extra_link_args=self.link_args(header, True),
                    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 566, in link_args
    if check_libpng():
       ~~~~~~~~~~~~^^
  File &quot;setup.py&quot;, line 152, in check_libpng
    raise RuntimeError(&quot;libpng missing. libpng-config is not available&quot;) from e
RuntimeError: libpng missing. libpng-config is not available</pre>
