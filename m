From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.py-cid: 0.3.0 -> 0.3.1, python3Packages.py-multiaddr: 0.0.10 -> 0.1.0
Date: Fri, 07 Nov 2025 03:10:17 +0000
Message-ID: <459341.c3500390564@nixpkgs.nixlore.dev>
In-Reply-To: <459341@nixpkgs.nixlore.dev>
References: <459341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459341#issuecomment-3500390564
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459341`
Commit: `d024a22bb0a940bd264c9c5791c2535895e0c244`

---
### `aarch64-darwin`

  :x: 16 packages failed to build:

- python312Packages.ipfshttpclient
- python312Packages.ipfshttpclient.dist
- python312Packages.py-cid
- python312Packages.py-cid.dist
- python312Packages.py-multiaddr
- python312Packages.py-multiaddr.dist
- python312Packages.pytest-cid
- python312Packages.pytest-cid.dist
- python313Packages.ipfshttpclient
- python313Packages.ipfshttpclient.dist
- python313Packages.py-cid
- python313Packages.py-cid.dist
- python313Packages.py-multiaddr
- python313Packages.py-multiaddr.dist
- python313Packages.pytest-cid
- python313Packages.pytest-cid.dist

---

Error logs: `aarch64-darwin`

python312Packages.py-cid
<pre>creating build/bdist.macosx-11.3-arm64/wheel/py_cid-0.3.1.dist-info/WHEEL
creating &#x27;/nix/var/nix/builds/nix-build-python3.12-py-cid-0.3.1.drv-0/b/source/dist/.tmp-z4fqlxss/py_cid-0.3.1-py3-none-any.whl&#x27; and adding &#x27;build/bdist.macosx-11.3-arm64/wheel&#x27; to it
adding &#x27;cid/__init__.py&#x27;
adding &#x27;cid/cid.py&#x27;
adding &#x27;py_cid-0.3.1.dist-info/licenses/AUTHORS.rst&#x27;
adding &#x27;py_cid-0.3.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;py_cid-0.3.1.dist-info/METADATA&#x27;
adding &#x27;py_cid-0.3.1.dist-info/WHEEL&#x27;
adding &#x27;py_cid-0.3.1.dist-info/top_level.txt&#x27;
adding &#x27;py_cid-0.3.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built py_cid-0.3.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for py_cid-0.3.1-py3-none-any.whl
  - base58&lt;2.0,&gt;=1.0.2 not satisfied by version 2.1.1
  - pymultihash not installed</pre>

python313Packages.py-cid
<pre>creating build/bdist.macosx-11.3-arm64/wheel/py_cid-0.3.1.dist-info/WHEEL
creating &#x27;/nix/var/nix/builds/nix-build-python3.13-py-cid-0.3.1.drv-0/b/source/dist/.tmp-j7zjqp5_/py_cid-0.3.1-py3-none-any.whl&#x27; and adding &#x27;build/bdist.macosx-11.3-arm64/wheel&#x27; to it
adding &#x27;cid/__init__.py&#x27;
adding &#x27;cid/cid.py&#x27;
adding &#x27;py_cid-0.3.1.dist-info/licenses/AUTHORS.rst&#x27;
adding &#x27;py_cid-0.3.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;py_cid-0.3.1.dist-info/METADATA&#x27;
adding &#x27;py_cid-0.3.1.dist-info/WHEEL&#x27;
adding &#x27;py_cid-0.3.1.dist-info/top_level.txt&#x27;
adding &#x27;py_cid-0.3.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built py_cid-0.3.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for py_cid-0.3.1-py3-none-any.whl
  - base58&lt;2.0,&gt;=1.0.2 not satisfied by version 2.1.1
  - pymultihash not installed</pre>
