From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nb-cli: 1.4.2 -> 1.5.0; python313Packages.nonestorage: init at 0.1.0
Date: Thu, 06 Nov 2025 16:02:33 +0000
Message-ID: <456945.c3498050608@nixpkgs.nixlore.dev>
In-Reply-To: <456945@nixpkgs.nixlore.dev>
References: <456945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456945#issuecomment-3498050608
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456945`
Commit: [`42a45fb4735f036441d3c8558091cf20fd9a23ea`](https://github.com/NixOS/nixpkgs/commit/42a45fb4735f036441d3c8558091cf20fd9a23ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42a45fb4735f036441d3c8558091cf20fd9a23ea..pull/456945/head))
Merge: [`b34cfeae74c2f64747ebbfb523acde6dccdd7035`](https://github.com/NixOS/nixpkgs/commit/b34cfeae74c2f64747ebbfb523acde6dccdd7035)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19141555562

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nb-cli
- nb-cli.dist

---

Error logs: `x86_64-linux`

nb-cli
<pre> - Adding nb_cli/template/scripts/script/run_script.py.jinja -&gt; nb_cli/template/scripts/script/run_script.py.jinja
 - Adding nb_cli/tui/__init__.py -&gt; nb_cli/tui/__init__.py
 - Adding nb_cli/tui/card.py -&gt; nb_cli/tui/card.py
 - Adding nb_cli/tui/console.py -&gt; nb_cli/tui/console.py
 - Adding nb_cli/tui/gallery.py -&gt; nb_cli/tui/gallery.py
 - Adding nb_cli-1.5.0.dist-info/RECORD -&gt; nb_cli-1.5.0.dist-info/RECORD
Successfully built nb_cli-1.5.0-py3-none-any.whl
Finished creating a wheel...
/build/nb_cli-1.5.0/dist /build/nb_cli-1.5.0
Unpacking to: unpacked/nb_cli-1.5.0...OK
Repacking wheel as ./nb_cli-1.5.0-py3-none-any.whl...OK
/build/nb_cli-1.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nb_cli-1.5.0-py3-none-any.whl
  - noneprompt&lt;1.0.0,&gt;=0.1.10 not satisfied by version 0.1.9
  - nonestorage not installed
  - textual not installed</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- nb-cli
- nb-cli.dist

---

Error logs: `aarch64-linux`

nb-cli
<pre> - Adding nb_cli/template/scripts/script/run_script.py.jinja -&gt; nb_cli/template/scripts/script/run_script.py.jinja
 - Adding nb_cli/tui/__init__.py -&gt; nb_cli/tui/__init__.py
 - Adding nb_cli/tui/card.py -&gt; nb_cli/tui/card.py
 - Adding nb_cli/tui/console.py -&gt; nb_cli/tui/console.py
 - Adding nb_cli/tui/gallery.py -&gt; nb_cli/tui/gallery.py
 - Adding nb_cli-1.5.0.dist-info/RECORD -&gt; nb_cli-1.5.0.dist-info/RECORD
Successfully built nb_cli-1.5.0-py3-none-any.whl
Finished creating a wheel...
/build/nb_cli-1.5.0/dist /build/nb_cli-1.5.0
Unpacking to: unpacked/nb_cli-1.5.0...OK
Repacking wheel as ./nb_cli-1.5.0-py3-none-any.whl...OK
/build/nb_cli-1.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nb_cli-1.5.0-py3-none-any.whl
  - noneprompt&lt;1.0.0,&gt;=0.1.10 not satisfied by version 0.1.9
  - nonestorage not installed
  - textual not installed</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- nb-cli
- nb-cli.dist

---

Error logs: `x86_64-darwin`

nb-cli
<pre> - Adding nb_cli/template/scripts/script/run_script.py.jinja -&gt; nb_cli/template/scripts/script/run_script.py.jinja
 - Adding nb_cli/tui/__init__.py -&gt; nb_cli/tui/__init__.py
 - Adding nb_cli/tui/card.py -&gt; nb_cli/tui/card.py
 - Adding nb_cli/tui/console.py -&gt; nb_cli/tui/console.py
 - Adding nb_cli/tui/gallery.py -&gt; nb_cli/tui/gallery.py
 - Adding nb_cli-1.5.0.dist-info/RECORD -&gt; nb_cli-1.5.0.dist-info/RECORD
Successfully built nb_cli-1.5.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-7853-589720132/nb_cli-1.5.0/dist /nix/build/nix-7853-589720132/nb_cli-1.5.0
Unpacking to: unpacked/nb_cli-1.5.0...OK
Repacking wheel as ./nb_cli-1.5.0-py3-none-any.whl...OK
/nix/build/nix-7853-589720132/nb_cli-1.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nb_cli-1.5.0-py3-none-any.whl
  - noneprompt&lt;1.0.0,&gt;=0.1.10 not satisfied by version 0.1.9
  - nonestorage not installed
  - textual not installed</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- nb-cli
- nb-cli.dist

---

Error logs: `aarch64-darwin`

nb-cli
<pre> - Adding nb_cli/template/scripts/script/run_script.py.jinja -&gt; nb_cli/template/scripts/script/run_script.py.jinja
 - Adding nb_cli/tui/__init__.py -&gt; nb_cli/tui/__init__.py
 - Adding nb_cli/tui/card.py -&gt; nb_cli/tui/card.py
 - Adding nb_cli/tui/console.py -&gt; nb_cli/tui/console.py
 - Adding nb_cli/tui/gallery.py -&gt; nb_cli/tui/gallery.py
 - Adding nb_cli-1.5.0.dist-info/RECORD -&gt; nb_cli-1.5.0.dist-info/RECORD
Successfully built nb_cli-1.5.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-7034-2775036881/nb_cli-1.5.0/dist /nix/build/nix-7034-2775036881/nb_cli-1.5.0
Unpacking to: unpacked/nb_cli-1.5.0...OK
Repacking wheel as ./nb_cli-1.5.0-py3-none-any.whl...OK
/nix/build/nix-7034-2775036881/nb_cli-1.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nb_cli-1.5.0-py3-none-any.whl
  - noneprompt&lt;1.0.0,&gt;=0.1.10 not satisfied by version 0.1.9
  - nonestorage not installed
  - textual not installed</pre>
