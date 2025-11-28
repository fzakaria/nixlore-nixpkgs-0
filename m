From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mitmproxy: 12.2.0 -> 12.2.1
Date: Fri, 28 Nov 2025 13:36:08 +0000
Message-ID: <464983.c3589373577@nixpkgs.nixlore.dev>
In-Reply-To: <464983@nixpkgs.nixlore.dev>
References: <464983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464983#issuecomment-3589373577
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464983`
Commit: [`0c2ad8ea5e4207ed2601398c69ec8225cdf77691`](https://github.com/NixOS/nixpkgs/commit/0c2ad8ea5e4207ed2601398c69ec8225cdf77691) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c2ad8ea5e4207ed2601398c69ec8225cdf77691..pull/464983/head))
Merge: [`bd236a84cfdde5cb0586d215c5cfbf9a8b140b8f`](https://github.com/NixOS/nixpkgs/commit/bd236a84cfdde5cb0586d215c5cfbf9a8b140b8f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19765078356

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist

  :white_check_mark: 6 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- wapiti
- wapiti.dist

---

Error logs: `x86_64-linux`

python312Packages.mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built mitmproxy-12.2.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/mitmproxy-12.2.1...OK
Repacking wheel as ./mitmproxy-12.2.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.2.1-py3-none-any.whl
  - typing-extensions&lt;=4.14,&gt;=4.13.2 not satisfied by version 4.15.0</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist

  :white_check_mark: 6 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- wapiti
- wapiti.dist

---

Error logs: `aarch64-linux`

python312Packages.mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built mitmproxy-12.2.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/mitmproxy-12.2.1...OK
Repacking wheel as ./mitmproxy-12.2.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.2.1-py3-none-any.whl
  - typing-extensions&lt;=4.14,&gt;=4.13.2 not satisfied by version 4.15.0</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist

  :white_check_mark: 6 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- wapiti
- wapiti.dist

---

Error logs: `x86_64-darwin`

python312Packages.mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built mitmproxy-12.2.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-9088-3463605628/source/dist /nix/build/nix-9088-3463605628/source
Unpacking to: unpacked/mitmproxy-12.2.1...OK
Repacking wheel as ./mitmproxy-12.2.1-py3-none-any.whl...OK
/nix/build/nix-9088-3463605628/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.2.1-py3-none-any.whl
  - typing-extensions&lt;=4.14,&gt;=4.13.2 not satisfied by version 4.15.0</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist

  :white_check_mark: 6 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- wapiti
- wapiti.dist

---

Error logs: `aarch64-darwin`

python312Packages.mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built mitmproxy-12.2.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-9021-2649918947/source/dist /nix/build/nix-9021-2649918947/source
Unpacking to: unpacked/mitmproxy-12.2.1...OK
Repacking wheel as ./mitmproxy-12.2.1-py3-none-any.whl...OK
/nix/build/nix-9021-2649918947/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.2.1-py3-none-any.whl
  - typing-extensions&lt;=4.14,&gt;=4.13.2 not satisfied by version 4.15.0</pre>
