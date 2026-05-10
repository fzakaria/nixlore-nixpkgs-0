From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nengo: 4.0.0 -> 4.1.0
Date: Sun, 10 May 2026 23:27:04 +0000
Message-ID: <518880.c4416619732@nixpkgs.nixlore.dev>
In-Reply-To: <518880@nixpkgs.nixlore.dev>
References: <518880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518880#issuecomment-4416619732
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518880`
Commit: [`5e8aabad1fdda7251f10723519bd775c418ba2de`](https://github.com/NixOS/nixpkgs/commit/5e8aabad1fdda7251f10723519bd775c418ba2de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e8aabad1fdda7251f10723519bd775c418ba2de..pull/518880/head))
Merge: [`6622ca90e89ca085375ac04138f7426dfa7900eb`](https://github.com/NixOS/nixpkgs/commit/6622ca90e89ca085375ac04138f7426dfa7900eb)

Logs: https://github.com/singhc7/nixpkgs-review-gha/actions/runs/25642558295

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nengo-gui
- nengo-gui.dist

  :white_check_mark: 4 packages built:

- python313Packages.nengo
- python313Packages.nengo.dist
- python314Packages.nengo
- python314Packages.nengo.dist

---

Error logs: `x86_64-linux`

nengo-gui
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/setup.py&quot;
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
  File &quot;/build/source/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 2, in &lt;module&gt;
    import imp
ModuleNotFoundError: No module named &#x27;imp&#x27;</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- nengo-gui
- nengo-gui.dist

  :white_check_mark: 4 packages built:

- python313Packages.nengo
- python313Packages.nengo.dist
- python314Packages.nengo
- python314Packages.nengo.dist

---

Error logs: `aarch64-linux`

nengo-gui
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/setup.py&quot;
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
  File &quot;/build/source/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 2, in &lt;module&gt;
    import imp
ModuleNotFoundError: No module named &#x27;imp&#x27;</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- nengo-gui
- nengo-gui.dist

  :white_check_mark: 4 packages built:

- python313Packages.nengo
- python313Packages.nengo.dist
- python314Packages.nengo
- python314Packages.nengo.dist

---

Error logs: `x86_64-darwin`

nengo-gui
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wwhabjzgggd7hvwi67hqrhz3rjglbd87-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/setup.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing setuptoolsBuildPhase
setup.py build flags: &#x27;&#x27;
Traceback (most recent call last):
  File &quot;/nix/build/nix-28631-3486583799/source/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 2, in &lt;module&gt;
    import imp
ModuleNotFoundError: No module named &#x27;imp&#x27;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- nengo-gui
- nengo-gui.dist

  :white_check_mark: 4 packages built:

- python313Packages.nengo
- python313Packages.nengo.dist
- python314Packages.nengo
- python314Packages.nengo.dist

---

Error logs: `aarch64-darwin`

nengo-gui
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/setup.py&quot;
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
  File &quot;/nix/build/nix-12722-329620147/source/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 2, in &lt;module&gt;
    import imp
ModuleNotFoundError: No module named &#x27;imp&#x27;</pre>
