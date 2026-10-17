From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.odfdo: 3.22.10 -> 3.27.1
Date: Sat, 17 Oct 2026 00:47:19 +0000
Message-ID: <575048.c6227549861@nixpkgs.nixlore.dev>
In-Reply-To: <575048@nixpkgs.nixlore.dev>
References: <575048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575048#issuecomment-6227549861
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575048`
Commit: `d8f66f5231c6c5ef5f1c71f917560ffb20f246be`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- docling-serve
- python314Packages.docling-serve
- python313Packages.docling-serve

  ✅ 6 packages built:

- python313Packages.odfdo
- python313Packages.odsparsator
- python313Packages.odsgenerator
- python314Packages.odfdo
- python314Packages.odsparsator
- python314Packages.odsgenerator

---

docling-serve
<pre>adding &#x27;docling_serve/tools/__init__.py&#x27;
adding &#x27;docling_serve/tools/debug_ray_state.py&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/METADATA&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/WHEEL&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/entry_points.txt&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/top_level.txt&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built docling_serve-1.29.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_serve-1.29.0...OK
Repacking wheel as ./docling_serve-1.29.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.29.0-py3-none-any.whl
  - websockets&lt;17.0,&gt;=14.0 not satisfied by version 17.0.1</pre>
