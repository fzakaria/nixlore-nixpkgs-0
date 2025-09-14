From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaitaistruct: 0.10 -> 0.11
Date: Sun, 14 Sep 2025 08:07:43 +0000
Message-ID: <442840.c3289329778@nixpkgs.nixlore.dev>
In-Reply-To: <442840@nixpkgs.nixlore.dev>
References: <442840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442840#issuecomment-3289329778
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442840`
Commit: [`bbf18d5c72ce5bb58984ee10eff2fe3026669415`](https://github.com/NixOS/nixpkgs/commit/bbf18d5c72ce5bb58984ee10eff2fe3026669415) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbf18d5c72ce5bb58984ee10eff2fe3026669415..pull/442840/head))
Merge: [`d965b9382726b70ba81f6d63055505386a5476af`](https://github.com/NixOS/nixpkgs/commit/d965b9382726b70ba81f6d63055505386a5476af)

Logs: https://github.com/magicquark/nixpkgs-review-gha/actions/runs/17708351147

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- wapiti
- wapiti.dist

  :white_check_mark: 4 packages built:

- python312Packages.kaitaistruct
- python312Packages.kaitaistruct.dist
- python313Packages.kaitaistruct
- python313Packages.kaitaistruct.dist

---

Error logs: `x86_64-linux`

mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built mitmproxy-12.1.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/mitmproxy-12.1.2...OK
Repacking wheel as ./mitmproxy-12.1.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.1.2-py3-none-any.whl
  - kaitaistruct&lt;=0.10,&gt;=0.10 not satisfied by version 0.11</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- wapiti
- wapiti.dist

  :white_check_mark: 4 packages built:

- python312Packages.kaitaistruct
- python312Packages.kaitaistruct.dist
- python313Packages.kaitaistruct
- python313Packages.kaitaistruct.dist

---

Error logs: `aarch64-linux`

mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built mitmproxy-12.1.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/mitmproxy-12.1.2...OK
Repacking wheel as ./mitmproxy-12.1.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.1.2-py3-none-any.whl
  - kaitaistruct&lt;=0.10,&gt;=0.10 not satisfied by version 0.11</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- wapiti
- wapiti.dist

  :white_check_mark: 4 packages built:

- python312Packages.kaitaistruct
- python312Packages.kaitaistruct.dist
- python313Packages.kaitaistruct
- python313Packages.kaitaistruct.dist

---

Error logs: `x86_64-darwin`

mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built mitmproxy-12.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.13-mitmproxy-12.1.2.drv-8813-3683342731/source/dist /nix/build/nix-build-python3.13-mitmproxy-12.1.2.drv-8813-3683342731/source
Unpacking to: unpacked/mitmproxy-12.1.2...OK
Repacking wheel as ./mitmproxy-12.1.2-py3-none-any.whl...OK
/nix/build/nix-build-python3.13-mitmproxy-12.1.2.drv-8813-3683342731/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.1.2-py3-none-any.whl
  - kaitaistruct&lt;=0.10,&gt;=0.10 not satisfied by version 0.11</pre>

python312Packages.mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built mitmproxy-12.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.12-mitmproxy-12.1.2.drv-8813-3683342730/source/dist /nix/build/nix-build-python3.12-mitmproxy-12.1.2.drv-8813-3683342730/source
Unpacking to: unpacked/mitmproxy-12.1.2...OK
Repacking wheel as ./mitmproxy-12.1.2-py3-none-any.whl...OK
/nix/build/nix-build-python3.12-mitmproxy-12.1.2.drv-8813-3683342730/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.1.2-py3-none-any.whl
  - kaitaistruct&lt;=0.10,&gt;=0.10 not satisfied by version 0.11</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- wapiti
- wapiti.dist

  :white_check_mark: 4 packages built:

- python312Packages.kaitaistruct
- python312Packages.kaitaistruct.dist
- python313Packages.kaitaistruct
- python313Packages.kaitaistruct.dist

---

Error logs: `aarch64-darwin`

mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built mitmproxy-12.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.13-mitmproxy-12.1.2.drv-29147-2396542247/source/dist /nix/build/nix-build-python3.13-mitmproxy-12.1.2.drv-29147-2396542247/source
Unpacking to: unpacked/mitmproxy-12.1.2...OK
Repacking wheel as ./mitmproxy-12.1.2-py3-none-any.whl...OK
/nix/build/nix-build-python3.13-mitmproxy-12.1.2.drv-29147-2396542247/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.1.2-py3-none-any.whl
  - kaitaistruct&lt;=0.10,&gt;=0.10 not satisfied by version 0.11</pre>

python312Packages.mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.1.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built mitmproxy-12.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.12-mitmproxy-12.1.2.drv-29147-2396542246/source/dist /nix/build/nix-build-python3.12-mitmproxy-12.1.2.drv-29147-2396542246/source
Unpacking to: unpacked/mitmproxy-12.1.2...OK
Repacking wheel as ./mitmproxy-12.1.2-py3-none-any.whl...OK
/nix/build/nix-build-python3.12-mitmproxy-12.1.2.drv-29147-2396542246/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.1.2-py3-none-any.whl
  - kaitaistruct&lt;=0.10,&gt;=0.10 not satisfied by version 0.11</pre>
